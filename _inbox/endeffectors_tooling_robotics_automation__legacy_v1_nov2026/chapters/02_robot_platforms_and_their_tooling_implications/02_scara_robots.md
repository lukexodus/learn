## SCARA Robots


### Overview

A **SCARA robot** (Selective Compliance Assembly Robot Arm, also expanded as Selective Compliance Articulated Robot Arm) is a four-axis serial manipulator. Two parallel vertical-axis revolute joints position the tool in a horizontal plane. A vertical prismatic axis moves the tool up and down, and a final rotary axis spins it about the vertical. The architecture is commonly written **RRPR** (revolute, revolute, prismatic, revolute). The concept was developed in Japan in the late 1970s and is commonly credited to Hiroshi Makino's group at Yamanashi University.

SCARA robots are the standard platform for fast, accurate, light-payload work from above: electronics assembly, screw driving, dispensing, small-part pick-and-place, packaging, lab automation, and medical-device assembly. Wafer-handling robots in semiconductor fabs are horizontal-link arms with the same planar-plus-Z structure.

From a tooling perspective, the SCARA is defined by four things:

- **The tool mounts on a vertical shaft**, which is usually a hollow ball-screw spline shaft rather than a standard ISO flange.
- **Only four degrees of freedom exist.** The tool always points straight down (or up for ceiling mounting), so tilted approaches need special end-effectors or a different platform.
- **Rotational inertia about the shaft axis** and the **eccentricity of the tool's center of gravity** are the dominant load limits, rather than a wrist moment.
- **Selective compliance** (stiff vertically, compliant in the horizontal plane) can be exploited or must be compensated for, depending on the process.

### Kinematic Architecture

#### Joint Summary

| Axis | Type | Motion | Typical range (varies by model) | Function |
| --- | --- | --- | --- | --- |
| J1 | Revolute, vertical axis | Swings the first link about the base | About ±125° to ±170° | Sets the direction of the first link |
| J2 | Revolute, vertical axis | Swings the second link about the elbow | About ±120° to ±150° | Sets the radial extension and the elbow handedness |
| J3 | Prismatic, vertical | Shaft moves up and down (Z) | About 100 to 550 mm stroke | Lowers and raises the tool for pick, place, insert |
| J4 | Revolute, vertical axis (same shaft as J3) | Shaft rotates about its own axis | Commonly ±360° or more | Sets the tool yaw |

Joint ranges, Z strokes, and link lengths vary widely by manufacturer and series, so confirm them against the datasheet.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" role="img">
<title>SCARA robot: planar workspace and Z-axis tool shaft (svg_diagram)</title>
<rect x="0" y="0" width="800" height="460" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222">SCARA Robot: Planar Workspace and Z-Axis Tool Shaft (svg_diagram)</text>
<text x="170" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222">Top view: RR chain and workspace</text>
<text x="580" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222">Side view: Z shaft and tool</text>
<circle cx="170" cy="240" r="150" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="170" cy="240" r="41" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="170" y1="240" x2="221.7" y2="196.6" stroke="#546e7a" stroke-width="14" stroke-linecap="round" />
<line x1="221.7" y1="196.6" x2="303" y2="210.9" stroke="#78909c" stroke-width="12" stroke-linecap="round" />
<circle cx="170" cy="240" r="10" fill="#ffca28" stroke="#37474f" stroke-width="2" />
<circle cx="221.7" cy="196.6" r="9" fill="#ffca28" stroke="#37474f" stroke-width="2" />
<circle cx="303" cy="210.9" r="7" fill="#d32f2f" stroke="#37474f" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222">
<text x="140" y="268">J1 (θ1)</text>
<text x="190" y="172">J2 (θ2)</text>
<text x="215" y="236">tool axis (J3, J4)</text>
<text x="170" y="306" text-anchor="middle">Dead zone (r &lt; r_min)</text>
<text x="170" y="412" text-anchor="middle">Outer reach = L1 + L2</text>
</g>
<line x1="170" y1="283" x2="170" y2="294" stroke="#555" stroke-width="1" />
<line x1="390" y1="422" x2="790" y2="422" stroke="#555" stroke-width="3" />
<rect x="400" y="372" width="70" height="50" fill="#cfd8dc" stroke="#37474f" stroke-width="2" />
<rect x="420" y="318" width="30" height="54" fill="#b0bec5" stroke="#37474f" stroke-width="2" />
<rect x="420" y="296" width="100" height="22" rx="4" fill="#90a4ae" stroke="#37474f" stroke-width="2" />
<rect x="502" y="290" width="16" height="12" fill="#ffca28" stroke="#37474f" stroke-width="1.5" />
<rect x="500" y="270" width="114" height="22" rx="4" fill="#78909c" stroke="#37474f" stroke-width="2" />
<rect x="584" y="280" width="12" height="100" fill="#eceff1" stroke="#37474f" stroke-width="2" />
<rect x="568" y="380" width="44" height="14" fill="#8d6e63" stroke="#4e342e" stroke-width="2" />
<rect x="572" y="394" width="6" height="24" fill="#8d6e63" stroke="#4e342e" stroke-width="1.5" />
<rect x="602" y="394" width="6" height="24" fill="#8d6e63" stroke="#4e342e" stroke-width="1.5" />
<rect x="578" y="400" width="24" height="22" fill="#fff59d" stroke="#f9a825" stroke-width="2" />
<line x1="552" y1="300" x2="552" y2="378" stroke="#d32f2f" stroke-width="1.5" marker-start="url(#scara-arrow)" marker-end="url(#scara-arrow)" />
<path d="M 570 350 A 20 7 0 0 0 610 350" fill="none" stroke="#d32f2f" stroke-width="1.5" marker-end="url(#scara-arrow)" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222">
<text x="425" y="289">J1</text>
<text x="506" y="264">J2</text>
<text x="546" y="345" text-anchor="end">Z stroke (J3)</text>
<text x="625" y="312">Hollow spline shaft</text>
<text x="625" y="327">carries air / vacuum</text>
<text x="625" y="354">J4 roll about Z</text>
<text x="625" y="392">Gripper (tool)</text>
<text x="625" y="414">Workpiece</text>
<text x="400" y="440">Base (J1 drive)</text>
<text x="20" y="440">J2 travel limits create the inner dead zone.</text>
<text x="20" y="455" fill="#555">Schematic only; proportions vary by manufacturer.</text>
</g>
</svg>

#### Selective Compliance

The "selective compliance" in the name describes how the arm's stiffness depends on direction:

- **Vertical (Z) direction:** loads pass through the link structure acting as deep beams and through the ball-screw spline shaft. Stiffness is high.
- **Horizontal (XY) plane:** deflection is dominated by the torsional compliance of the J1 and J2 joints (gearing, belts, bearings), so the arm gives more readily.

This was originally seen as an advantage for peg-in-hole insertion, because lateral misalignment can be absorbed while the arm pushes firmly downward. The compliance is configuration-dependent. With joint stiffness matrix $K_q=\mathrm{diag}(k_1,k_2)$ and planar Jacobian $J_p$, the Cartesian compliance is:

$$C = J_p\,K_q^{-1}\,J_p^{T}$$

Near full extension, loads along the arm axis pass straight through the links and feel stiff. Tangential loads act with the full lever arm and feel compliant. The compliance is therefore anisotropic and varies with position. It is not a controlled, tunable property, which is why precision insertion tooling often adds a dedicated compliance device (see Compliance Devices below).

### Mathematical Foundations

#### Forward Kinematics

With link lengths $L_1$ and $L_2$, the shaft axis position in the base frame is:

$$x = L_1\cos\theta_1 + L_2\cos(\theta_1+\theta_2)$$



$$y = L_1\sin\theta_1 + L_2\sin(\theta_1+\theta_2)$$



$$z = z_0 - d_3$$

The tool yaw is $\phi = \theta_1 + \theta_2 + \theta_4$. The sign of the $\theta_4$ contribution and the direction of $d_3$ depend on the manufacturer's axis conventions, so verify them in the manual.

A standard Denavit–Hartenberg table (one common convention; others exist) is:

| Joint | $\theta_i$ | $d_i$ | $a_i$ | $\alpha_i$ |
| --- | --- | --- | --- | --- |
| 1 | $\theta_1$ | $d_1$ (base height) | $L_1$ | $0$ |
| 2 | $\theta_2$ | $0$ | $L_2$ | $\pi$ |
| 3 | $0$ | $d_3$ (variable) | $0$ | $0$ |
| 4 | $\theta_4$ | $d_4$ (tool length offset) | $0$ | $0$ |

Because the first, second, and fourth joint axes are parallel, the orientation of the tool is purely a yaw angle. Position and yaw are therefore nearly decoupled: $x$, $y$ depend only on $\theta_1,\theta_2$, $z$ only on $d_3$, and $\theta_4$ is set last.

#### Inverse Kinematics

For a target shaft position $(x,y)$ and yaw $\phi$:

$$\cos\theta_2 = \frac{x^2+y^2-L_1^2-L_2^2}{2L_1L_2}$$



$$\theta_2 = \pm\arccos(\cos\theta_2)$$



$$\theta_1 = \operatorname{atan2}(y,x) - \operatorname{atan2}\big(L_2\sin\theta_2,\; L_1+L_2\cos\theta_2\big)$$



$$\theta_4 = \phi - \theta_1 - \theta_2$$

The $\pm$ gives two solutions, commonly called **left-handed (elbow-left)** and **right-handed (elbow-right)**. The controller lets the programmer choose the *hand*, and switching hands mid-motion requires passing through the singularity described below.

**Tool center point offset.** If the TCP is offset by $t=(t_x,t_y)$ in the shaft frame (an off-axis tool, such as a screwdriver mounted beside the shaft), the shaft axis must be placed at:

$$p_{shaft} = p_{tcp} - R(\phi)\,t$$

For example, a TCP offset of $t=(0.02,0)$ m, a desired yaw of 30°, and a TCP target of $(0.30, 0.20)$ m give a shaft target of $(0.2827, 0.1900)$ m. The TCP then sweeps a circle around the shaft axis as $\theta_4$ changes, so the usable reach and the position error from yaw both depend on the offset.

**Example: Inverse Kinematics with Both Hands**

The link lengths are illustrative, not taken from a specific model.

```python
import math

def scara_ik(x, y, L1, L2, hand="left"):
    c2 = (x * x + y * y - L1**2 - L2**2) / (2 * L1 * L2)
    if abs(c2) > 1.0:
        raise ValueError("Target outside the annular workspace")
    s2 = math.sqrt(1.0 - c2 * c2)
    if hand == "right":
        s2 = -s2
    th2 = math.atan2(s2, c2)
    th1 = math.atan2(y, x) - math.atan2(L2 * s2, L1 + L2 * c2)
    return th1, th2

def scara_fk(th1, th2, L1, L2):
    x = L1 * math.cos(th1) + L2 * math.cos(th1 + th2)
    y = L1 * math.sin(th1) + L2 * math.sin(th1 + th2)
    return x, y

L1, L2 = 0.225, 0.275                       # metres
x, y, yaw = 0.30, 0.20, math.radians(30.0)  # shaft target and tool yaw

for hand in ("left", "right"):
    th1, th2 = scara_ik(x, y, L1, L2, hand)
    th4 = yaw - th1 - th2                   # shaft rotation for the requested yaw
    xf, yf = scara_fk(th1, th2, L1, L2)
    print(f"{hand:>5}: th1={math.degrees(th1):7.2f}  th2={math.degrees(th2):7.2f}  "
          f"th4={math.degrees(th4):7.2f}  FK=({xf:.4f}, {yf:.4f})")
```

**Output**



```
 left: th1= -15.98  th2=  88.26  th4= -42.28  FK=(0.3000, 0.2000)
right: th1=  83.36  th2= -88.26  th4=  34.90  FK=(0.3000, 0.2000)
```

Both solutions reach the same point, but they use different joint angles, and the shaft rotation needed for the same tool yaw differs by 77°. Which hand is selected can decide whether a tool's cables, or a long tool body, collide with a fixture.

#### Jacobian and Singularities

The planar Jacobian relating joint rates to shaft velocity is:

$$J_p =
\begin{bmatrix}
-L_1\sin\theta_1 - L_2\sin(\theta_1+\theta_2) & -L_2\sin(\theta_1+\theta_2) \\
L_1\cos\theta_1 + L_2\cos(\theta_1+\theta_2) & L_2\cos(\theta_1+\theta_2)
\end{bmatrix}$$



$$\det J_p = L_1L_2\sin\theta_2$$

Singularities occur at $\theta_2 = 0$ (arm fully extended) and $\theta_2 = \pm\pi$ (arm fully folded, usually outside the joint range). At the extended singularity the arm cannot move the shaft radially, and small tangential moves near it need very high J1 and J2 speeds. Paths that cross the boundary between hands must pass through it, which is why controllers reject or slow them.

Because the tool always points vertically, SCARA robots have **no wrist singularity**. This is a real simplification compared with six-axis arms, but the same elbow singularity limits the extreme edge of the workspace.

#### Workspace

The workspace in the plane is an annulus, truncated by the J1 and J2 joint limits. The outer radius is:

$$r_{max} = L_1 + L_2$$

If J2 can swing at most $\theta_{2,max}$ from the straight-out position, the inner radius is:

$$r_{min} = \sqrt{L_1^2 + L_2^2 + 2L_1L_2\cos\theta_{2,max}}$$

For $L_1=225$ mm, $L_2=275$ mm and $\theta_{2,max}=150°$, $r_{min}\approx 138$ mm. With J1 limited to a range smaller than 360°, the annulus is a sector, so the area behind the base is often unreachable. The reachable 3D region is that annulus extruded over the Z stroke.

**Tooling implications**

- Check the **shaft axis** (not only the tool tip) against the annulus. An off-axis tool shifts the effective reach by up to the offset distance.
- Place frequently used targets in the middle of the annulus, where the arm is far from both singularities and joint limits.
- A tool with a long horizontal extent reduces the usable region near the base because of body collisions with the arm.

### Dynamics and Load Limits

#### Inertia Dominates

A SCARA arm is fast partly because gravity acts only along Z and does not load J1 and J2. The limiting quantity for the tool is therefore **rotational inertia**, not static moment.

- **J4 (shaft rotation):** the load inertia about the shaft axis must stay within the allowable value.



  $$I_{J4} = \sum_i \left(I_{cg,i} + m_i d_i^{2}\right)$$

  Here $d_i$ is the distance of each item's center of gravity from the shaft axis, and the parallel-axis term makes eccentric masses expensive.
- **J1 and J2:** the inertia seen by J1 grows roughly with the square of the load's distance from the base axis, $I_{J1}\approx m_p r^2$, so extended moves with heavy tools are slower than compact ones.
- **Z (J3):** the shaft carries the full weight. The vertical load is $F_z = m g + m a_z$, and any process thrust (press-fitting, screw pushing) adds to it. The Z drive and the ball screw set the maximum thrust, and many models list rated thrust in the tens to low hundreds of newtons [Inference]; check the datasheet.
- **Eccentric loads:** an off-axis center of gravity puts a bending moment on the spline shaft. Excess load shortens life and degrades accuracy, so the datasheet usually specifies an allowable offset.

Point-to-point time with maximum speed $v_{max}$ and acceleration $a$ over a distance $d$ follows the trapezoidal profile:

$$t = \frac{d}{v_{max}} + \frac{v_{max}}{a} \quad (d \ge v_{max}^2/a)$$



$$t = 2\sqrt{\frac{d}{a}} \quad (d < v_{max}^2/a)$$

Because Z moves are short, they usually fall in the triangular regime, so Z acceleration matters more than Z top speed in pick-and-place cycles. Controller parameters for payload weight and inertia usually adjust acceleration automatically, but they only work if the programmer sets them correctly for each tool and workpiece.

**Example: Shaft Load and J4 Torque Estimate**

The limits are hypothetical, so replace them with datasheet values.

```python
import math

items = [
    {"name": "gripper",   "m": 1.2, "d": 0.03, "Icg": 0.0008},
    {"name": "workpiece", "m": 0.3, "d": 0.05, "Icg": 0.0002},
]
limits = {"mass": 3.0, "inertia": 0.010}     # hypothetical rated values

m_tot = sum(i["m"] for i in items)
inertia = sum(i["Icg"] + i["m"] * i["d"] ** 2 for i in items)
print(f"Total mass    : {m_tot:.2f} kg / {limits['mass']:.2f} kg -> {100*m_tot/limits['mass']:.1f} %")
print(f"Shaft inertia : {inertia:.5f} kg·m² / {limits['inertia']:.5f} kg·m² -> {100*inertia/limits['inertia']:.1f} %")

theta, t_move = math.pi, 0.30                # 180° rotation in 0.30 s, triangular profile
alpha = 4 * theta / t_move ** 2
print(f"Peak angular accel: {alpha:.2f} rad/s²")
print(f"Peak torque on J4 : {inertia * alpha:.3f} N·m")
```

**Output**



```
Total mass    : 1.50 kg / 3.00 kg -> 50.0 %
Shaft inertia : 0.00283 kg·m² / 0.01000 kg·m² -> 28.3 %
Peak angular accel: 139.63 rad/s²
Peak torque on J4 : 0.395 N·m
```

The torque figure is the load-only contribution at the shaft. It excludes friction, the motor and gearbox reflected inertia, and the cable load, which are usually substantial. Use it for screening only. The manufacturer's selection software and the controller's load settings give the authoritative result, and behavior varies by model.

### Performance Specifications

| Specification | Meaning | Typical range (family-dependent) | Tooling relevance |
| --- | --- | --- | --- |
| Reach (L1 + L2) | Maximum horizontal distance from J1 | About 100 mm to 1200 mm | Sets cell layout and tool offset budget |
| Rated and maximum payload | Mass at the shaft end | About 0.5 kg to 20 kg | Includes tool, workpiece, sensors, and any lines on the shaft |
| Allowable shaft inertia | Rotational inertia about J4 | Rated and maximum values are listed separately | Often the first limit reached |
| Z stroke | Shaft vertical travel | About 100 to 550 mm | Must cover pick, place, and clearance heights with the tool length |
| Repeatability (ISO 9283 method) | Return to a taught pose | Often about ±0.005 to ±0.02 mm in XY | Process tolerance budget; excludes tool error |
| Standard cycle time | Round trip for a short pick-and-place move (for example 25 / 300 / 25 mm with a light load) | Often quoted around 0.3 to 0.6 s on small and medium models [Inference] | Depends strongly on load and inertia |
| Protection class | IP rating, cleanroom class | IP20 to IP67; cleanroom variants exist | Seals, materials, and venting of the shaft |

Always compare cycle times at the same payload and move definition, since manufacturers quote them under light-load conditions.

### Tool Interface and the Z Shaft

Most SCARA robots do not use the ISO 9409-1 flange common on larger arms. The tool mounts on the end of a **ball-screw spline shaft**, a single shaft that combines a ball screw (for Z motion) and a spline (for rotation). The shaft is often **hollow**, with a bore that can carry vacuum or compressed air.

**Common mounting approaches**

| Method | Description | Consideration |
| --- | --- | --- |
| Clamped adapter | Collar or sleeve clamped onto the shaft | Simple; keep the clamp coaxial and rigid; avoid over-tightening on the spline |
| Flange or plate adapter | Machined plate fixed to the shaft end (threaded end or fitted flange) | Allows standard grippers; adds mass and moment arm |
| Through-bore fitting | Vacuum or air fitting in the hollow shaft | Simplest for vacuum pads; fitting rotates with J4 |
| Quick-change plate | Manual quick-release for format changes | Automatic changers are less common because of low payload and inertia budgets |

If a standardized automatic exchange interface is needed, the mechanical standard for end-effector exchange systems is ISO 11593. Master plates add mass and length, which count against the shaft's payload and inertia limits.

**Tool design guidelines**

| Guideline | Reason |
| --- | --- |
| Keep the tool's center of gravity on or close to the shaft axis | Minimizes $m d^2$ inertia and spline bending |
| Make the tool as light and compact as practical (aluminum, plastics, carbon fiber) | Lower mass and inertia allow higher acceleration |
| Keep the tool short | Length increases the lever arm on the spline bearings and reduces the Z clearance |
| Balance off-axis tools with a counter-mass or symmetric layout | Reduces vibration at the end of fast rotations |
| Use compliance in the tool where the process needs it | The arm's built-in compliance is not controlled |
| Add part-presence sensing at the tool | Grip failures are common in high-speed cycles |
| Verify the tool at minimum and maximum Z | The shaft emerges from the arm at different heights |

### Utility Routing

SCARA arms usually route utilities **through the arm** for protection against snagging:

- **User wiring and air tubes** run from the base through the hollow joints to an outlet near the Z shaft. The number of tubes and wires varies by model, so check the datasheet.
- **Hollow shaft:** vacuum or air can run down the shaft bore. A rotary fitting or a flexible loop absorbs the J4 rotation and the Z travel.
- **External dress:** a bracket on the arm holds a loop of cable or tube hanging toward the tool. The loop must tolerate Z movement and J4 rotation, and must not catch the end of the arm.

**Rules of thumb**

- Allow enough slack for the full $\theta_4$ travel and the full Z stroke at the same time, since cable twist and cable stretch combine.
- Keep tubes and wires at or above their minimum bend radius, and use high-flex cable on moving sections.
- Choose vacuum tubing with a large enough bore, because long, narrow tubes slow vacuum response and add cycle time.
- Lubricant and particles can escape from the spline shaft. Cleanroom models use sealed or vented shafts with extraction ports, and the tool materials must be compatible with the cleanroom class.

### End-Effector Types and Applications

| Application | Typical end-effector | SCARA-specific considerations |
| --- | --- | --- |
| Pick-and-place of small parts | Vacuum pad, parallel pneumatic or electric gripper | Short strokes and fast cycles; keep the tool light; set the payload parameters correctly |
| Screw fastening | Electric screwdriver, screw feeder, torque monitor | Reaction torque acts on J4; thrust acts on Z; usually an off-axis tool, so TCP calibration matters |
| Dispensing and sealing | Needle, jet, or valve | Accurate TCP; tube slack for hoses; a planar path makes it an ideal use of the XY compliance-free motion |
| Press-fit and insertion | Gripper with a compliance device and force sensing | Thrust within the Z limit; compliance device rather than relying on arm compliance |
| Assembly with several parts | Multi-nozzle or gang tool with pitch change | Higher mass and inertia; check the shaft limit |
| Inspection and measurement | Camera, laser displacement sensor, probe | A calibrated hand-eye transform; camera mass on the shaft or arm |
| Soldering, marking, laser processing | Iron, pen, laser head | Heat and fume management; fiber or cable routing |
| Wafer and substrate handling | Thin-blade or vacuum end-effector | Cleanroom variant; flatness and particle control; low vibration |

#### Compliance Devices

For tight-tolerance insertion, a separate compliance device is more repeatable than the arm's own configuration-dependent compliance. Examples include floating XY units, remote center compliance (RCC) devices, spring-loaded Z compliance for pressing, and breakaway collision protection. Each adds length and mass to the tool, so include it in the load and inertia budget.

#### Vision and Calibration

- **Camera mounting:** a camera fixed above the work area is simplest, while an arm-mounted camera adds mass but covers a wider area. An up-looking camera views the part held by the tool and measures its pose error in the gripper.
- **Part-in-hand correction:** the shaft axis is the rotation center, so an angular error is corrected by rotating $\theta_4$ and a position error by shifting the XY target. Compute the rotation about the shaft axis first.
- **Hand-eye calibration:** map camera pixels to robot XY coordinates (a planar homography or an affine transform is typically enough for a downward-looking camera). Recalibrate after any camera or tool-offset change.
- **TCP and tool offset calibration:** for off-axis tools, rotate $\theta_4$ through several angles over a fixed reference and solve for the offset $t$ that keeps the TCP stationary. This uses the same least-squares idea as pivot calibration.

### Motion Types

| Motion | Behavior | Tooling note |
| --- | --- | --- |
| Point-to-point (PTP) | Joints move together to the target; the tool path is curved | Fastest for free-space moves |
| Linear / continuous path | Straight line at the TCP | Needed for dispensing and sealing; passes near the extended singularity can fail or slow down |
| Arc and spline | Curved TCP paths | Used for seams and contours |
| Arch (jump) motion | Lift Z, move in XY, lower Z with overlapped, blended motion | Often called arch, jump, or gate motion; shortens pick-and-place cycles; the lift height must clear the tallest obstacle plus the tool |
| Conveyor tracking | Follow moving parts with an encoder | Dynamic accuracy depends on payload and load settings |

### Mounting and Variants

| Variant | Description | Note |
| --- | --- | --- |
| Tabletop (standard) | Base on a rigid table or frame | Frame stiffness limits settling time |
| Ceiling mount | Inverted base, tool pointing down from above | Some models are specifically designed for it, and the controller must know the mounting |
| Wall mount | Arm swings in a vertical plane (specific variants only) | Gravity then loads J1 and J2, which changes the load limits and tool-weight effects |
| Cleanroom | Sealed joints and shaft extraction | Lower particle emission; tool materials must match |
| Dust and splash-proof | Higher IP rating | Seals around the shaft; check the maximum wash conditions |
| Collaborative SCARA | Force or torque limiting, soft covers | The tool still creates the hazard (see below) |
| Dual-arm or multi-arm | Two arms sharing a workspace | Interference zones; coordinated programming |

Mounting rigidity matters more than it seems. Base flexing at the high accelerations used by SCARA robots shows up as residual vibration at the tool and longer settling time.

### Safety and Standards

Relevant standards include:

- **ISO 10218-1 and ISO 10218-2** for robot and robot-system safety. Check the current edition, since the standards were revised recently.
- **ISO 13849-1** for the performance level of safety-related control functions.
- **ISO 9283** for performance criteria such as repeatability.
- **ISO 8373** for robot vocabulary.
- **ISO 11593** for automatic end-effector exchange systems.
- **ISO 14644** for cleanroom air cleanliness classes, and **IEC 60529** for ingress-protection ratings.
- **ISO/TS 15066** for collaborative operation (some of its content may now be incorporated into the revised ISO 10218; confirm in the current documents).

**Tooling-specific safety points**

- The **Z shaft can fall** when the brake is released or power is lost. Use the brake-release function carefully and keep hands and objects clear of the tool and the part below it.
- **Pinch points** exist between the two links near the elbow, and between the tool and the work surface.
- A gripper should hold the part on loss of air or power (self-locking or spring-closed designs), because a SCARA's fast rotation can fling a loosened part.
- A collaborative SCARA is only as safe as its tool. Sharp edges, a heavy tool, a screwdriver bit, or a heated nozzle can make the system non-collaborative, so the risk assessment must include the end-effector and the workpiece.
- Use controller-configured speed limits, joint limits, and safety zones where available, and validate them against the controller documentation.

### Comparison with Other Platforms

An **articulated six-axis robot** is a serial arm of six revolute joints that can place the tool at an arbitrary position and orientation within its workspace. A **delta (parallel) robot** uses three or four arms in a closed kinematic loop to move a light platform at very high speed. A **Cartesian (gantry) robot** moves along orthogonal linear axes.

| Platform | Axes | Strengths | Limits for tooling |
| --- | --- | --- | --- |
| SCARA | 4 (X, Y via two rotary joints, Z, yaw) | Fast planar moves, high repeatability, stiff in Z, compact for its reach | Vertical tool only; no tilt; payload and shaft inertia limits; dead zone near base |
| Articulated six-axis | 6 | Full tool orientation, large envelope, wide payload range | Slower on short planar moves, singularities, wrist moment limits, cable routing |
| Delta | 3 to 4 | Very high speed on light parts | Small workspace, low payload, tool hangs from a fixed platform |
| Cartesian / gantry | 3 to 6 | Large area, high stiffness, simple kinematics | Needs space or a frame; slower than SCARA for small areas |
| Collaborative six-axis | 6 | Safe near people, easy programming | Lower speed and payload than industrial arms |

A useful rule of thumb is to pick a SCARA when the task is dominated by vertical approach, short strokes, and cycle time, and to pick a six-axis arm when tilted approaches, large reach, or heavy tools are required.

### Selection Workflow

```mermaid
flowchart TD
    A["Define task and tool: pick, insert, screw, dispense, inspect"] --> B{"Vertical approach with only yaw rotation sufficient?"}
    B -- "No" --> C["Consider a six-axis, delta or Cartesian platform"]
    B -- "Yes" --> D["Estimate masses: tool, part, sensors, lines, compliance device"]
    D --> E{"Mass within rated payload?"}
    E -- "No" --> F["Lighten the tool or select a larger SCARA"]
    F --> D
    E -- "Yes" --> G{"Shaft inertia within allowable value, with offsets included?"}
    G -- "No" --> H["Move the center of gravity to the shaft axis, shorten the tool, or select a larger model"]
    H --> D
    G -- "Yes" --> I{"Shaft axis reaches all targets, outside the dead zone, with the tool offset?"}
    I -- "No" --> J["Change layout, tool offset, or reach"]
    J --> I
    I -- "Yes" --> K{"Z stroke covers pick, place and clearance heights with the tool length?"}
    K -- "No" --> L["Change tool length, mounting height, or model"]
    L --> K
    K -- "Yes" --> M["Plan utility routing: through-arm lines, hollow shaft, slack for Z and J4"]
    M --> N["Define TCP, payload weight and inertia in the controller"]
    N --> O["Choose hand per target, check singularity and arch motion heights"]
    O --> P["Safety review and validation on the real cell"]
```

### Common Pitfalls

- **Selecting by payload mass only.** The shaft inertia limit is often reached first, especially with off-axis or multi-nozzle tools.
- **Off-axis centers of gravity.** The $m d^2$ term, spline bending, and vibration all grow with the offset.
- **Wrong payload and inertia settings in the controller.** Acceleration is not automatically derated, which causes vibration, overload alarms, and reduced life.
- **Ignoring the tool's effect on reach.** The usable envelope depends on where the shaft axis can go, and an offset tool can push targets into the dead zone.
- **Insufficient Z clearance.** The tool length and the arch lift height must clear fixtures at every position.
- **Cable twist and stretch.** J4 rotation combined with Z travel overstresses tubes and wires that have too little slack.
- **Relying on the arm's built-in compliance.** It is anisotropic and configuration-dependent, so add a compliance device for tight insertions.
- **Changing hands mid-path.** This requires passing through the extended singularity.
- **Soft mounting.** A flexible table adds settling time and defeats the arm's repeatability.
- **Forgetting the brake and Z drop.** The shaft can move when the brake is released, which is a hazard to people and to the tool.

**Key Points**

- A SCARA is an RRPR arm: two vertical-axis rotary joints position the tool in the plane, a prismatic Z axis raises and lowers it, and a fourth rotary axis sets yaw.
- The inverse kinematics are closed-form with two solutions (left and right hand), and $\det J_p = L_1L_2\sin\theta_2$ shows the only singularities are at full extension or full fold.
- The tool mounts on a manufacturer-specific, often hollow, ball-screw spline shaft rather than a standard ISO flange, and the shaft carries both the Z load and the J4 rotation.
- Shaft inertia (with the $m d^2$ eccentricity term), payload mass, Z thrust, and allowable center-of-gravity offset are the main limits on tool design.
- Selective compliance is a side effect of the structure, not a controllable property, so add a compliance device for insertion tasks.
- Utility routing, Z clearance, TCP offset calibration, the Z-axis brake, and the end-effector's own hazards must all be included in the integration and safety review.

**Conclusion**

SCARA robots are the leading platform for fast, accurate, top-down work on small parts because their planar geometry, stiff Z axis, and light moving mass allow very short cycle times with high repeatability. The same architecture constrains the end-effector: the tool mounts on a single vertical shaft, can only rotate about the vertical, and must stay within tight inertia and eccentricity limits. Successful tooling for a SCARA therefore keeps the tool light, compact, and balanced about the shaft axis, routes utilities through the arm and shaft with enough slack, and defines the TCP, payload, and inertia accurately in the controller. Numerical limits and behavior vary by manufacturer, model, and controller version, so confirm them in the official documentation.

**Next Steps**

- Compare the shaft inertia and payload tables of two or three SCARA families and practice screening a tool design against them.
- Practice TCP offset calibration for an off-axis tool, and verify it by rotating $\theta_4$ over a fixed reference point.
- Design a simple vacuum gripper and a compliant insertion tool for a SCARA, and check the mass, inertia, and Z clearance budgets.

**Related Topics**

- Ball-screw spline shaft design, lubrication, and allowable loads
- Vacuum gripper design and hollow-shaft vacuum routing
- Remote center compliance (RCC) and floating compliance devices
- Force and torque sensing for insertion and screw driving
- Vision-guided SCARA: hand-eye calibration and part-in-hand correction
- Arch (jump) motion planning and cycle-time optimization
- Articulated six-axis, delta, Cartesian, and collaborative robot platforms
- Cleanroom robots and wafer-handling end-effectors
- Automatic tool changers and ISO 11593 interfaces
- Safety standards ISO 10218 and risk assessment for end-effectors