## Cartesian and Gantry Robots


### Overview

A **Cartesian robot** is a manipulator whose primary motion axes are **prismatic** (linear) and mutually orthogonal, so the tool is positioned along $X$, $Y$, and $Z$ directly, without the coupled joint-angle kinematics of an articulated arm. A **gantry robot** is a Cartesian robot in which the horizontal axes are supported at both ends by a rigid frame or rails, forming a bridge (portal) that spans the work area. The terms are often used interchangeably, but this reference uses them as follows:

| Term | Typical meaning |
| --- | --- |
| **Cartesian robot** | Any robot built from orthogonal linear axes, including compact linear-module stacks and single-sided cantilever designs. |
| **Gantry (portal) robot** | A Cartesian robot with a bridge supported on both sides, usually with a large work envelope and high stiffness. |
| **Cantilever Cartesian** | Axes supported on one side only. Compact, but with lower stiffness at long strokes. |
| **Overhead gantry** | A gantry mounted above the work area on columns or a ceiling structure, leaving the floor clear. |
| **Linear robot / linear module stack** | Cartesian robots assembled from standard linear modules (belt, screw, or linear-motor driven). |

For end-effector design, a Cartesian platform changes the tooling problem in important ways. The kinematics are simple and the **tool orientation stays fixed** unless a rotary axis is added. The tool can be heavy and long because there is no wrist to overload. But the load is carried by **linear guides and carriages** rather than by a spherical wrist, so the relevant limits are carriage forces and moments, axis deflection, and moving mass on every axis beneath the tool.

**Key Points**

- Orthogonal axes give a direct mapping from tool coordinates to axis coordinates, which simplifies programming, calibration, and error budgeting.
- Tool orientation is constant by default. Orientation is added with a rotary axis (commonly $C$ about the vertical) and, rarely, a tilt axis.
- The tool load is rated in terms of **forces and moments on the carriage** ($F_x, F_y, F_z, M_x, M_y, M_z$), not a single payload mass at a wrist flange.
- Work envelopes are rectangular, scalable, and easy to fit to a cell. Stroke can reach tens of meters on gantry systems.
- Moving mass of the lower axes (the "axis stack") burdens the drives. Mass at the tool is multiplied by the mass of everything that carries it.
- The tool's lever arm from the carriage guide center creates overturning moments, which are often the governing limit for long tools.
- Cartesian robots have very good repeatability and straightness for their cost, but absolute accuracy depends on axis straightness, squareness, scale accuracy, and thermal growth.

### Architecture and Axis Configurations

#### Common Configurations

| Configuration | Axes | Typical use |
| --- | --- | --- |
| **2-axis (XZ or XY)** | Two orthogonal linear axes | Pick-and-place on a plane, simple transfer, dispensing on a flat surface. |
| **3-axis (XYZ)** | Three orthogonal linear axes | General pick-and-place, palletizing, dispensing, machine tending, 3D printing, gluing. |
| **3-axis plus rotary ($C$)** | XYZ plus rotation about the vertical | Orienting parts or tools in the horizontal plane. |
| **4/5-axis** | XYZ plus $C$ and optionally a tilt axis ($A$ or $B$) | Machining, welding, laser processing, inspection of complex surfaces. |
| **Dual-gantry** | Two independent gantries sharing a work area | Higher throughput, parallel handling, dual-lane operation. |
| **Moving-bridge / fixed-bridge** | Bridge moves along rails, or the table moves under a fixed bridge | Large-part machining, inspection, and large-format handling. |
| **Truss / overhead-rail gantry** | Beam supported on columns and traveling along a long rail | Machine-tool loading, long-travel handling, warehouse automation. |

#### Axis Roles in a Typical Gantry

```mermaid
flowchart TD
    BASE["Fixed frame and rails (floor or columns)"] --> X["X axis: long-travel bridge or beam carriage"]
    X --> Y["Y axis: cross beam carriage"]
    Y --> Z["Z axis: vertical ram, quill, or telescoping column"]
    Z --> C["Optional C axis: rotary about vertical"]
    C --> FL["Tool flange or mounting plate"]
    FL --> TOOL["End effector: gripper, vacuum tool, spindle, dispenser, sensor"]
```

Mass stacking is cumulative: the $X$ axis carries $Y$, $Z$, and the tool. The $Z$ axis carries only the tool. This hierarchy shapes tooling decisions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Gantry Robot Architecture (svg_diagram)</text>
<polygon points="70,330 570,330 600,360 100,360" fill="#e8e8e8" stroke="#444444" stroke-width="1.5" />
<text x="335" y="352" text-anchor="middle" font-size="10" fill="#555555">Work surface / floor</text>
<rect x="95" y="120" width="22" height="212" fill="#cfcfcf" stroke="#444444" stroke-width="1.5" />
<rect x="523" y="120" width="22" height="212" fill="#cfcfcf" stroke="#444444" stroke-width="1.5" />
<text x="106" y="112" text-anchor="middle" font-size="10" fill="#111111">Column</text>
<text x="534" y="112" text-anchor="middle" font-size="10" fill="#111111">Column</text>
<rect x="85" y="118" width="470" height="14" fill="#9db7d1" stroke="#444444" stroke-width="1.5" />
<text x="320" y="112" text-anchor="middle" font-size="11" fill="#2a4f9a">X axis rail (long travel, supported at both ends)</text>
<rect x="120" y="150" width="400" height="22" fill="#b9d3ee" stroke="#444444" stroke-width="1.5" />
<text x="320" y="166" text-anchor="middle" font-size="11" fill="#111111">Bridge / cross beam (Y axis rail)</text>
<rect x="110" y="132" width="24" height="40" fill="#8fb8de" stroke="#444444" stroke-width="1.5" />
<rect x="506" y="132" width="24" height="40" fill="#8fb8de" stroke="#444444" stroke-width="1.5" />
<text x="122" y="188" text-anchor="middle" font-size="9" fill="#555555">X carriage</text>
<text x="518" y="188" text-anchor="middle" font-size="9" fill="#555555">X carriage</text>
<rect x="290" y="172" width="50" height="34" fill="#f2c078" stroke="#444444" stroke-width="1.5" />
<text x="315" y="193" text-anchor="middle" font-size="10" fill="#111111">Y carriage</text>
<rect x="308" y="206" width="14" height="96" fill="#e6b0a0" stroke="#444444" stroke-width="1.5" />
<text x="345" y="258" font-size="11" fill="#111111">Z axis (vertical ram)</text>
<rect x="296" y="302" width="38" height="14" fill="#c3a6dd" stroke="#444444" stroke-width="1.5" />
<text x="315" y="313" text-anchor="middle" font-size="9" fill="#111111">Tool</text>
<line x1="400" y1="140" x2="470" y2="140" stroke="#c02020" stroke-width="2" />
<polygon points="470,135 480,140 470,145" fill="#c02020" />
<text x="400" y="132" font-size="11" fill="#c02020">+Y motion (cross beam)</text>
<line x1="40" y1="300" x2="40" y2="230" stroke="#2a7a2a" stroke-width="2" />
<polygon points="35,232 40,222 45,232" fill="#2a7a2a" />
<text x="46" y="226" font-size="11" fill="#2a7a2a">+Z</text>
<line x1="150" y1="378" x2="230" y2="378" stroke="#2a4f9a" stroke-width="2" />
<polygon points="228,373 238,378 228,383" fill="#2a4f9a" />
<text x="244" y="382" font-size="11" fill="#2a4f9a">+X (along the rails, into the page direction not shown)</text>
<text x="320" y="396" text-anchor="middle" font-size="10" fill="#555555">Schematic only. Not to scale. Not a specific product.</text>
</svg>

### Drive and Guidance Technologies

The choice of drive affects speed, stiffness, accuracy, maintenance, and what the tooling can expect from each axis.

| Drive type | Strengths | Limitations | Typical axis use |
| --- | --- | --- | --- |
| **Toothed belt** | High speed, long stroke, low cost, light moving mass | Lower stiffness, belt stretch, limited thrust | Long horizontal axes, light pick-and-place |
| **Ball screw** | High accuracy and stiffness, high thrust, self-locking in some cases | Critical speed limit at long length, higher inertia, lubrication | Vertical axes, precision axes, shorter strokes |
| **Lead screw / trapezoidal** | Low cost, quiet, often self-locking | Friction, wear, lower efficiency | Light-duty and positioning |
| **Rack and pinion** | Very long stroke, high force, scalable length | Backlash (mitigated by preloaded dual pinions), pinion wear | Large gantries, heavy loads |
| **Linear motor (direct drive)** | High speed and acceleration, no backlash, high dynamic stiffness | Higher cost, heat, cogging, needs strong guides and cooling | Fast, precise axes, inspection and assembly |
| **Pneumatic** | Simple, low cost, fast | Hard to position intermediately, limited control | End-to-end moves only |

Guides carry the load and constrain the motion:

| Guide type | Notes |
| --- | --- |
| **Recirculating ball or roller profile rail** | High stiffness and load capacity, common in precision gantries. Roller types carry higher moments. |
| **Cam-roller or V-groove guides** | Tolerant of contamination and long spans, lower stiffness. |
| **Air bearings** | Near-frictionless, extremely smooth, for ultra-precision. Needs clean air supply and a flat surface. |
| **Plain bearings (polymer)** | Simple and quiet, lower load capacity. |

### Payload and Load Ratings for Cartesian Systems

#### Force and Moment Ratings Instead of a Single Payload

For a wrist-based robot, a payload rating and a wrist moment limit describe the tool load. For a Cartesian axis, the load is expressed per **carriage or slide** as:

- Permissible forces along each direction ($F_x$, $F_y$, $F_z$).
- Permissible moments about each axis ($M_x$, $M_y$, $M_z$), often called pitch, yaw, and roll.
- A **combined-load criterion**, because carriages are rated for simultaneous loads.
- A **life rating**, usually a bearing travel life at a given equivalent load.

Static and dynamic ratings exist. The dynamic rating relates to bearing life ($L_{10}$), while the static rating relates to permanent deformation. Always confirm which rating the manufacturer's table gives.

#### Overturning Moment from the Tool

A tool of mass $m$ whose center of gravity (CoG) is an offset $d$ from the carriage guide center applies a static moment:

$$M = m\,g\,d$$

For a vertical $Z$ axis carrying a long tool, the CoG offset in the horizontal direction and the cantilever length of the $Z$ ram both create moments on the $Y$ carriage. The dynamic moment during acceleration $a$ of a load whose CoG is a height $h$ from the guide center adds:

$$M_{dyn}\approx m\,a\,h$$

#### Combined-Load Check

Manufacturers typically specify a combined-load condition of the form:

$$\frac{\lvert F_y\rvert}{F_{y,perm}}+\frac{\lvert F_z\rvert}{F_{z,perm}}+\frac{\lvert M_x\rvert}{M_{x,perm}}+\frac{\lvert M_y\rvert}{M_{y,perm}}+\frac{\lvert M_z\rvert}{M_{z,perm}}\le 1$$

The exact form and safety factors vary between suppliers. [Behavior varies by manufacturer, so use the supplier's formula and data.]

#### Equivalent Bearing Load and Life

For profile-rail guides, a typical life relation is:

$$L_{10}=\left(\frac{C}{P}\right)^{p}\times 50\ \text{km (ball)}\quad\text{or}\quad 100\ \text{km (roller)}$$

where $C$ is the dynamic load rating, $P$ is the equivalent dynamic load, and $p=3$ for ball and $10/3$ for roller bearings. Reference travel distances differ between suppliers, so confirm against the supplier's catalog.

### Axis Mass Stack and Dynamics

#### Cumulative Moving Mass

For a gantry with axes $X$ (outermost), $Y$, and $Z$:

$$m_X = m_{X,carr} + m_{Y,beam} + m_{Y,carr} + m_{Z} + m_{tool}+m_{workpiece}$$



$$m_Y = m_{Y,carr} + m_{Z} + m_{tool}+m_{workpiece}$$



$$m_Z = m_{tool}+m_{workpiece}+m_{Z,moving}$$

Every gram added at the tool increases the moving mass of all three axes. A heavy tool is therefore more expensive here than it first appears, even though the tool mass is small relative to the robot's total moving mass.

#### Drive Force and Acceleration

For a horizontal axis with moving mass $m$, acceleration $a$, and friction force $F_f$:

$$F_{drive}\approx m\,a+F_f$$

For a vertical axis, gravity adds:

$$F_{drive,Z}\approx m_Z\,(g+a)+F_f$$

(Use $g-a$ for downward acceleration. Counterbalance or a brake on vertical axes is common so the axis does not fall when power is lost.)

**Illustrative example** (assumed values): a $Z$ axis carries 8 kg total at 10 m/s² upward acceleration, with 20 N of friction.

$$F_{drive,Z}\approx 8\times(9.81+10)+20\approx 178\ \text{N}$$

Without a counterbalance, 78.5 N of that is gravity, which the motor must supply continuously while holding. This is one reason pneumatic or spring counterbalances are common on vertical axes.

#### Natural Frequency and Settling

The first structural mode of an axis with an effective stiffness $k$ and moving mass $m$:

$$f_n=\frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Adding tool mass lowers $f_n$, which lowers the servo bandwidth that can be used without exciting vibration and lengthens settling time. A long cantilevered $Z$ ram has low lateral stiffness, which lowers its mode further. [Inference: the actual mode shapes depend on frame and axis design, and are best measured on the finished system.]

### Tooling Implications

| Topic | Implication for end-effector design |
| --- | --- |
| **Fixed orientation** | The tool always faces the same direction unless a rotary axis is present. Gripper finger orientation and cable routing do not rotate, which simplifies dress packs. Orientation changes must come from a $C$ axis or part rotation. |
| **Mounting interface** | Z-axis ends often use a plate or a rotary flange rather than an ISO 9409-1 robot flange. Confirm the interface drawing, which may be a custom or module-specific bolt pattern. |
| **Tool length** | Long tools are practical, but long lever arms on the $Z$ carriage produce overturning moments and low stiffness. Keep the CoG close to the guide center. |
| **Tool mass** | Low mass is still valuable. It reduces the loads on every axis and improves acceleration. |
| **Tool changers** | Used on Cartesian systems for multi-product flexibility. Mass and moment capacity of the changer must be checked against the $Z$ axis limits. |
| **Multi-tool heads** | A fixed or indexed head carrying several grippers or nozzles is common. Pitch, mass, and moment must be budgeted for the whole head. |
| **Cable and hose routing** | Energy chains (drag chains) carry power and air to moving axes. Their weight and drag add to the axis loads, and the tool's own cables should leave without pulling on the tool. |
| **Compliance** | Because there is no wrist, compliance devices (floating plates, springs, RCC) at the tool compensate for straightness and squareness errors. |
| **Collision protection** | Breakaway couplings or overload clutches protect the tool and axis from a crash. Mount on the $Z$ end. |
| **Rotary axis ($C$)** | Adds inertia about the vertical. Tool inertia must stay within the rotary axis limits. |
| **Vertical axis safety** | Brakes, counterweights, or pneumatic balancing prevent the tool from dropping on power loss, and the tool's weight must be known to size them. |
| **Process forces** | Machining, pressing, and screwing reaction forces pass through the $Z$ axis and the carriage moment limits. Check them against the combined-load criterion. |

### Rotary and Tilt Axes at the Tool

When a Cartesian system needs to re-orient the tool, rotary axes are added at the $Z$ end.

| Axis | Description | Tooling concern |
| --- | --- | --- |
| **$C$ (rotation about vertical)** | Rotates the tool in the horizontal plane. Used for part orientation and gripper alignment. | Inertia about the vertical and eccentric load. Cable twist, which is handled by slip rings, rotary unions, or limited rotation. |
| **$A$ or $B$ (tilt)** | Tilts the tool around a horizontal axis. Used for angled access. | Adds moment and inertia, plus a lever arm that increases tool offset errors. |
| **Rotary union** | Passes air or vacuum through a rotating joint | Leakage, friction torque, and rotary speed limits. |

The inertia limit of a rotary axis follows the same principle as a robot wrist: for a tool of mass $m$ with CoG a distance $r$ from the rotation axis,

$$J=J_{cg}+m\,r^{2}$$

Keep the tool CoG close to the rotation axis to limit $J$ and unbalance.

### Accuracy, Repeatability, and Error Sources

Cartesian robots usually have good repeatability, but accuracy at the tool depends on a number of geometric error terms per axis.

#### Error Components per Axis

| Error | Description |
| --- | --- |
| **Positioning error** | Deviation along the axis from the commanded position. |
| **Straightness error (2 components)** | Deviation perpendicular to the axis, in the two other directions. |
| **Angular errors (pitch, yaw, roll)** | Rotation of the carriage about the three axes as it moves. |
| **Squareness error** | Deviation of the angle between two axes from 90°. |

A rigid-body axis therefore has 6 error components, and a three-axis machine has 21 geometric error terms, including 3 squareness errors. Many of these can be mapped and compensated in the controller.

#### Abbe Error

When the point of interest is offset from the measuring scale, an angular error converts to a position error. For a pitch or yaw error $\theta$ and an offset $L$ between the scale and the tool tip (the **Abbe offset**):

$$\delta_{Abbe}\approx\theta\,L$$

For example, a 20 arc-second ($9.7\times10^{-5}$ rad) pitch error with a 300 mm Abbe offset gives:

$$\delta\approx 9.7\times10^{-5}\times 300\ \text{mm}\approx 0.029\ \text{mm}$$

Long tools and long $Z$ rams enlarge the Abbe offset, so the tool length directly influences accuracy at the TCP. Placing the scale close to the TCP line, or using direct measurement at the tool, reduces it.

#### Thermal Growth

$$\Delta L=\alpha\,L\,\Delta T$$

A 3 m steel axis (α ≈ 12×10⁻⁶ /K) that warms by 5 K grows by about 0.18 mm. Aluminum structures (α ≈ 23×10⁻⁶ /K) grow nearly twice as much. [Inference: actual drift depends on the thermal gradient, axis constraint, and material.] Long-stroke gantries often use thermal compensation or a reference measurement at known points.

#### Sag and Deflection

A gantry beam spanning $L$ between supports and loaded at midspan by a force $F$ (simply supported) deflects by:

$$\delta=\frac{F\,L^{3}}{48\,E\,I}$$

For a cantilever of length $L$ loaded at the tip:

$$\delta=\frac{F\,L^{3}}{3\,E\,I}$$

Beam deflection varies with the position of the carriage on the beam, so errors are position dependent. Part of it can be mapped and compensated. The tool weight and process forces are part of the load $F$.

#### Typical Magnitudes

[Inference: indicative ranges compiled from general industry experience, not from any specific vendor. Always use the manufacturer's data and your own measurements.]

| System class | Repeatability | Notes |
| --- | --- | --- |
| Belt-driven linear module stack | about ±0.05 to ±0.1 mm | Belt stretch and backlash limit accuracy |
| Ball-screw driven XYZ | about ±0.005 to ±0.02 mm | Good for assembly and dispensing |
| Rack-and-pinion large gantry | about ±0.05 to ±0.2 mm | Backlash and structure compliance limit it |
| Linear-motor precision stage | sub-micron to a few microns | Needs controlled environment |

### Tooling Tolerance and Error Budget Considerations

Compared with an articulated arm, a Cartesian robot does not amplify angular wrist error across the tool length in the same way, but it has its own coupled effects:

- **Constant orientation** removes TCP reorientation error, because the tool does not rotate between moves (except via a $C$ axis).
- **Position dependence** of straightness, squareness, and beam deflection means that an error budget should be evaluated at the extremes of the work envelope.
- **Abbe offsets** convert angular errors of carriages into position errors at the tool tip, scaling with tool length.
- **Tool-side errors** (changer repeatability, gripper centering, finger deflection, thermal growth) apply exactly as on any other platform.

Statistical and worst-case stack methods apply as for other platforms. Add systematic terms linearly and combine independent random terms by root-sum-square.

### Selection Criteria: Cartesian Versus Other Platforms

| Criterion | Cartesian / gantry | Articulated arm | SCARA | Delta |
| --- | --- | --- | --- | --- |
| **Work envelope shape** | Rectangular, scalable | Spherical or toroidal | Cylindrical shell | Dome or cylinder |
| **Reach scalability** | Very high | Limited by arm size | Limited | Limited |
| **Tool orientation** | Fixed unless rotary added | Full 6-DOF | Vertical plus rotation | Vertical plus optional rotation |
| **Footprint relative to work area** | Large frame, efficient use of area | Compact, wastes reach in dead zones | Compact | Overhead frame |
| **Payload per size** | High, stiff structure | Moderate | Low to moderate | Low |
| **Speed** | Good with linear motors or belts, limited by mass on long axes | High | Very high in plane | Very high |
| **Programming simplicity** | High | Moderate | High | Moderate |
| **Cost for large workspaces** | Often lower per volume | Rises quickly | n/a | n/a |
| **Flexibility for complex 3D access** | Limited | High | Limited | Limited |

Cartesian and gantry platforms are a strong fit for large rectangular workspaces, high payloads at long strokes, palletizing, machine tending, and cells where orientation changes are few. They are a weaker fit for reaching into tight or complex geometry where a wrist is needed.

### Application Examples

| Application | Why a Cartesian or gantry platform | Tooling notes |
| --- | --- | --- |
| **Palletizing and depalletizing** | Large rectangular area, heavy loads, simple orientation needs | Vacuum or clamp-style gripper, $C$ axis for case orientation, check overturning moment from heavy loads |
| **Machine tending (overhead loader)** | Long travel along a line of machines, floor kept clear | Dual-gripper heads for fast part exchange, changer for multiple part families |
| **Pick-and-place on a conveyor or tray** | Straight-line motion over a defined area | Lightweight gripper or vacuum cups, multi-pickup heads |
| **3D printing and additive manufacturing** | Layered motion in X, Y, Z | Print head mass, cable management, thermal management |
| **Dispensing and gluing** | Path accuracy on a flat or mildly curved surface | Needle or valve mass, Z-axis compliance, calibration of the nozzle TCP |
| **Laser cutting, plasma, and waterjet** | Large flat sheets | Head collision protection, height control, rotating or tilting cutting head |
| **CNC machining and routing** | Large parts, rigid structure | Spindle mass and process forces dominate carriage loads |
| **Inspection and measurement** | Straight, orthogonal motion for coordinate measurement | Probe mass, thermal stability, Abbe offsets |
| **Laboratory automation** | Plate handling, pipetting across a bench | Low mass, clean motion, cross-contamination control |
| **Storage and retrieval, order picking** | Vertical stacks and aisles | Telescopic forks or gripper heads, high Z stroke |

### Worked Example: Checking a Gripper Against a Z-Axis Carriage

#### Scenario

A gantry's $Z$ ram is carried by a $Y$ carriage with two profile rails and four blocks. A vacuum gripper head is mounted at the lower end of the ram. All values are illustrative assumptions, not any specific product.

**System data**

| Item | Value |
| --- | --- |
| Tool and workpiece mass (together) | 6.0 kg |
| Tool and workpiece CoG, horizontal offset from ram axis | 80 mm |
| Z ram mass | 7.0 kg |
| Z ram CoG, horizontal offset from carriage guide center | 120 mm (cantilevered from the carriage face) |
| Tool CoG, horizontal offset from carriage guide center | 200 mm (120 mm ram offset plus 80 mm tool offset) |
| Vertical distance from guide center to ram CoG | 150 mm |
| Vertical distance from guide center to tool CoG | 380 mm |
| Peak horizontal acceleration | 8 m/s² |
| Carriage moment rating (pitch, $M_{x,perm}$) | 500 N·m (assumed, per carriage) |
| Carriage moment rating (yaw, $M_{z,perm}$) | 400 N·m (assumed, per carriage) |
| Design margin | 80 percent of rating (common practice, not a standard requirement) |

The horizontal acceleration is along the $Y$ direction (along the beam), the $Y$ rails run along $Y$, and the carriage face is perpendicular to $X$.

#### Calculations

**Static moment about the carriage (pitch, caused by weight at an offset in X):**

$$M_{static}=g\,(m_{ram}\,d_{ram}+m_{tool}\,d_{tool})=9.81\,(7.0\times0.120+6.0\times0.200)$$



$$M_{static}=9.81\,(0.84+1.20)=9.81\times2.04\approx 20.0\ \text{N·m}$$

**Dynamic moment during $Y$ acceleration (the inertial force acts at the CoG height and tips the carriage about the axis perpendicular to the motion):**

$$M_{dyn}=a\,(m_{ram}\,h_{ram}+m_{tool}\,h_{tool})=8\,(7.0\times0.150+6.0\times0.380)$$



$$M_{dyn}=8\,(1.05+2.28)=8\times3.33\approx 26.6\ \text{N·m}$$

**Python check**

```python
G = 9.81

m_tool, d_tool, h_tool = 6.0, 0.200, 0.380    # kg, m offset from guide center, m height
m_ram,  d_ram,  h_ram  = 7.0, 0.120, 0.150
a_y = 8.0                                      # m/s^2

M_static = G * (m_ram * d_ram + m_tool * d_tool)
M_dyn    = a_y * (m_ram * h_ram + m_tool * h_tool)

# The two moments act about different axes, so each is compared to its own rating
RATING_PITCH = 500.0   # N*m, assumed
RATING_YAW   = 400.0   # N*m, assumed
LIMIT        = 0.80    # design margin

print(f"Static moment (weight at offset) : {M_static:6.1f} N*m "
      f"-> {100*M_static/RATING_PITCH:4.1f} % of {RATING_PITCH:.0f}")
print(f"Dynamic moment (Y acceleration)  : {M_dyn:6.1f} N*m "
      f"-> {100*M_dyn/RATING_YAW:4.1f} % of {RATING_YAW:.0f}")

# Conservative combined check: sum the ratios as if both acted on the same rating
combined = M_static / RATING_PITCH + M_dyn / RATING_YAW
print(f"Combined ratio (conservative)    : {combined:.3f}  "
      f"{'PASS' if combined <= LIMIT else 'FAIL'}")
```

**Output**

Values are rounded. Exact formatting depends on the Python version.



```
Static moment (weight at offset) :   20.0 N*m -> 4.0 % of 500
Dynamic moment (Y acceleration)  :   26.6 N*m -> 6.7 % of 400
Combined ratio (conservative)    : 0.107  PASS
```

#### Interpretation

- The moment load is a small fraction of the assumed carriage rating, so the tool is well inside the carriage limit.
- The dynamic term is larger than the static term because the tool sits high above the guide center and the acceleration is high. Mass far from the guides magnifies the inertial moment.
- The more likely constraints in this design are **axis stiffness** (sag and settling of a cantilevered 6 kg tool on a long ram) and the **drive force** needed for acceleration, not the carriage rating.
- Lengthening the ram or increasing the tool mass raises moment linearly, and the tool offset raises static moment linearly. Each is easy to recheck with the script.

#### Drive Force Check on the Z Axis

$$F_{drive,Z}\approx(m_{tool}+m_{ram})(g+a_z)+F_f$$

With $a_z=5$ m/s² upward and $F_f=20$ N:

$$F_{drive,Z}\approx13.0\times(9.81+5)+20\approx 212.5\ \text{N}$$

Compare this against the axis's continuous and peak thrust rating, with margin. Adding a pneumatic balance cylinder carrying most of the 128 N static weight lowers the continuous force and heat in the motor.

### Safety and Operational Considerations

- **Vertical axis protection:** use brakes, counterbalance, or a mechanical lock to prevent falls on power loss. Account for the tool weight in the brake sizing.
- **Crush and trapping hazards:** gantry frames create nip points at bridges and rails. Guarding, light curtains, or area scanners are typical. Risk assessment follows ISO 10218 (robot safety) and ISO 12100 (machinery risk assessment). Check the edition and applicability for your project.
- **Overhead hazards:** an overhead gantry can drop loads over personnel areas. Gripper holding force should include a safety factor and be maintained when power or air is lost (for example with spring-held or vacuum-reservoir designs).
- **Collision protection:** breakaway couplings protect against crashes. Set the release force from the process and the tool's strength.
- **End stops and limit switches:** hard stops and software limits at each axis end prevent over-travel. The tool geometry sets the clearances at the extremes.
- **Energy chains and cables:** support and guide them so they cannot snag on the tool or the part.
- **Lockout and maintenance access:** long gantries need safe access to the carriages and the tool changer.

### Commissioning and Calibration

| Step | Purpose |
| --- | --- |
| **Mechanical alignment** | Set squareness between axes, parallelism of rails, and straightness within the specified tolerance |
| **Homing and reference** | Define the zero position of each axis with a reliable reference (switch plus index mark, or absolute encoder) |
| **Tool offset (TCP) calibration** | Measure the tool tip relative to the carriage reference, and store per tool |
| **Axis error mapping** | Measure positioning error along each axis (laser interferometer) and load a compensation table |
| **Squareness compensation** | Measure and correct angular deviation between axes |
| **Thermal warm-up** | Run a representative motion before critical production |
| **Payload and mass data** | Enter tool mass and CoG in the controller, where the drive uses feed-forward or gravity compensation |
| **Dynamic tuning** | Tune servo gains with the real tool, since added mass changes the loop |
| **Verification** | Measure positioning of a test artifact in production conditions |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Treating tool mass as insignificant because the axes are large | Mass multiplies across the axis stack, and lowers acceleration and increases settling time. |
| Placing the tool CoG far from the guide center | Large overturning moments, bearing wear, and stiffness loss. |
| Ignoring combined loading on the carriage | A tool passes each single-load rating but exceeds the combined-load condition. |
| Neglecting the Abbe offset on long tools | Angular carriage errors become position errors at the TCP. |
| Using one calibration for the whole envelope | Beam sag and straightness vary with position, so errors differ at the corners. |
| Missing counterbalance on a vertical axis | Higher motor heating, faster wear, and drop risk. |
| Unsupported energy chains pulling on the tool | Position shifts and added load that the payload figure does not include. |
| Specifying a standard ISO 9409-1 flange when none is present | Interface mismatch, so confirm the actual mounting interface. |
| Ignoring rotary axis inertia and unbalance | Vibration and positioning error during rotation. |
| Choosing a belt drive for a heavy, stiff process | Belt stretch and low stiffness cause position error under process forces. |

### Best-Practice Checklist

- Build a **mass and CoG budget** for the whole axis stack, then update it with each tool revision.
- Check carriage forces, moments, and the **combined-load condition** with static, acceleration, and process loads.
- Keep the **tool CoG close to the guide center** and the **ram short and stiff**.
- Select the **drive type** for the process stiffness, speed, and stroke, not for speed alone.
- Provide a **counterbalance or brake** on vertical axes.
- Evaluate the **error budget at the envelope extremes**, including Abbe offsets, sag, squareness, and thermal growth.
- Use **compliance, lead-ins, or sensing** when tolerances are tighter than the geometric error budget allows.
- Confirm the actual **mounting interface** and the cable and air routing before designing the tool.
- Map axis errors and calibrate the TCP, then **re-verify after any tool or mechanical change**.
- Keep a documented risk assessment and check the safety standards that apply in your region.

**Conclusion**

Cartesian and gantry robots trade the dexterity of an articulated arm for large, scalable, rectangular work envelopes, high stiffness, direct kinematics, and straightforward programming. For end-effector design, the key shifts are that tool orientation is fixed unless a rotary axis is added, that tool loads are judged by carriage forces, moments, and bearing life instead of a wrist payload, and that tool mass and CoG offset affect every axis in the stack. A sound tooling design keeps the tool light and compact, checks combined carriage loading, accounts for sag, Abbe, squareness, and thermal errors across the envelope, and uses compliance or sensing when the process tolerance is tighter than the geometric error budget allows.

**Related Topics**

- Linear axis sizing: drive selection, guide life, and combined-load calculations
- Rack-and-pinion and linear-motor gantry design
- Rotary axes, rotary unions, and cable management for gantry tooling
- Tool changers for gantry systems: moment and mass capacity
- Vertical axis counterbalance and brake design
- Axis error mapping, laser interferometry, and volumetric compensation
- Gantry structural design: beam deflection, natural frequency, and damping
- Multi-gripper heads and vacuum tooling for palletizing
- Collision protection and breakaway devices
- Safety standards for gantry cells (ISO 10218, ISO 12100)