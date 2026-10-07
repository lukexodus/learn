## Friction Stir Welding End-Effectors


### Overview

Friction stir welding (FSW) is a solid-state joining process. A rotating, non-consumable tool is plunged into the joint line and traversed along it. Friction and plastic deformation heat the material to a plasticized state (typically well below the melting point of the base metal), and the tool stirs and forges it into a continuous joint. The **FSW end-effector** is the tooling and spindle assembly mounted on a machine or robot that applies the rotation, the axial load, and the traverse motion needed to make the weld.

Unlike an arc-welding torch, an FSW end-effector is a **load-bearing machining-class tool**. It must transmit torque, withstand large axial and traverse reaction forces, survive high-temperature contact with metal, and hold position accurately against those forces.

**Key Points**

- The end-effector must carry three coupled loads: spindle **torque**, axial **downforce** $F_z$, and **traverse force** $F_x$.
- The tool (shoulder and pin) is a consumable, process-defining component. Its geometry and material determine heat input, material flow, weld quality, and tool life.
- Process variants (conventional, bobbin, stationary shoulder, retractable pin, spot/refill) each need a different end-effector architecture.
- The carrier platform (gantry, dedicated FSW machine, parallel kinematic machine, or articulated robot) sets the achievable stiffness and therefore the achievable weld quality.
- Force and position sensing, with backing support, are what turn a spindle into a repeatable welding end-effector.

### Process Fundamentals

#### Tool Motion and Geometry

The tool is described by shoulder radius $R_s$, pin radius $R_p$, and pin length $L_p$. The main process parameters are:

| Parameter | Symbol | Role |
| --- | --- | --- |
| Rotational speed | $\omega$ | Sets heat generation and material flow |
| Traverse (travel) speed | $v$ | Sets heat input per unit length and productivity |
| Plunge depth or downforce | $d$ or $F_z$ | Ensures shoulder contact and forging pressure |
| Tool tilt angle | $\theta$ | Typically a few degrees, trailing, to improve forging behind the tool |
| Dwell time | $t_d$ | Preheating at the start of the weld |

For conventional FSW, the pin length is usually set slightly shorter than the plate thickness $t$ so the pin does not contact the backing support:

$$L_p \approx t - (0.1 \text{ to } 0.3)\ \text{mm}$$

This is a common rule of thumb. The actual ligament depends on the alloy, the tool, and the backing material.

#### Heat Generation (Simplified Model)

A widely used analytical model splits heat generation into three contributions: the shoulder face, the pin side wall, and the pin tip. Assuming a uniform contact shear stress $\tau$ (a "sticking" condition), the total heat generation rate is:

$$Q = \frac{2}{3}\pi\,\omega\,\tau\left(R_s^3 + 3R_p^2 L_p\right)$$

The corresponding spindle torque and power are:

$$T = \frac{Q}{\omega}, \qquad P = T\,\omega$$

The heat input per unit weld length is approximately:

$$\frac{Q}{v}$$

**Important caveats.** This model neglects tool tilt, threads, shoulder features, slip-stick transitions, temperature-dependent flow stress, and heat conducted into the tool and backing plate. Only a fraction of $Q$ ends up in the workpiece. Treat it as a first-order estimate for spindle sizing, then calibrate against measured torque. Peak weld temperatures are commonly reported to be a large fraction (often cited as roughly 0.8 to 0.9) of the alloy's melting temperature, but actual values depend on alloy, parameters, and measurement method.

#### Forces on the End-Effector

| Load | Direction | Consequence for the end-effector |
| --- | --- | --- |
| Axial force $F_z$ | Along the tool axis | Spindle thrust bearings, structure deflection, workpiece clamping demand |
| Traverse force $F_x$ | Along weld direction | Tool bending, robot or gantry deflection |
| Lateral force $F_y$ | Across the weld | Seam deviation, tool bending |
| Torque $T$ | About the tool axis | Spindle drive sizing, tool holder retention |

[Inference] Axial forces for aluminum alloys commonly fall in the range of a few kN to over ten kN depending on thickness and tool design, and are substantially higher for steels and titanium. Use these ranges only for early sizing and replace them with measured values from process trials.

### End-Effector Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>FSW End-Effector Schematic (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">FSW End-Effector Schematic (svg_diagram)</text>
<rect x="260" y="50" width="120" height="80" fill="#cfd8dc" stroke="#111111" stroke-width="1.5" />
<text x="320" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Spindle</text>
<rect x="290" y="130" width="60" height="52" fill="#90a4ae" stroke="#111111" stroke-width="1.5" />
<text x="320" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Holder</text>
<rect x="275" y="182" width="90" height="18" fill="#546e7a" stroke="#111111" stroke-width="1.5" />
<text x="320" y="195" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#ffffff">Shoulder</text>
<rect x="140" y="200" width="180" height="40" fill="#ffcc80" stroke="#111111" stroke-width="1.5" />
<rect x="320" y="200" width="180" height="40" fill="#ffcc80" stroke="#111111" stroke-width="1.5" />
<rect x="298" y="200" width="44" height="40" fill="#ef5350" fill-opacity="0.35" />
<rect x="312" y="200" width="16" height="32" fill="#37474f" stroke="#111111" stroke-width="1.2" />
<rect x="120" y="240" width="400" height="30" fill="#bdbdbd" stroke="#111111" stroke-width="1.5" />
<text x="320" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Backing anvil</text>
<path d="M 250 45 Q 320 10 390 45" fill="none" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<text x="440" y="40" font-family="sans-serif" font-size="12" fill="#111111">Rotation (omega)</text>
<line x1="430" y1="70" x2="430" y2="170" stroke="#c62828" stroke-width="3" marker-end="url(#arr)" />
<text x="442" y="115" font-family="sans-serif" font-size="12" fill="#c62828">Axial force Fz</text>
<line x1="300" y1="310" x2="440" y2="310" stroke="#1565c0" stroke-width="3" marker-end="url(#arr)" />
<text x="370" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">Travel direction (Fx)</text>
<text x="90" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Plate A</text>
<text x="548" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Plate B</text>
<text x="320" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#b71c1c">Shaded region: stir zone around the pin</text>
</svg>

#### Subsystems

| Subsystem | Function | Design considerations |
| --- | --- | --- |
| Spindle | Delivers torque and speed | Torque (not just power) rating, axial thrust bearing capacity, stiffness, cooling |
| Force/torque measurement | Measures $F_x, F_y, F_z, T$ | Placed between spindle and robot flange or in the spindle housing, thermal drift, overload protection |
| Tool holder and interface | Transmits torque, holds the tool axially | Taper or collet type, pull-out resistance for threaded pins, runout |
| Welding tool | Generates heat and moves material | Shoulder and pin geometry, material, wear |
| Thermal management | Protects bearings, sensors, and holder | Water-cooled spindle or holder, heat shields |
| Tilt or head positioning axis | Sets the tool tilt angle | Rigid locking, or robot-orientation control |
| Seam-tracking and process sensors | Joint position and quality monitoring | Laser line scanner, pyrometer, thermocouple, spindle current |
| Fixture and backing | Reacts the process loads and clamps the plates | Clamping force, backing material, thermal behavior |
| Controller interface | Coordinates motion, spindle, and force | Real-time force feedback, parameter logging, interlocks |

#### Spindle Requirements

- **Torque and thrust** are the sizing drivers. Spindles for conventional machining are optimized for radial loads, whereas FSW also needs high axial thrust capacity.
- **Speed range** typically spans a few hundred to a few thousand rpm for aluminum, and lower speeds for steel and titanium with much higher torque. Check supplier data for specific ranges.
- **Compactness and mass** matter on robots because payload limits and wrist loading restrict the usable spindle size.
- **Thermal management:** the tool conducts heat into the holder and spindle, so water or air cooling is common.

### Tool Design

#### Shoulder Geometries

| Shoulder type | Description | Typical effect |
| --- | --- | --- |
| Flat | Simple flat face | Simplest to make, can push material outward as flash |
| Concave | Dished face that traps plasticized material under the shoulder | Common choice, requires a tilt angle |
| Scrolled | Spiral grooves directing material toward the pin | Allows low or zero tilt, supports fixed-gap and robotic use |
| Convex | Raised face | Used in some specialized applications |

The shoulder diameter is commonly about 2 to 3 times the pin diameter. It sets the shoulder heat contribution (scaling with $R_s^3$ in the heat model above) and the width of the weld surface.

#### Pin Geometries

| Pin type | Features | Use |
| --- | --- | --- |
| Cylindrical, smooth | Simple | Thin or soft materials |
| Threaded cylindrical | Vertical material flow along the threads | General-purpose, common choice |
| Tapered threaded | Better flow through thickness | Thicker sections |
| Flat or flute features (for example, tri-flute designs) | Reduced swept volume, better flow, lower traverse force | Lower-force welding and thicker plates |
| Retractable or adjustable | Pin length controlled during welding | Closing the exit hole, varying thickness |

Threads on the pin are usually machined so that, for the chosen rotation direction, the pin pushes material downward. The shoulder and pin handedness must match the spindle rotation direction. Mixing them is a common setup error.

#### Tool Materials

| Workpiece | Common tool materials | Notes |
| --- | --- | --- |
| Aluminum, magnesium | Hot-work tool steels (for example, H13) | Low cost, good machinability, wear at high speed |
| Copper and its alloys | Nickel-based alloys, tungsten alloys, other refractory materials | Higher temperatures and tool loads |
| Steels, titanium, nickel alloys | Polycrystalline cubic boron nitride (PCBN), tungsten-rhenium alloys, tungsten carbide with cobalt (WC-Co) | Expensive, brittle or hard to machine, often needs inert gas shielding |

Tool material selection involves hot hardness, fracture toughness, thermal conductivity, chemical stability against the workpiece, and cost. Check tool vendor and literature data for your specific alloy and thickness.

### Process Variants and Their End-Effectors

| Variant | End-effector difference | Advantages | Limitations |
| --- | --- | --- | --- |
| Conventional (fixed pin) | Single spindle, shoulder and pin rigidly one piece | Simple, widely used | Needs a rigid backing, exit hole left at the end |
| Bobbin (self-reacting) | Two shoulders connected by a pin, the lower shoulder replaces the backing anvil | Near-zero net axial load on the structure, no backing needed, suits closed sections | More complex tool, needs access to both sides, thickness control mechanism |
| Stationary shoulder | Pin rotates inside a non-rotating shoulder | Lower and more controlled heat input, smoother surface | Added mechanical complexity, sealing and bearing design |
| Retractable pin tool | Pin and shoulder driven by independent actuators | Fills the exit hole, handles variable thickness | Extra actuator and control complexity |
| Friction stir spot welding (FSSW) | Plunge and retract at a point, no traverse | Replaces rivets or resistance spot welds | Keyhole remains unless a refill variant is used |
| Refill FSSW | Pin and sleeve move independently to refill the hole | Flat, hole-free spot | Needs a two-part tool with coaxial actuation |
| Hybrid and assisted (for example, preheating, ultrasonic assist, cooling) | Additional heat or energy source integrated into the end-effector | Can lower forces or widen process windows | Added system complexity, validation required |

For **bobbin tools**, the lower shoulder reacts the process load internally, so the end-effector structure is much more lightly loaded in the axial direction. This is one reason bobbin welding suits articulated robots and hollow extrusions, though [Inference] it is still sensitive to gap control between the shoulders.

### Carrier Platforms

| Platform | Typical stiffness | Typical use | Notes |
| --- | --- | --- | --- |
| Dedicated FSW machine (gantry or bed-type) | Highest | Production of aerospace and rail panels | Large working volume, high capital cost |
| Parallel kinematic machine (for example, tripod-based) | High | Complex 3D paths with high loads | Good stiffness-to-mass ratio |
| Heavy-payload articulated robot | Moderate | 3D seams, flexible cells | Deflection under load must be compensated |
| Standard articulated robot | Lower | Thin material, low-force variants, bobbin | Limited by payload and stiffness |
| Converted CNC machining center | High | Prototyping and low volume | Spindle thrust and cooling often need modification |

#### Robot Deflection and Compensation

An articulated robot behaves like a compliant structure. Under process force $\mathbf{F}$, the tool tip deflects by:

$$\boldsymbol{\delta} = \mathbf{K}^{-1}\,\mathbf{F}$$

where $\mathbf{K}$ is the Cartesian stiffness matrix at the current pose. Because joint stiffness is non-uniform, deflection varies with robot configuration. [Inference] Cartesian stiffness values of articulated robots are generally much lower than those of dedicated FSW machines, so several millimeters of tip deflection under multi-kN loads are possible if uncompensated, while plunge-depth tolerances are often a fraction of a millimeter.

Common compensation methods:

1. **Offline stiffness modeling:** identify the stiffness matrix at poses along the seam and pre-correct the programmed path.
2. **Online force-based correction:** use measured forces and a stiffness model to adjust the tool position in real time.
3. **Direct force control:** regulate axial force $F_z$ rather than plunge depth, so the shoulder keeps its forging pressure despite deflection or thickness variation.
4. **Laser or tactile seam and height sensing:** correct the position from direct measurement of the tool or joint.

### Control Architecture

```mermaid
flowchart TD
    A["Weld program: path, rpm, travel speed, force or depth"] --> B["Motion controller"]
    B --> C["Carrier platform: robot or machine axes"]
    B --> D["Spindle drive: speed and torque control"]
    C --> E["End-effector and tool"]
    D --> E
    E --> F["Workpiece, backing, and fixture"]
    G["Force/torque sensor"] --> H["Force controller and deflection compensation"]
    E --> G
    I["Seam tracking and height sensor"] --> H
    J["Pyrometer, spindle current, thermocouple"] --> K["Process monitor and quality limits"]
    H --> B
    K --> B
    K --> L["Alarm or stop on out-of-window condition"]
```

#### Control Modes

| Mode | Regulated quantity | Strength | Weakness |
| --- | --- | --- | --- |
| Position (depth) control | Plunge depth | Simple, precise on stiff machines | Sensitive to deflection and thickness variation |
| Force control | Axial force $F_z$ | Tolerates thickness variation and deflection | Needs good force sensing and a stable controller |
| Hybrid | Force along the tool axis, position in the plane | Common in robotic FSW | More tuning |
| Temperature-assisted control | Tool or weld temperature | Maintains consistent thermal conditions | Needs reliable sensing, longer response time |

#### Weld Sequence

1. **Positioning:** move to the start point above the joint at a safe height.
2. **Plunge:** lower the rotating tool at a controlled rate until the shoulder contacts the plate.
3. **Dwell:** hold for a short time to preheat and plasticize the material.
4. **Traverse:** move along the seam with speed and force or depth regulated.
5. **Exit:** retract (or, for retractable pin tools, close the keyhole) and withdraw.
6. **Post-weld logging:** store forces, torque, temperatures, and positions with the weld ID.

### Sensing and Process Monitoring

| Signal | Source | Information provided |
| --- | --- | --- |
| $F_x, F_y, F_z$, $T$ | Load cell or force/torque sensor | Process stability, plunge condition, tool wear trends |
| Spindle current or torque | Drive | Low-cost proxy for torque and heat input |
| Tool or workpiece temperature | Thermocouple, pyrometer, infrared camera | Thermal state and consistency |
| Seam position | Laser line sensor or contact probe | Joint tracking, gap detection |
| Tool-tip height | Laser or touch measurement | Wear and length verification before welding |
| Acoustic and vibration | Accelerometer | Chatter, defects, tool breakage detection ([Inference]: signatures are application-specific) |

Force signals are particularly valuable. A sudden axial force drop can indicate loss of contact or a void, while a gradual rise in force or torque for the same parameters can indicate tool wear or material changes.

### Fixturing and Backing Support

- **Backing anvil:** reacts the axial load. Its material (steel, ceramic, or copper) influences heat extraction and weld root quality.
- **Clamping:** must resist both the vertical forging load and the horizontal forces that tend to push the plates apart.
- **Gap and mismatch tolerance:** FSW tolerates smaller gaps than many fusion processes, but excessive gaps or thickness mismatch cause lack of fill and root defects.
- **Thermal expansion:** long welds can distort, so clamp layout and weld sequence matter.
- **Bobbin tooling** eliminates the anvil but requires two-sided access and precise gap control between the shoulders.

### Practical Example: Spindle Sizing and Deflection Compensation

The script below estimates heat generation, spindle torque, and heat input per length for a conventional tool, then computes the tool-tip deflection of a robotic carrier and the corrected plunge command. All input values are **illustrative** and must be replaced by measured values for a real process.

```python
import math

# --- Tool and process parameters (illustrative) ---
R_s = 7.5e-3          # shoulder radius, m
R_p = 2.5e-3          # pin radius, m
L_p = 5.0e-3          # pin length, m
rpm = 1000.0          # spindle speed
tau = 30e6            # assumed contact shear stress, Pa (sticking model)
v   = 5.0             # travel speed, mm/s (300 mm/min)

omega = rpm * 2.0 * math.pi / 60.0

# Simplified heat generation model (shoulder + pin side + pin tip)
Q = (2.0 / 3.0) * math.pi * omega * tau * (R_s**3 + 3.0 * R_p**2 * L_p)
T = Q / omega                      # spindle torque, N*m
heat_per_mm = Q / v                # J/mm

print(f"omega            = {omega:.1f} rad/s")
print(f"Q (upper est.)   = {Q:.0f} W")
print(f"Spindle torque   = {T:.1f} N*m")
print(f"Heat per length  = {heat_per_mm:.1f} J/mm")

# --- Robot deflection under process load (illustrative stiffness values) ---
F = {"x": 2000.0, "y": 300.0, "z": 6000.0}     # N
k = {"x": 2500.0, "y": 2000.0, "z": 1500.0}    # N/mm (Cartesian, pose-dependent)

delta = {ax: F[ax] / k[ax] for ax in F}        # mm
nominal_plunge = 0.2                           # mm
corrected_plunge = nominal_plunge + delta["z"] # extra command to offset upward deflection

print(f"Deflection x/y/z = {delta['x']:.2f} / {delta['y']:.2f} / {delta['z']:.2f} mm")
print(f"Corrected plunge command = {corrected_plunge:.2f} mm")
```

**Output**



```
omega            = 104.7 rad/s
Q (upper est.)   = 3393 W
Spindle torque   = 32.4 N*m
Heat per length  = 678.5 J/mm
Deflection x/y/z = 0.80 / 0.15 / 4.00 mm
Corrected plunge command = 4.20 mm
```

The output shows why many robotic FSW cells use force control: a 4 mm axial deflection is far larger than a typical plunge tolerance, so a position-controlled plunge would not reliably achieve shoulder contact without compensation. The thermal figure is an **upper estimate** because a sticking condition overestimates heat compared with real partial-slip contact.

### Defects and Troubleshooting

| Defect or symptom | Likely end-effector or process cause | Corrective action |
| --- | --- | --- |
| Wormhole or tunnel void | Insufficient heat, poor material flow, wrong pin geometry | Increase rotation or lower travel speed, review pin design |
| Excessive flash | Too much plunge depth or heat | Reduce plunge or force, revise shoulder geometry |
| Lack of penetration or root flaw | Pin too short, tool deflection, backing not reacting load | Check pin length, deflection compensation, backing support |
| Kissing bond (root oxide line) | Insufficient root stirring, oxide layer not dispersed | Adjust pin shape, depth, and parameters |
| Surface galling or tool sticking | Excess heat, material buildup on the shoulder | Adjust parameters, tool coating or material, cleaning schedule |
| Seam deviation from joint line | Robot deflection, tracking error | Seam tracking, stiffness compensation |
| Pin breakage | Overload, fatigue, impact on plunge | Reduce plunge rate, preheat, review pin design and material |
| Inconsistent weld along length | Thermal drift, force variation, clamp inadequacy | Force control, thermal management, clamp redesign |

### Safety, Maintenance, and Tool Life

- **Rotating tool and hot material:** guard the cell, interlock access, and allow cool-down before handling.
- **Tool fracture:** hard, brittle tool materials can shatter, so use guarding that contains fragments.
- **Flash and debris:** can eject during plunge or exit, so use shields and consider extraction.
- **Inert shielding gas:** high-temperature variants for steel and titanium may require shielding to avoid oxidation of the tool and weld.
- **Tool wear tracking:** measure pin length and shoulder condition at set intervals. Wear trends often appear first as changes in force and torque.
- **Spindle maintenance:** monitor bearing temperature and vibration, since FSW loads are demanding.
- **Parameter and tool logging:** record each tool's life by weld length for traceability.

Actual tool life depends heavily on alloy, tool material, parameters, and thickness, so establish it from trials rather than generic values.

### Design Checklist

1. Define the material, thickness range, joint type, and seam geometry.
2. Select the process variant (conventional, bobbin, stationary shoulder, retractable pin, spot).
3. Estimate torque, power, and axial and traverse forces (analytical estimate, then verify with trials).
4. Choose a carrier platform with adequate stiffness for the expected loads, or plan compensation and force control.
5. Specify the spindle for torque, thrust capacity, speed range, and cooling.
6. Select the tool geometry and material, and the holder with adequate retention and runout.
7. Integrate force/torque sensing, seam tracking, and temperature or current monitoring.
8. Design the fixture, clamping, and backing for the reacted loads and heat extraction.
9. Define the weld sequence, including plunge, dwell, travel, and exit strategy.
10. Establish quality criteria, inspection (for example, visual, ultrasonic, radiographic, metallographic), and tool-life limits.

**Conclusion**

An FSW end-effector is a rigid, high-thrust, thermally managed spindle-and-tool system whose performance is set as much by the stiffness of its carrier and the quality of its force sensing as by the tool itself. The tool geometry and material govern heat input and material flow, the variant (conventional, bobbin, stationary shoulder, retractable pin, or spot) determines the mechanical architecture, and the control strategy (depth, force, or hybrid) determines how well the process tolerates thickness variation and structural deflection. Analytical models such as the simplified heat generation equation are useful for sizing, but parameters, loads, and tool life must be validated experimentally for each alloy and joint, and behavior may vary with equipment and material batch.

**Related Topics**

- Tool design optimization and material flow modeling in FSW
- Bobbin tool and stationary shoulder FSW systems
- Friction stir spot welding and refill FSSW tooling
- Robot stiffness identification and deflection compensation
- Force and impedance control for contact-rich processes
- Seam tracking and adaptive path correction for welding
- FSW of high-melting-point alloys (steel, titanium) and PCBN tools
- Process monitoring, defect detection, and weld quality inspection
- Friction stir processing and additive friction stir deposition
- Thermal management and cooling design for high-load spindles