## Anatomy of a Complete EOAT Assembly


### Introduction

An **end-of-arm tooling (EOAT)** assembly is the complete set of mechanical, pneumatic, electrical, and sensing components mounted between the robot's wrist and the workpiece. The term is broader than "gripper" or "tool". A working EOAT is a **system** made of layered subassemblies: an interface to the robot, optional exchange and protection devices, a structural frame, the functional tool itself, utilities and signal routing, sensing, and the contact elements that touch the part.

Understanding the anatomy matters because each layer adds mass, length, cost, and failure modes. It also shifts the **Tool Center Point (TCP)** and consumes part of the robot's **payload** budget. A design that looks adequate as a single gripper can fail once the quick-changer, collision sensor, cabling, and sensors are added.

**Key Points**

- A complete EOAT is built outward from the robot flange: **interface, exchange, protection, structure, function, contact, sensing, utilities**.
- Every component between the flange and the TCP contributes mass, moment arm, and deflection.
- Utilities (air, power, signals) must be planned together with the mechanics, because routing governs reach, cable life, and changer selection.
- The **TCP** is defined at the working point, not at the flange, and must be recalibrated whenever components in the chain change.
- Safety, serviceability, and part-presence verification are integral parts of the assembly.

---

### Layered Anatomy Overview

The assembly can be understood as a stack, ordered from the robot outward.

| Layer | Component | Primary Function |
| --- | --- | --- |
| 1 | Robot flange (mechanical interface) | Standardized mounting, per ISO 9409-1 |
| 2 | Adapter plate | Converts the flange bolt pattern to the EOAT's pattern |
| 3 | Sensing layer at the wrist (optional) | Force/torque or collision sensing |
| 4 | Protection device (optional) | Breakaway or overload protection |
| 5 | Compliance device (optional) | Absorbs misalignment, for example during insertion |
| 6 | Tool changer, master side (optional) | Enables automatic tool exchange |
| 7 | Tool changer, tool side (optional) | Locks the tool to the master and passes utilities |
| 8 | Structural frame / manifold | Carries the functional elements, routes air or signals |
| 9 | Functional tool (gripper, process tool, sensor tool) | Performs the task |
| 10 | Contact elements (fingers, cups, nozzles, tips) | Interface with the workpiece |
| 11 | Integrated sensors | Part presence, position, pressure, and feedback |
| 12 | Utility routing | Hoses, cables, connectors, dress pack, swivels |

Not every EOAT includes every layer. A simple fixed gripper may use only layers 1, 2, 8, 9, 10, and a few sensors, while a flexible multi-tool cell may use almost all of them.

---

### Anatomy Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 520" width="860" height="520" role="img">
<title>Layered Anatomy of a Complete EOAT Assembly (svg_diagram)</title>
<rect width="860" height="520" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Layered Anatomy of a Complete EOAT Assembly (svg_diagram)</text>
<rect x="330" y="50" width="200" height="40" rx="4" fill="#455a64" />
<text x="430" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Robot wrist and flange</text>
<rect x="340" y="95" width="180" height="30" rx="4" fill="#607d8b" />
<text x="430" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Adapter plate</text>
<rect x="340" y="130" width="180" height="30" rx="4" fill="#8e24aa" />
<text x="430" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Collision / F-T sensor</text>
<rect x="340" y="165" width="180" height="30" rx="4" fill="#8e24aa" />
<text x="430" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Compliance device</text>
<rect x="330" y="200" width="200" height="34" rx="4" fill="#1565c0" />
<text x="430" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Tool changer: master</text>
<rect x="330" y="238" width="200" height="34" rx="4" fill="#1e88e5" />
<text x="430" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Tool changer: tool plate</text>
<rect x="300" y="278" width="260" height="40" rx="4" fill="#2e7d32" />
<text x="430" y="303" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Frame / manifold / mounting rails</text>
<rect x="320" y="324" width="220" height="40" rx="4" fill="#43a047" />
<text x="430" y="349" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Functional tool (gripper / process)</text>
<rect x="260" y="370" width="110" height="36" rx="4" fill="#ef6c00" />
<text x="315" y="393" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Finger / cup</text>
<rect x="490" y="370" width="110" height="36" rx="4" fill="#ef6c00" />
<text x="545" y="393" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Finger / cup</text>
<rect x="340" y="440" width="180" height="36" rx="4" fill="#bdbdbd" />
<text x="430" y="463" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Workpiece</text>
<text x="430" y="500" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-style="italic" fill="#111111">TCP is defined at the contact point, not at the flange</text>
<rect x="640" y="95" width="200" height="190" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="740" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Utilities (routed alongside)</text>
<text x="652" y="145" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Compressed air / vacuum</text>
<text x="652" y="167" font-family="Arial, sans-serif" font-size="12" fill="#111111">- 24 V DC power</text>
<text x="652" y="189" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Digital I/O or IO-Link</text>
<text x="652" y="211" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Fieldbus / Ethernet</text>
<text x="652" y="233" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Process media (gas, coolant)</text>
<text x="652" y="255" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Dress pack and swivels</text>
<line x1="640" y1="190" x2="580" y2="190" stroke="#f9a825" stroke-width="2" stroke-dasharray="4 3" />
<rect x="20" y="95" width="210" height="190" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="125" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Integrated sensing</text>
<text x="32" y="145" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Jaw position / part present</text>
<text x="32" y="167" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Vacuum pressure switch</text>
<text x="32" y="189" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Proximity / reed sensors</text>
<text x="32" y="211" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Tool-ID (changer)</text>
<text x="32" y="233" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Wrist camera (optional)</text>
<text x="32" y="255" font-family="Arial, sans-serif" font-size="12" fill="#111111">- Tactile / force (optional)</text>
<line x1="230" y1="190" x2="290" y2="300" stroke="#2e7d32" stroke-width="2" stroke-dasharray="4 3" />
</svg>

---

### Layer 1: Mechanical Interface and Adapter Plate

#### Robot Flange

The **tool flange** (mechanical interface) is the last link of the robot. Most industrial robots follow **ISO 9409-1**, which standardizes the flange diameter, bolt circle, locating pin or bore, and centering feature for manipulating industrial robots. Common practice uses a locating dowel to fix the angular orientation, so that the tool returns to the same orientation after removal and reinstallation.

Flange size correlates with the robot's payload class, which means the adapter plate often bridges the robot's flange to a tool or changer built to a different standard.

#### Adapter Plate

| Property | Design Consideration |
| --- | --- |
| Material | Aluminum (light, common), steel (stiff, heavy), or carbon fiber composite (very light, higher cost) |
| Thickness | Balances stiffness against mass and added tool length |
| Locating features | Dowel pins or bores for repeatable angular and radial position |
| Fasteners | Class and length chosen so the preload resists the moment loads, with thread-locking or prevailing-torque features where vibration is present |
| Utility passage | Through-holes or ports for hoses and cables |

A thick, solid adapter increases rigidity but adds mass and extends the lever arm. Pocketed or ribbed (topology-optimized) designs reduce mass with limited stiffness loss, and the actual trade-off should be validated by analysis or testing [Inference].

---

### Layers 2 and 3: Wrist-Mounted Protection, Compliance, and Sensing

#### Collision Protection (Breakaway) Devices

A collision-protection device sits between the flange and the tool and disconnects, deflects, or signals when the tool is overloaded. It protects the tool, the workpiece, and the robot's gearing.

| Type | Mechanism | Notes |
| --- | --- | --- |
| Mechanical breakaway with sensing | Preloaded spring or pneumatic pressure holds position; switch triggers on displacement | Typically resets automatically or manually |
| Shear-pin or breakaway | A sacrificial element fails at a defined load | Low cost, but must be replaced after use |
| Integrated electronic overload | Uses a force/torque or acceleration signal | Needs a controller or monitor |

The trip threshold must be set **above** the maximum dynamic load of normal operation, and **below** the load that would damage the robot or tool. Because the tool's own inertia during fast motion contributes to the measured load, the threshold should be validated across the real motion profile.

#### Compliance Devices

Compliance devices let the tool deviate from its programmed pose to absorb misalignment.

- **Remote Center Compliance (RCC)**: a passive device whose center of compliance is placed near the part-contact point, so lateral and angular errors during insertion are corrected without large jamming forces.
- **Radial or axial compliance units**: pneumatic or spring-based, used in deburring or grinding to maintain a constant contact force regardless of path error.
- **Floating or "lockable" compliance**: free-floating while the tool engages the part, locked in position during motion so the tool does not swing.

#### Force/Torque Sensors

A six-axis force/torque (F/T) sensor between the flange and the tool measures three forces and three torques. It is used for assembly, hand guiding, force-controlled finishing, and weighing a gripped part.

A key requirement is **gravity and tool-load compensation**. The sensor reports the weight and inertial loads of everything beyond it, so the controller must subtract these. If the tool's mass and center of gravity are mis-specified, apparent contact forces are incorrect.

$$\mathbf{F}_{contact} = \mathbf{F}_{measured} - \mathbf{F}_{gravity}(m_{tool},\,\mathbf{r}_{cg},\,R) - \mathbf{F}_{bias}$$

where $R$ is the sensor's orientation relative to gravity, $m_{tool}$ is the mass beyond the sensor, $\mathbf{r}_{cg}$ is its center of gravity, and $\mathbf{F}_{bias}$ is the sensor's zero offset.

---

### Layers 4 and 5: Tool Changer

#### Purpose and Parts

A **tool changer** allows a robot to exchange EOAT automatically. It has two halves:

- **Master unit**: bolted to the robot side.
- **Tool unit (tool plate)**: bolted to each tool.

When coupled, the pair provides mechanical locking, positional repeatability, and pass-through of utilities.

#### Locking Mechanisms

| Mechanism | Description | Characteristics |
| --- | --- | --- |
| Ball-lock, pneumatic | Pneumatic piston drives balls into a groove | Common, compact, high moment capacity |
| Piston/cam, pneumatic | Piston wedges or cams the tool plate | Fast, robust |
| Electric lock | Motor-driven locking | No air needed for locking, more complex |
| Manual quick-change | Hand-operated lever or collar | Low cost, used where changes are infrequent |

A **fail-safe** locking design maintains lock on loss of air through a spring or a mechanical latch, so the tool does not drop. This should be verified against the manufacturer's documentation for the specific model.

#### Utility Modules

Changers typically accept modular pass-throughs:

| Module | Typical Function |
| --- | --- |
| Pneumatic ports | Air supply and vacuum to the tool |
| Electrical signal modules | Digital I/O, sensor signals, tool ID |
| Power modules | Higher-current supply for servo grippers or process tools |
| Fieldbus/Ethernet modules | Networked tools, cameras, smart grippers |
| Fluid or gas modules | Coolant, shielding gas |
| High-power welding modules | Welding current (specialized) |

#### Tool Identification and Safety Interlocks

A changer commonly includes a **coupled/uncoupled sensor** and a **tool-present sensor**. The controller should only release the tool when it is in its stand, and should only start a motion when the lock is verified.

#### Changer Selection Criteria

- Rated payload, static moment, and torque capacity, with margin for dynamic loads
- Repeatability of the coupled position
- Number and type of utility connections
- Weight and stack height, since both raise the moment arm and reduce effective payload
- Environment (dust, spatter, washdown)
- Cycle time of the exchange

---

### Layer 6: Structural Frame and Manifold

The frame positions the functional tool(s) relative to the changer or flange, and it often hosts the pneumatic manifold.

#### Frame Design Principles

| Principle | Rationale |
| --- | --- |
| Minimize mass | Preserves payload and reduces inertial loads |
| Minimize overhang | Reduces moment about the wrist |
| Maximize stiffness | Limits deflection that shifts the TCP |
| Keep the center of gravity close to the flange axis | Improves dynamics and reduces wrist loading |
| Provide adjustability | Slotted holes, dowels, and shims allow tuning |
| Keep access for maintenance | Finger replacement, sensor adjustment, cable service |

Common structural materials include extruded aluminum profile (modular and adjustable), machined aluminum plate (stiff and repeatable), steel (high stiffness, heavy), and 3D-printed polymer or metal (custom geometries, with strength and stiffness that depend on process and orientation [Inference]). Carbon fiber tubes can build lightweight frames for large vacuum grippers.

#### Deflection and TCP Shift

A frame element behaves approximately as a cantilever under load. For a simple cantilever of length $L$ with an end load $F$, the tip deflection is

$$\delta = \frac{F\,L^{3}}{3\,E\,I}$$

where $E$ is Young's modulus and $I$ is the second moment of area of the cross-section. Deflection grows with the **cube** of length, so shortening a beam has a very large effect on stiffness.

#### Vacuum Manifolds

For vacuum EOAT, the frame can serve as a manifold, with internal channels distributing vacuum to cups and housing ejectors, check valves, and filters. Zoned manifolds allow individual cup groups to be switched on and off for partial loads.

---

### Layer 7: Functional Tool

This layer performs the task and determines the EOAT's primary classification.

| Function | Examples | Primary Subcomponents |
| --- | --- | --- |
| Gripping | Parallel jaw, angular, three-finger, adaptive | Actuator (pneumatic or electric), guide mechanism, jaw interface |
| Vacuum handling | Cups, foam pads, porous pads | Ejectors or pump, valves, filters, cups |
| Magnetic handling | Electro- or permanent magnet | Magnet, switching mechanism |
| Process | Welding, dispensing, spraying, deburring, fastening | Power source interface, nozzle or spindle, media lines |
| Sensing | Cameras, profilers, probes | Sensor, mount, illumination, protective cover |

#### Gripper Actuator Anatomy

A typical parallel-jaw gripper consists of:

1. **Body (housing)**, with mounting holes and ports
2. **Actuator**, a piston (pneumatic) or motor with screw or gear (electric)
3. **Guide**, such as crossed-roller or T-slot slides, which carry the jaw loads
4. **Base jaws**, the interface to the custom fingers
5. **Position and state sensing**, for example magnetic switches or an encoder
6. **Ports and connectors**, for air and signals

The gripper's catalog force is typically rated at a specified pressure and a specified finger length. Moment loads from long fingers reduce the effective capacity, so the datasheet's moment and finger-length limits govern.

---

### Layer 8: Contact Elements

Contact elements are the parts that touch the workpiece. They are usually the most application-specific and most frequently replaced items.

| Element | Function | Design Considerations |
| --- | --- | --- |
| Gripper fingers | Transmit grip force and locate the part | Material (aluminum, steel, plastic), contact pad material, geometry (V-groove, flat, contoured), mass and length |
| Finger pads/inserts | Increase friction, protect the surface | Urethane, rubber, or textured metal; replaceable |
| Vacuum cups | Seal against the surface | Diameter, lip shape (flat, bellows), material (nitrile, silicone, polyurethane), hardness |
| Locating pins | Position the part in a pick-up pose | Taper, clearance, wear |
| Nozzles and tips | Deliver the process | Material, wear rate, standoff geometry |
| Probe tips | Contact for measurement | Material, diameter, stylus length |
| Protective covers | Shield from spatter, dust, impact | Replaceable or sacrificial |

#### Design Rules for Gripper Fingers

- Keep fingers **as short and as light as feasible**, because finger length multiplies the moment load on the guide and finger mass adds to the moving load.
- Use **form closure** features (a pocket or V-groove shaped to the part) so the grip does not depend on friction alone.
- Provide **part-datum contact** surfaces, so the part is always located on the same features.
- Avoid contact on cosmetic or critical surfaces unless protected by soft pads.
- Design so that finger wear is localized to replaceable inserts.

---

### Layer 9: Integrated Sensing

Sensors turn the EOAT from an open-loop device into a verifiable system.

| Sensor | Purpose | Typical Interface |
| --- | --- | --- |
| Jaw open/closed (magnetic reed or Hall) | Confirms gripper state | Digital input |
| Analog or encoder position | Reports jaw position, part size verification | Analog, IO-Link, or fieldbus |
| Part-present proximity | Verifies that the part is held | Digital input |
| Vacuum pressure switch or transducer | Verifies seal and detects leaks | Digital or analog |
| Tool-ID | Identifies which tool is attached | Digital code, RFID, or network ID |
| Tool-stand presence | Confirms tool is in its dock | Digital |
| Temperature | Monitors process tool or motor | Analog or digital |
| Wrist camera | Verifies part, finds features | Ethernet |
| Tactile/force at fingertips | Detects slip, contact | Fieldbus or analog |

#### Why Part-Presence Verification Matters

Without feedback, the controller assumes that a grip command succeeded. A **dropped or missed part** can go unnoticed through multiple operations, causing scrap or a crash. Typical practice is to verify at three points: after the grip (part is held), during transport where practical (part is still held), and after the release (part is no longer on the tool).

---

### Layer 10: Utility Routing

Utilities travel from the robot controller and cell infrastructure to the EOAT.

#### Utility Types

| Utility | Typical Source | Typical Considerations |
| --- | --- | --- |
| Compressed air | Cell supply with a regulator and filter | Pressure and flow adequate for the actuators, with clean, dry air |
| Vacuum | Central pump or local ejector | Local ejectors reduce response time and tubing volume |
| Low-voltage power (commonly 24 V DC) | Cell power supply | Current rating, voltage drop in long cables |
| Digital I/O | Robot controller or cell PLC | Number of signals, connector pin count |
| Industrial network | Fieldbus or Ethernet | Shielding, connector type, and flex-rated cable |
| Process media | Welding supply, gas, coolant, paint | Special hoses, insulation, and safety features |

#### Routing Strategies

| Strategy | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| External dress pack | Cables and hoses run along the outside of the robot arm | Simple to install and service | Snagging, cable fatigue, restricted motion |
| Through-arm (hollow wrist) | Utilities pass through the robot's hollow wrist and forearm | Protected, clean, less interference | Limited channel capacity, harder to service |
| Rotary union / swivel | Allows continuous rotation of the final axis without twisting lines | Enables unlimited joint 6 rotation | Added length and cost, wear |
| Cable carrier | Guided path for linear axes | Protects cables on a gantry or seventh axis | Added mass and space |

Cable and hose routing should leave **service loops** with a bend radius suited to the cable's flex rating, and it should be verified through the **full range of wrist motion**. Dynamic flex cables are specified for repeated bending, and standard cables are not.

#### Pneumatic Circuit Basics

A common gripper circuit has a supply line from the regulator and filter, a directional valve (usually 5/2 or 5/3 solenoid), flow controls to tune actuation speed, and the actuator. Valves are often placed **on the EOAT** to reduce response delay and tubing volume, at the cost of added mass.

**Fail-safe behavior** should be chosen deliberately:

| Valve/Actuator Choice | Behavior on Air or Power Loss |
| --- | --- |
| Single-solenoid, spring-return valve | Returns to a default state (for example open or closed) |
| Double-solenoid valve | Holds the last position |
| Spring-closed gripper | Remains closed (holds the part) |
| Vacuum reservoir with check valve | Maintains vacuum for a limited time |

---

### Payload, Center of Gravity, and Moment Budget

Every layer from the flange to the part adds mass. The combined mass and center of gravity must lie within the robot manufacturer's payload diagram.

#### Mass and Center of Gravity

For $n$ components with masses $m_i$ and positions $\mathbf{r}_i$ measured from the flange origin:

$$m_{total} = \sum_{i=1}^{n} m_i \qquad \mathbf{r}_{cg} = \frac{\sum_{i=1}^{n} m_i\,\mathbf{r}_i}{m_{total}}$$

#### Static Moment at the Flange

$$M_{static} = g\,\left|\sum_{i=1}^{n} m_i\,\mathbf{d}_{i,\perp}\right| \le M_{max}$$

where $\mathbf{d}_{i,\perp}$ is the horizontal component of each component's offset from the wrist axis in the worst-case orientation. Dynamic loads from acceleration and the tool's moment of inertia also reduce allowable payload, so the robot manufacturer's payload documentation governs the final check.

---

### Tool Center Point and Frames

The TCP is the reference frame at the EOAT's working point. The controller computes its pose from the flange pose:

$${}^{base}T_{tcp} = {}^{base}T_{flange}\;{}^{flange}T_{tcp}$$

For an assembly with multiple stacked components, the offset is the product of the individual offsets:

$${}^{flange}T_{tcp} = {}^{flange}T_{1}\;{}^{1}T_{2}\;\cdots\;{}^{n-1}T_{n}\;{}^{n}T_{tcp}$$

so tolerances and deflection in **every** layer of the stack contribute to TCP error. Typically, a CAD-derived TCP is used as the starting estimate, and it is refined by a **calibration procedure** that touches a fixed reference point from several orientations.

**Key Points**

- Re-measure the TCP after any collision, finger change, or component replacement.
- Tools on a changer have **one TCP per tool**, selected by the program when the tool is coupled.
- Using a common mechanical datum on fingers, such as a dowel-located finger interface, reduces TCP shift after finger swaps.

---

### Assembly Build Process

```mermaid
flowchart TD
    A["Define task, part, cycle time, environment"] --> B["Select functional tool and contact elements"]
    B --> C["Select frame, manifold, and sensors"]
    C --> D["Select changer, protection, compliance as required"]
    D --> E["Plan utilities and cable routing"]
    E --> F["Sum mass and center of gravity"]
    F --> G{"Within robot payload and moment limits?"}
    G -- No --> H["Reduce mass, shorten offsets, or select larger robot"]
    H --> C
    G -- Yes --> I["Build and assemble with dowel-located interfaces"]
    I --> J["Leak test, I/O test, and function test off-robot"]
    J --> K["Install on robot, set payload data"]
    K --> L["Calibrate TCP"]
    L --> M["Validate with real parts and cycle"]
    M --> N["Document: drawings, BOM, pneumatic and electrical schematics, maintenance plan"]
```

---

### Practical Example: Electric Gripper EOAT with Changer for Machine Tending

**Example**

A six-axis robot tends a CNC machine. It picks a 1.5 kg cylindrical part from an infeed, loads it into a chuck, and returns the finished part to an outfeed. The EOAT uses a tool changer so that the robot can also exchange to a blow-off tool for chip cleaning.

| Layer | Component | Mass (kg) | Distance from Flange (m) |
| --- | --- | --- | --- |
| Adapter plate | Aluminum | 0.25 | 0.015 |
| Collision protection | Breakaway with sensing | 0.40 | 0.050 |
| Changer master | Pneumatic ball-lock | 0.55 | 0.085 |
| Changer tool plate | With air and signal modules | 0.45 | 0.115 |
| Frame | Aluminum plate | 0.30 | 0.140 |
| Gripper | Electric parallel jaw | 1.10 | 0.185 |
| Fingers and pads | Aluminum with urethane pads | 0.20 | 0.250 |
| Workpiece | Steel cylinder | 1.50 | 0.250 |

*All values are illustrative placeholders for the example and not vendor data.*

#### Calculation Script

```python
G = 9.81  # m/s^2

# (name, mass_kg, distance_from_flange_m along tool Z axis)
components = [
    ("Adapter plate",        0.25, 0.015),
    ("Collision protection", 0.40, 0.050),
    ("Changer master",       0.55, 0.085),
    ("Changer tool plate",   0.45, 0.115),
    ("Frame",                0.30, 0.140),
    ("Electric gripper",     1.10, 0.185),
    ("Fingers and pads",     0.20, 0.250),
]
workpiece = ("Workpiece", 1.50, 0.250)

def totals(items):
    m = sum(c[1] for c in items)
    cg = sum(c[1] * c[2] for c in items) / m
    return m, cg

tool_m, tool_cg = totals(components)
all_m, all_cg = totals(components + [workpiece])

print(f"Tool only:   mass = {tool_m:.2f} kg, CG = {tool_cg*1000:.1f} mm from flange")
print(f"Tool + part: mass = {all_m:.2f} kg, CG = {all_cg*1000:.1f} mm from flange")

# Worst-case static moment: tool axis horizontal, so the lever arm equals the Z distance
moment = G * sum(c[1] * c[2] for c in components + [workpiece])
print(f"Static moment (tool axis horizontal, loaded): {moment:.2f} N*m")

# Illustrative robot limits (placeholders; use the manufacturer's payload diagram)
RATED_PAYLOAD_KG = 10.0
MAX_MOMENT_NM = 20.0
print(f"Payload OK: {all_m <= RATED_PAYLOAD_KG}")
print(f"Moment OK:  {moment <= MAX_MOMENT_NM}")
```

**Output**

```text
Tool only:   mass = 3.25 kg, CG = 135.0 mm from flange
Tool + part: mass = 4.75 kg, CG = 168.5 mm from flange
Static moment (tool axis horizontal, loaded): 7.85 N*m
Payload OK: True
Moment OK:  True
```

The loaded and unloaded cases must both be checked, and the controller's payload setting should be switched when the part is picked and released. In this example the tool itself uses 3.25 kg of the budget, and a single added component such as a camera and light would shift the center of gravity further from the flange.

#### Configuring the Controller

The lines below use URScript-style syntax to illustrate the concept. Command names and conventions differ by robot brand and software version, so verify against the controller documentation.

```text
# Tool-only payload and TCP (tool plate coupled, gripper open, no part)
set_tcp(p[0.0, 0.0, 0.265, 0.0, 0.0, 0.0])
set_payload(3.25, [0.0, 0.0, 0.135])

# After a verified grasp, update the payload to include the part
set_payload(4.75, [0.0, 0.0, 0.1685])
```

---

### Documentation and Maintainability

A complete EOAT is delivered with the following records:

| Document | Contents |
| --- | --- |
| Assembly drawing and BOM | Part numbers, quantities, materials, fasteners |
| Mass properties | Total mass, CG, and, where needed, inertia, for controller payload setup |
| Pneumatic schematic | Valves, flow controls, ports, pressure settings |
| Electrical schematic and I/O list | Sensor and valve addresses, connector pinouts |
| TCP data | Nominal CAD value and the calibrated value, plus calibration date |
| Maintenance plan | Inspection intervals for wear items (pads, cups, filters, seals) |
| Spare parts list | Fingers, cups, sensors, seals, quick-wear items |
| Risk assessment | Pinch points, stored energy, failure behavior on power or air loss |

**Design for service** includes quick-release finger interfaces, labeled ports and cables, accessible filters, and mechanical datums, so wear parts can be replaced without recalibrating the whole assembly.

---

### Safety Considerations

- **Loss of holding force**: choose fail-safe actuation (spring-closed grippers, check valves, vacuum reservoirs) where a dropped part is hazardous, and verify the behavior with the supply removed.
- **Stored energy**: pneumatic and spring elements retain energy after power is removed, so lockout/tagout procedures should include residual pressure release.
- **Pinch and crush hazards**: gripper jaws, tool-changer interfaces, and compliance devices create trapping points. Guarding, force limiting, or reduced speed may be needed.
- **Tool-changer interlocks**: the release of a tool should depend on confirmed tool-in-stand and robot-stopped signals, and the robot should not move unless the lock is verified.
- **Process hazards**: heat, arcs, laser radiation, spatter, and chemicals require tool-specific protection.
- **Collaborative applications**: the whole assembly, including tool, part, and any sharp or hot features, belongs in the risk assessment under **ISO 10218** and, for collaborative operation, **ISO/TS 15066**. Later editions of ISO 10218 may incorporate parts of that content, so check the current editions [Inference].
- **Cable and hose management**: hose or cable failure can whip, release air suddenly, or short circuit, so retain and protect them appropriately.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring the mass of the changer, sensors, and cables | Payload exceeded, reduced accuracy and robot life | Sum **every** component, including utilities that hang on the tool |
| Excessive overhang | High wrist moment, TCP deflection | Shorten the frame, move the gripper closer to the flange |
| Long, heavy fingers | Overloaded guides, slow actuation, deflection | Shorten, lighten, and pocket the fingers |
| No part-presence sensing | Undetected drops and crashes | Add presence and state sensors and use them in the program |
| Fail-unsafe pneumatic design | Dropped part on air loss | Choose spring-closed or valve and reservoir arrangements |
| Wrong payload data in the controller | Poor path accuracy, nuisance faults, false collision detection | Update the payload for the tool and for the loaded state |
| Cable routing not checked through full wrist range | Fatigue, snagging, pulled connectors | Verify in simulation and with slow manual jogging |
| TCP not recalibrated after changes | Position errors | Recalibrate after collisions, finger swaps, or any replacement |
| Collision threshold set arbitrarily | Nuisance trips or damage | Validate against real accelerations and loads |
| Poor serviceability | Long downtime | Use dowel-located quick-change fingers, labeled ports, accessible filters |
| Dirty or wet air | Valve and cylinder wear, unreliable sensors | Filter and dry air, add local filtering where needed |

---

### Conclusion

A complete EOAT assembly is a layered system. The robot flange, adapter, protection and sensing devices, tool changer, structural frame, functional tool, contact elements, integrated sensors, and utility routing each serve a distinct purpose. They all share the same budgets: mass, moment, stiffness, and TCP accuracy. Good design starts from the task and the part and works outward. It selects the contact elements and functional tool first, then adds only the infrastructure layers that the application needs, and it verifies the payload and moment budget, fail-safe behavior, and serviceability before building. The finished assembly is documented with its mass properties, TCP, schematics, and maintenance plan, so that it can be commissioned, calibrated, and maintained reliably.

**Related Topics**

- ISO 9409-1 flange standards and adapter plate design
- Tool changer selection, locking mechanisms, and utility modules
- Collision protection and compliance device tuning
- Gripper finger and contact pad design
- Vacuum system design: ejectors, manifolds, and cup selection
- Pneumatic circuit design and fail-safe valve selection
- Cable and hose management: dress packs, swivels, and through-arm routing
- Payload identification, inertia estimation, and moment limits
- TCP calibration and tool frame management
- Lightweight EOAT design: topology optimization and additive manufacturing
- Sensor integration and part-presence logic
- Risk assessment for EOAT under ISO 10218 and ISO/TS 15066