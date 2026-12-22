## Payload Ratings and Load Diagrams

### Overview

A robot's **payload rating** states how much load its mechanical interface (the tool flange, and in some cases the forearm or base) can carry while still meeting its published performance, such as speed, acceleration, repeatability, and service life. A **load diagram** extends that single number into a map of the combinations of mass, center-of-gravity (CoG) position, and inertia the manufacturer allows.

For end-effector design, the payload rating is the budget that every gripper, tool changer, sensor, cable, and workpiece must share. Choosing a tool that exceeds it can cause overload faults, protective stops, accelerated gearbox wear, positioning errors, and unsafe behavior in collaborative applications.

**Key Points**

- Payload is a mass, a CoG location, and an inertia, not just a mass.
- The rated payload normally includes the end effector, not only the workpiece.
- A tool that passes the "kg" check can still fail the wrist-moment or inertia check.
- Load diagrams are vendor-specific. Always read axes, reference points, and footnotes before using one.
- Controller payload data must match the real load, or motion planning, gravity compensation, and safety functions will be wrong.

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Flange (mechanical interface)** | The robot's last-link mounting surface, commonly dimensioned per ISO 9409-1. Load data is usually referenced to it. |
| **Rated payload** | The maximum mass the manufacturer guarantees at the stated reference conditions (reference CoG position, speed, acceleration, mounting). |
| **Maximum payload** | A higher mass sometimes permitted with a reduced CoG distance, reduced speed or acceleration, or both. Not every vendor defines it. |
| **Load CoG (center of mass)** | The composite CoG of everything attached beyond the flange, expressed in flange coordinates $(x, y, z)$. |
| **Load moment (static wrist moment)** | The gravity torque the load exerts about a wrist axis, $M = m\,g\,d$. |
| **Load inertia** | The resistance of the load to angular acceleration about a wrist axis, in kg·m². |
| **Arm (forearm) load** | An additional rated mass allowed on the forearm or upper arm, for items such as cameras, valve packs, or dress packs. |
| **Tool Center Point (TCP)** | The working point of the tool. It is not necessarily the CoG. |
| **Derating** | Reducing speed, acceleration, or allowed mass because the load, reach, or orientation is outside the reference case. |

### What Counts as Payload

Every item beyond the flange is part of the payload:

$$m_{total} = m_{adapter} + m_{sensor} + m_{changer} + m_{tool} + m_{fingers} + m_{workpiece} + m_{cables\ and\ hoses\ (share\ carried)}$$

Commonly forgotten items:

- Adapter plates, spacer rings, and compliance devices.
- Force/torque sensors and the robot-side half of a quick changer.
- Tool-side changer half and fixed or custom fingers.
- Pneumatic fittings, valve manifolds, vacuum generators, and cameras mounted on the tool.
- Cable and hose weight that hangs from the tool (the unsupported fraction).
- Residual material such as adhesive cartridges, coolant, or a pallet of parts held in the gripper.
- **Two states:** tool empty and tool loaded. Both must be inside the envelope, and many controllers let you switch payload data when a part is grasped or released.

### Physical Basis

#### Static Load: Mass and Moment

Gravity acts on the composite CoG. For a CoG located a distance $d$ from a wrist axis, the worst-case static moment (when the lever arm is horizontal) is:

$$M = m\,g\,d$$

If the allowable wrist moment is $M_{max}$, the allowable mass at a given distance is:

$$m \le \frac{M_{max}}{g\,d}$$

This hyperbolic relationship is why most load diagrams show a flat **plateau** (limited by rated mass) followed by a **falling curve** (limited by wrist moment) as the CoG moves away from the flange.

#### Composite CoG

$$\vec{r}_{cg} = \frac{\sum_i m_i\,\vec{r}_i}{\sum_i m_i}$$

#### Inertia

For a point-mass model, the inertia about an axis is:

$$J = \sum_i m_i\,r_{\perp,i}^2$$

where $r_{\perp,i}$ is the perpendicular distance of component $i$ from the axis. If inertia is known about the CoG, the parallel-axis theorem moves it to another axis a distance $d$ away:

$$J = J_{cg} + m\,d^2$$

Inertia grows with the **square** of distance, so long fingers or an offset workpiece can limit performance even when mass and moment pass.

#### Dynamic Load

During acceleration, the wrist must also supply torque to accelerate the load:

$$\tau_{dyn} \approx J\,\alpha$$

Total joint demand is roughly gravity torque plus dynamic torque. The static moment rating covers only the gravity part, so manufacturers also publish inertia limits and derating rules.

### Anatomy of a Load Diagram

A typical payload-versus-CoG-distance diagram has three regions:

1. A **plateau** at the rated payload, valid while the CoG is within a reference distance of the flange.
2. A **decaying curve** where the wrist-moment limit governs: $m \cdot L \approx \text{const}$.
3. A **forbidden region** above the curve.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Payload vs. CoG Distance Load Diagram (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="70" y1="256.7" x2="570" y2="256.7" />
<line x1="70" y1="213.3" x2="570" y2="213.3" />
<line x1="70" y1="170" x2="570" y2="170" />
<line x1="70" y1="126.7" x2="570" y2="126.7" />
<line x1="70" y1="83.3" x2="570" y2="83.3" />
<line x1="70" y1="40" x2="570" y2="40" />
<line x1="153.3" y1="40" x2="153.3" y2="300" />
<line x1="236.7" y1="40" x2="236.7" y2="300" />
<line x1="320" y1="40" x2="320" y2="300" />
<line x1="403.3" y1="40" x2="403.3" y2="300" />
<line x1="486.7" y1="40" x2="486.7" y2="300" />
<line x1="570" y1="40" x2="570" y2="300" />
</g>
<polygon points="70,300 70,83.3 203.3,83.3 220,107.4 236.7,126.7 320,184.4 403.3,213.3 486.7,230.7 570,242.2 570,300" fill="#d6f0d6" />
<polygon points="203.3,83.3 220,107.4 236.7,126.7 320,184.4 403.3,213.3 486.7,230.7 570,242.2 570,40 203.3,40" fill="#fbe0e0" />
<polyline points="70,83.3 203.3,83.3 220,107.4 236.7,126.7 320,184.4 403.3,213.3 486.7,230.7 570,242.2" fill="none" stroke="#1b6b1b" stroke-width="3" />
<line x1="70" y1="83.3" x2="203.3" y2="83.3" stroke="#1b6b1b" stroke-width="3" />
<line x1="203.3" y1="83.3" x2="203.3" y2="300" stroke="#777777" stroke-width="1" stroke-dasharray="5,4" />
<line x1="70" y1="300" x2="570" y2="300" stroke="#111111" stroke-width="2" />
<line x1="70" y1="40" x2="70" y2="300" stroke="#111111" stroke-width="2" />
<g font-size="11" fill="#111111" text-anchor="middle">
<text x="70" y="316">0</text>
<text x="153.3" y="316">100</text>
<text x="236.7" y="316">200</text>
<text x="320" y="316">300</text>
<text x="403.3" y="316">400</text>
<text x="486.7" y="316">500</text>
<text x="570" y="316">600</text>
</g>
<g font-size="11" fill="#111111" text-anchor="end">
<text x="63" y="304">0</text>
<text x="63" y="260.7">1</text>
<text x="63" y="217.3">2</text>
<text x="63" y="174">3</text>
<text x="63" y="130.7">4</text>
<text x="63" y="87.3">5</text>
<text x="63" y="44">6</text>
</g>
<text x="320" y="340" text-anchor="middle" font-size="12" fill="#111111">Distance of load CoG from flange, L (mm)</text>
<text x="20" y="170" text-anchor="middle" font-size="12" fill="#111111" transform="rotate(-90 20 170)">Payload mass m (kg)</text>
<text x="136" y="74" text-anchor="middle" font-size="11" fill="#1b6b1b">Plateau: rated payload (5 kg)</text>
<text x="215" y="292" font-size="11" fill="#555555">L0 = 160 mm</text>
<text x="455" y="205" font-size="11" fill="#1b6b1b" text-anchor="middle">Wrist-moment limit: m·L = const</text>
<text x="450" y="110" font-size="12" fill="#a02020" text-anchor="middle">Not permitted</text>
<text x="150" y="250" font-size="12" fill="#1b6b1b" text-anchor="middle">Permitted envelope</text>
<circle cx="173.2" cy="128.8" r="6" fill="#1b6b1b" stroke="#ffffff" stroke-width="1.5" />
<text x="183" y="148" font-size="11" fill="#111111">A: 3.95 kg at 124 mm (inside)</text>
<circle cx="361.7" cy="170" r="6" fill="#c02020" stroke="#ffffff" stroke-width="1.5" />
<text x="371" y="162" font-size="11" fill="#111111">B: 3 kg at 350 mm (outside)</text>
<text x="320" y="372" text-anchor="middle" font-size="10" fill="#555555">Illustrative robot only. Not vendor data. Hyperbola constant m·L = 800 kg·mm.</text>
</svg>

**How to read a load diagram (step by step)**

1. Identify the **reference point** for the distance axis: flange face, flange center, or wrist-axis intersection.
2. Identify which **mass** is plotted (total payload including the tool, or workpiece only).
3. Note if there are **separate diagrams or curves** for different mounting orientations, speeds, or axes (for example $L_{xy}$ and $L_z$ offsets in separate views).
4. Compute your composite mass and CoG and plot the point. It must fall inside the envelope with margin.
5. Check the additional **moment and inertia tables** for each wrist axis. The mass-versus-distance diagram is necessary but usually **not sufficient**.

### Load Diagram Formats Across Robot Types

| Robot type | Typical rating format | Tooling implication |
| --- | --- | --- |
| **6-axis articulated (industrial)** | Rated payload, plus a load diagram (mass versus CoG offsets), plus allowable wrist moments and inertias for J4, J5, and J6. Some models add a forearm/arm load rating. | Check all three wrist axes. J6 inertia is often the first limit for large offset tools. |
| **Collaborative robot (cobot)** | Single rated payload, sometimes with a payload-versus-CoG-offset chart. Payload and CoG are entered in the controller and feed collision/force-limiting functions. | A wrong payload setting can degrade the safety-related force estimation as well as motion quality. Consult the manufacturer's documentation. |
| **SCARA** | Rated payload plus a maximum **moment of inertia about the rotating axis** (rotation of the Z-spline), often given with acceleration derating. | Inertia about the vertical axis dominates. Fingers or workpieces far from the axis reduce usable speed. |
| **Delta / parallel** | Low rated payload (including the gripper), specified for a reference motion cycle; the rating can fall quickly with higher acceleration. | Every gram of end-effector mass counts. Lightweight vacuum or composite tools are typical. |
| **Cartesian / gantry** | Per-carriage force and moment ratings ($F_x, F_y, F_z, M_x, M_y, M_z$), plus guide/bearing life ratings and a load-versus-offset diagram. | Long tools create large overturning moments on the carriage. Check bearing life under combined loading. |
| **Mobile manipulator (AMR plus arm)** | Arm payload as above, plus platform payload and a tip-over/stability limit that depends on arm extension. | Arm payload at full extension shifts the system CoG. Check platform stability, not only the arm rating. |

Vendor formats, naming, and reference points differ, so treat the table as a general guide and confirm details against the manufacturer's data sheet.

### Wrist Moment and Inertia Limits

Many data sheets list, per wrist axis:

- **Allowable load moment** (N·m), the static gravity torque limit.
- **Allowable load inertia** (kg·m²), the dynamic limit.

Points to verify in each data sheet:

- **Axis geometry:** the J5 axis is typically **behind** the flange plane, so the moment arm to the CoG is longer than the flange-to-CoG distance. Some tables already include this, some do not.
- **Inertia reference:** inertia may be defined about the wrist axis, about the flange, or about the load CoG. These give different numbers for the same tool.
- **Axis naming:** J4, J5, and J6 correspond to different physical rotations depending on the robot's kinematics.

### Reach, Mounting Orientation, and Derating

Factors that change the usable payload:

- **Reach/extension:** some robots publish lower payloads at full extension; others rate the full payload across the envelope. [Behavior varies by manufacturer.]
- **Mounting orientation:** floor, ceiling, wall, and tilted mounts change gravity loading on the base and lower axes, and some models carry orientation-specific ratings.
- **Speed and acceleration:** loads near the limit may require reduced acceleration. Some controllers derate automatically based on entered load data.
- **Duty cycle and thermal limits:** continuous high-torque motion near the limit can overheat motors and reduce gearbox life.
- **Environment:** cleanroom, washdown, or protective covers may add mass or change ratings. Extreme temperatures may require different limits.
- **Process forces:** screwdriving, deburring, press-fit, and drilling generate reaction forces and moments that are **in addition to** the payload. Manufacturers commonly publish separate flange force/torque limits for these.

A common engineering practice (not a standard requirement) is to keep the final design within roughly 70 to 80 percent of the rated limits on mass, moment, and inertia, to leave margin for cable drag, design growth, and estimation error.

### Standards and Context

- **ISO 8373** defines robotics vocabulary, including terms for rated load.
- **ISO 9283** describes methods for testing robot performance characteristics. Performance specs are typically measured at the rated load.
- **ISO 9409-1** specifies the mechanical interface (flange) dimensions that tooling mounts to.
- **ISO 10218-1 and ISO 10218-2** cover robot and robot-system safety. Revised editions were published in 2025, so verify which edition applies to your project.
- **ISO/TS 15066** addresses collaborative operation. Its contact-force limits assume the controller's tool and payload data are correct, and the moving mass of the tool and workpiece affects the risk assessment.

### Worked Example: Validating a Gripper Payload

#### Scenario

A 5 kg-class robot (illustrative values, not any specific product) must carry a parallel gripper with a force/torque sensor and quick changer, holding a 1.2 kg workpiece.

**Assumed robot limits (illustrative)**

| Limit | Value |
| --- | --- |
| Rated payload | 5.0 kg |
| Allowable moment, J5 | 8.9 N·m |
| Allowable moment, J6 | 3.0 N·m |
| Allowable inertia, J5 | 0.15 kg·m² |
| Allowable inertia, J6 | 0.05 kg·m² |
| J5 axis behind flange plane | 80 mm (assumed) |

**Tool mass breakdown** (positions in the flange frame, $z$ along the tool axis)

| Item | Mass (kg) | $x$ (mm) | $z$ (mm) |
| --- | --- | --- | --- |
| F/T sensor | 0.30 | 0 | 20 |
| Quick changer | 0.45 | 0 | 45 |
| Gripper body | 1.80 | 15 | 110 |
| Fingers (pair) | 0.20 | 0 | 170 |
| Workpiece | 1.20 | 20 | 190 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="430" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Flange Frame and Composite CoG Geometry (svg_diagram)</text>
<rect x="200" y="70" width="40" height="80" fill="#cfcfcf" stroke="#444444" stroke-width="1.5" />
<circle cx="220" cy="70" r="12" fill="#ffffff" stroke="#111111" stroke-width="2" />
<circle cx="220" cy="70" r="3" fill="#111111" />
<text x="245" y="62" font-size="11" fill="#111111">Wrist axis J5 (perpendicular to page)</text>
<line x1="165" y1="150" x2="275" y2="150" stroke="#111111" stroke-width="3" />
<text x="285" y="154" font-size="11" fill="#111111">Flange plane (z = 0)</text>
<rect x="190" y="150" width="60" height="75" fill="#e8d9b5" stroke="#444444" stroke-width="1.5" />
<text x="220" y="184" text-anchor="middle" font-size="10" fill="#111111">F/T + changer</text>
<rect x="195" y="225" width="80" height="70" fill="#b9d3ee" stroke="#444444" stroke-width="1.5" />
<text x="235" y="256" text-anchor="middle" font-size="10" fill="#111111">Gripper body</text>
<rect x="205" y="295" width="10" height="40" fill="#9db7d1" stroke="#444444" stroke-width="1.2" />
<rect x="255" y="295" width="10" height="40" fill="#9db7d1" stroke="#444444" stroke-width="1.2" />
<rect x="218" y="325" width="38" height="30" fill="#e6b0a0" stroke="#444444" stroke-width="1.5" />
<text x="237" y="344" text-anchor="middle" font-size="10" fill="#111111">Part</text>
<line x1="220" y1="150" x2="220" y2="375" stroke="#777777" stroke-width="1" stroke-dasharray="5,4" />
<text x="225" y="388" font-size="10" fill="#555555">Tool axis (z)</text>
<circle cx="233" cy="273" r="8" fill="#ffffff" stroke="#c02020" stroke-width="2" />
<path d="M233 265 A8 8 0 0 1 241 273 L233 273 Z" fill="#c02020" />
<path d="M233 273 L225 273 A8 8 0 0 0 233 281 Z" fill="#c02020" />
<text x="290" y="318" font-size="11" fill="#c02020">Composite CoG</text>
<text x="290" y="332" font-size="11" fill="#c02020">x ≈ 13 mm, z ≈ 123 mm</text>
<line x1="248" y1="278" x2="288" y2="314" stroke="#c02020" stroke-width="1" />
<line x1="140" y1="70" x2="140" y2="150" stroke="#2a4f9a" stroke-width="1.5" />
<line x1="134" y1="70" x2="146" y2="70" stroke="#2a4f9a" stroke-width="1.5" />
<line x1="134" y1="150" x2="146" y2="150" stroke="#2a4f9a" stroke-width="1.5" />
<text x="130" y="105" text-anchor="end" font-size="11" fill="#2a4f9a">d5 = 80 mm</text>
<text x="130" y="119" text-anchor="end" font-size="10" fill="#2a4f9a">(assumed)</text>
<line x1="140" y1="150" x2="140" y2="273" stroke="#2a7a2a" stroke-width="1.5" />
<line x1="134" y1="273" x2="146" y2="273" stroke="#2a7a2a" stroke-width="1.5" />
<text x="130" y="215" text-anchor="end" font-size="11" fill="#2a7a2a">z_cg ≈ 123 mm</text>
<text x="320" y="410" text-anchor="middle" font-size="10" fill="#555555">Dimensions are drawn approximately 1 px per mm. Illustrative geometry only.</text>
</svg>

#### Calculations

Total mass and composite CoG:

$$m = 0.30 + 0.45 + 1.80 + 0.20 + 1.20 = 3.95\ \text{kg}$$



$$x_{cg} = \frac{1.80(15) + 1.20(20)}{3.95} \approx 12.9\ \text{mm}, \qquad z_{cg} = \frac{486.25}{3.95} \approx 123.1\ \text{mm}$$

Worst-case static moment about J5 (tool axis horizontal, arm measured from the J5 axis):

$$d_{5,cg} = \sqrt{x_{cg}^2 + (z_{cg} + 80)^2} \approx 203.5\ \text{mm}, \qquad M_5 = m\,g\,d_{5,cg} \approx 3.95(9.81)(0.2035) \approx 7.89\ \text{N·m}$$

Moment about J6 (from the lateral CoG offset):

$$M_6 = m\,g\,x_{cg} \approx 3.95(9.81)(0.01291) \approx 0.50\ \text{N·m}$$

Inertia about J5 (point-mass model):

$$J_5 = \sum m_i\left[x_i^2 + (z_i + 0.08)^2\right] \approx 0.1759\ \text{kg·m}^2$$

Inertia about J6:

$$J_6 = \sum m_i x_i^2 \approx 0.000885\ \text{kg·m}^2$$

#### Python Verification Script

The script computes the composite properties and compares them against the limits. It uses a point-mass model, so each component's own inertia is neglected. Add measured or CAD inertias for a real design.

```python
import numpy as np

G = 9.81
D5 = 0.080  # assumed distance from wrist axis J5 to flange plane (m)

LIM = {"m": 5.0, "M5": 8.9, "M6": 3.0, "I5": 0.15, "I6": 0.05}

# name, mass (kg), CoG position in flange frame (m)
parts = [
    ("F/T sensor",    0.30, np.array([0.000, 0.0, 0.020])),
    ("Quick changer", 0.45, np.array([0.000, 0.0, 0.045])),
    ("Gripper body",  1.80, np.array([0.015, 0.0, 0.110])),
    ("Fingers",       0.20, np.array([0.000, 0.0, 0.170])),
    ("Workpiece",     1.20, np.array([0.020, 0.0, 0.190])),
]

def composite(parts):
    m = sum(p[1] for p in parts)
    c = sum(p[1] * p[2] for p in parts) / m
    return m, c

def inertia_about(point, parts):
    """Inertia tensor about a point (point-mass model)."""
    I = np.zeros((3, 3))
    for _, mi, ri in parts:
        r = ri - point
        I += mi * (np.dot(r, r) * np.eye(3) - np.outer(r, r))
    return I

m, c = composite(parts)
I_flange = inertia_about(np.zeros(3), parts)
I_cog = inertia_about(c, parts)

j5 = np.array([0.0, 0.0, -D5])           # J5 axis passes through this point, along y
arm5 = np.hypot(c[0], c[2] + D5)
M5 = m * G * arm5
M6 = m * G * abs(c[0])
I5 = inertia_about(j5, parts)[1, 1]
I6 = I_flange[2, 2]

def util(value, limit):
    pct = 100 * value / limit
    return f"{pct:.1f} % of {limit}" + ("  <-- EXCEEDED" if pct > 100 else "")

print(f"Total mass        : {m:.3f} kg ({util(m, LIM['m'])} kg)")
print(f"Composite CoG     : x={c[0]*1e3:.2f} mm, y={c[1]*1e3:.2f} mm, z={c[2]*1e3:.2f} mm")
print(f"Inertia at CoG    : Ixx={I_cog[0,0]:.5f} Iyy={I_cog[1,1]:.5f} "
      f"Izz={I_cog[2,2]:.6f} Ixz={I_cog[0,2]:.5f} (kg*m^2)")
print(f"Moment about J5   : {M5:.2f} N*m ({util(M5, LIM['M5'])} N*m)")
print(f"Moment about J6   : {M6:.2f} N*m ({util(M6, LIM['M6'])} N*m)")
print(f"Inertia about J5  : {I5:.4f} kg*m^2 ({util(I5, LIM['I5'])} kg*m^2)")
print(f"Inertia about J6  : {I6:.6f} kg*m^2 ({util(I6, LIM['I6'])} kg*m^2)")
```

**Output**

Values are rounded. Exact formatting depends on the Python and NumPy version.



```
Total mass        : 3.950 kg (79.0 % of 5.0 kg)
Composite CoG     : x=12.91 mm, y=0.00 mm, z=123.10 mm
Inertia at CoG    : Ixx=0.01205 Iyy=0.01228 Izz=0.000227 Ixz=-0.00125 (kg*m^2)
Moment about J5   : 7.89 N*m (88.6 % of 8.9 N*m)
Moment about J6   : 0.50 N*m (16.7 % of 3.0 N*m)
Inertia about J5  : 0.1759 kg*m^2 (117.3 % of 0.15 kg*m^2)  <-- EXCEEDED
Inertia about J6  : 0.000885 kg*m^2 (1.8 % of 0.05 kg*m^2)
```

#### Interpretation

- **Mass check passes** (79 percent of rated payload), and the point lies inside the plateau of the mass-versus-distance diagram.
- **Moment check passes** but is tight (about 89 percent), partly because the J5 axis sits behind the flange.
- **Inertia check fails** (about 117 percent of the J5 allowance). The tool is "light enough" but too long and bulky.
- **Dynamic effect:** at a wrist angular acceleration of $\alpha = 10\ \text{rad/s}^2$, the inertial torque is about $0.1759 \times 10 \approx 1.76$ N·m. Added to the 7.89 N·m gravity torque, the demand is roughly 9.65 N·m. [Inference: actual joint capability depends on the manufacturer's dynamic model, so this illustrates why controllers derate acceleration rather than providing a pass/fail limit.]

**Mitigation options**

| Option | Effect |
| --- | --- |
| Lighter gripper body | Replacing the 1.80 kg body with a 1.20 kg design reduces $J_5$ to about 0.154 kg·m² (about 103 percent), which is close but still over. |
| Shorter fingers or a more compact tool | Reduces $z$ for all outboard masses, which has a squared effect on inertia. |
| Remove or relocate the F/T sensor or changer | Reduces mass near the flange (small inertia effect) but gains margin on mass. |
| Reduce acceleration limits | Accepts a lower cycle rate in exchange for staying within dynamic limits. [Vendor-specific behavior.] |
| Select the next robot size | Often the correct answer when margins on multiple limits are small. |

### Gripper Payload Versus Robot Payload

The gripper has its own load rating, which is separate from the robot's. It must be checked in parallel.

- **Maximum workpiece mass:** often specified for a given finger length and grip force.
- **Moment capacity:** static and dynamic moments on the jaw guides, specified as $M_x$, $M_y$, $M_z$ and a maximum finger length or offset.
- **Grip force:** must hold the part through acceleration. For a two-finger friction grip:

$$F_g \ge \frac{SF \cdot m\,(g + a)}{2\mu}$$

where $F_g$ is the normal force per finger, $SF$ is a safety factor, $a$ is peak acceleration, and $\mu$ is the friction coefficient.

Example: $m = 1.2$ kg, $a = 5$ m/s², $\mu = 0.3$, $SF = 2$:

$$F_g \ge \frac{2 \times 1.2 \times (9.81 + 5)}{2 \times 0.3} \approx 59.2\ \text{N per finger}$$

Check that the gripper delivers this grip force at the finger length used.

### Tool Changer Ratings

A quick changer is a link in the load path and has its own rated payload and moment capacity (often given as maximum moments about the interface axes and a maximum axial force). It must be rated for the combined static and dynamic loads of everything beyond it. Its mass counts against the robot's payload.

### Entering Payload Data in the Controller

Controllers use payload data for gravity compensation, trajectory planning, vibration control, collision detection, and (on cobots) force-limiting safety functions. Wrong data may cause drift when hand-guiding, nuisance protective stops, collision-detection false positives or misses, poor path accuracy, and overload alarms.

Typical parameters: **mass**, **CoG offsets** $(x, y, z)$, and **inertia** (some controllers).

**Examples (syntax varies by software version, so verify against the manufacturer's manual):**

Universal Robots URScript, mass in kg and CoG in meters relative to the tool flange:

```python
set_payload(3.95, [0.0129, 0.0, 0.1231])
```

ABB RAPID `loaddata`, with mass (kg), CoG (mm), orientation of the inertia axes, and inertias about the CoG (kg·m²). Only the diagonal terms from the worked example are used here. For exact data, orient the axes to the principal axes using the `aom` quaternion:



```
PERS loaddata ld_grip_loaded := [3.95,[12.9,0,123.1],[1,0,0,0],0.01205,0.01228,0.000227];
PERS loaddata ld_grip_empty  := [2.75,[10.1,0,98.5],[1,0,0,0],0.0050,0.0052,0.0002];
```

FANUC and similar controllers use numbered **payload schedules** on the teach pendant, each holding mass, CoG, and inertia values that the program selects before moves. KUKA and Yaskawa use load-data structures in the tool/load configuration. The exact fields and names differ by software version.

**Practical rules**

- Create **separate payload sets** for the tool empty and tool loaded, and switch them in the program when the part is grasped or released.
- Update payload data whenever the tooling changes.
- If a controller offers **payload identification** (a routine that measures payload by moving the loaded wrist), use it to cross-check calculated values. Verify that the result is consistent with CAD data.
- Do not enter a rounded-up mass "to be safe" without checking the effect. Overstated payload can degrade collision sensitivity and path accuracy as much as understated payload.

### Dynamic and Process Load Considerations

- **Emergency stop and brake loads:** stopping from full speed imposes high decelerations, so check that the tool and gripper keep hold of the part and that the flange load stays acceptable.
- **Collisions:** crash loads can far exceed rated loads. Use breakaway or collision-protection devices on tooling where the process allows. [Practice varies by application.]
- **Cable and hose drag:** dress packs add forces and moments that the payload figure does not include. Route and support them to minimize pull on the flange.
- **Part sloshing or shifting:** liquid-filled or bagged parts change CoG during motion.
- **Fatigue:** tools near the rating cycle many times per day, so check structural fatigue on adapter plates and brackets as well as the robot.
- **Cobot hand-guiding:** a heavy or off-center tool changes the feel of the robot when guided and can influence reaction at contact.

### Design Workflow

```mermaid
flowchart TD
    A["Collect component masses, CoG positions, inertias"] --> B["Compute composite mass, CoG and inertia"]
    B --> C{"Mass within rated payload with margin?"}
    C -- No --> M["Mitigate: lighten, shorten, relocate, change robot"]
    C -- Yes --> D{"Point inside load diagram envelope?"}
    D -- No --> M
    D -- Yes --> E{"Wrist moments within limits for J4, J5, J6?"}
    E -- No --> M
    E -- Yes --> F{"Wrist inertias within limits?"}
    F -- No --> M
    F -- Yes --> G{"Reach, orientation and process forces acceptable?"}
    G -- No --> M
    G -- Yes --> H["Check gripper and tool changer ratings"]
    H --> I["Enter payload sets in controller: empty and loaded"]
    I --> J["Verify with identification or test motions"]
    M --> B
```

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Counting only the workpiece, not the end effector | Systematic overload of the robot. |
| Ignoring the J5 offset behind the flange | Underestimated wrist moment. |
| Checking mass but not inertia | Overload alarms or required speed reduction despite "passing" the mass check. |
| Leaving default or zero payload in the controller | Poor gravity compensation and unreliable collision detection. |
| Not switching payload data between empty and loaded states | Errors during part transfer, especially with heavy parts. |
| Mixing inertia reference conventions (CoG, flange, wrist axis) | Wrong comparison against the data sheet. |
| Forgetting cable, hose, and dress-pack effects | Unexpected extra loads and wear. |
| Applying a cobot payload figure to a high-speed process without derating | Safety function behavior and performance may not match expectations. |

### Best-Practice Checklist

- Build a **mass and CoG budget** early in tool design and update it with each design revision.
- Use CAD mass properties, then confirm by **weighing** the physical tool and, if possible, measuring the CoG.
- Check mass, CoG envelope, wrist moments, inertias, and process forces, not mass alone.
- Allow a design margin (for example 20 to 30 percent) on each limit. [Common practice, not a standard requirement.]
- Verify gripper and tool changer ratings independently.
- Record the validated payload data (mass, CoG, inertia, configuration) in the tool documentation.
- Re-validate when the tool, the part, or the cycle time changes.

**Conclusion**

Payload ratings and load diagrams define the load envelope within which a robot meets its specifications. A reliable tooling design computes the composite mass, CoG, and inertia of everything beyond the flange, checks them against the mass rating, the load diagram, and the wrist moment and inertia limits, and enters accurate payload data in the controller. In practice, inertia and wrist moment often limit a design before the headline mass does.

**Related Topics**

- Tool Center Point (TCP) definition and calibration
- Tool changer selection and moment capacity
- Gripper sizing, grip force, and finger design
- Lightweight end-effector design (materials, topology optimization, vacuum tooling)
- Payload identification and controller calibration routines
- Force/torque sensor selection and load compensation
- Cable management and dress-pack design for end effectors
- Collaborative robot safety and ISO/TS 15066 risk assessment with tooling
- Gantry and Cartesian carriage moment-load analysis
- Mobile manipulator stability and tip-over analysis