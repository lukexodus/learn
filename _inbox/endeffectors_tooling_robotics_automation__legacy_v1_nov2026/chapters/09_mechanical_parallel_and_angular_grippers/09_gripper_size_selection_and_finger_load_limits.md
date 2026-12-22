## Gripper Size Selection and Finger Load Limits

### Purpose and Scope

Selecting a gripper size means finding the smallest, lightest gripper that can (1) generate enough grip force at the actual finger length, (2) open wide enough for the workpiece range, and (3) carry the combined force and moment loads that fingers, workpiece and acceleration impose on the jaw guides. Mechanical parallel grippers (jaws on linear guides) and angular grippers (jaws on pivots) share this logic, but they differ in how finger length affects force and load capacity.

Undersizing causes dropped parts, guide play, jaw binding and early wear. Oversizing adds mass to the robot flange, increases cycle time and air consumption, and raises cost.

**Key Points**

- Grip force is calculated from workpiece mass, acceleration, friction and a safety factor, not read from a catalog "recommended weight."
- Datasheet jaw-guide limits (Fz, Mx, My, Mz) are static maximums, normally checked with a combined-load criterion.
- Finger length is the dominant variable. It multiplies grip force into guide moment, reduces available force on angular grippers, and reduces stiffness.
- Always check the datasheet definition of "gripping force." Some vendors quote the sum of all jaws, others quote force per jaw.
- Validate calculations by measurement. Friction coefficients and real accelerations are the largest sources of error.

### Terminology and Datasheet Quantities

| Quantity | Symbol | Meaning | Datasheet caution |
| --- | --- | --- | --- |
| Gripping force | $F_G$ | Force exerted on the workpiece at a stated distance from the jaw reference and at a stated pressure or current | Confirm total (all jaws) versus per jaw; closing versus opening |
| Stroke | $s$ | Jaw travel, per jaw or total | Total stroke is usually $2s$ for symmetric two-jaw grippers |
| Maximum finger length | $L_{max}$ | Longest permitted finger from the guide reference | Often depends on operating pressure |
| Maximum finger mass | $m_{f,max}$ | Limit on mass per finger | Dynamic limits can be lower than static limits |
| Axial force limit | $F_{z,max}$ | Tension or compression along the finger axis | Axis naming varies by vendor |
| Moment limits | $M_{x,max}, M_{y,max}, M_{z,max}$ | Static moments the jaw guide can carry | Often per jaw or per gripper, depending on vendor |
| Recommended workpiece weight | $m_{rec}$ | Screening value computed with vendor assumptions (low friction, fixed safety factor) | Use for pre-selection only |
| Repeat accuracy |  | Position repeatability of jaw at no load | Degrades under overload or guide wear |
| Opening/closing time |  | Time for full stroke | Increases with finger mass and long stroke |
| Gripper mass | $m_g$ | Mass without fingers | Counts toward robot payload |

Datasheet definitions, axis conventions and the meaning of the limits vary by manufacturer and series. The datasheet drawing and footnotes govern.

### Load Geometry and Coordinate Convention

The following convention is used throughout. It is common but not universal.

- $x$: jaw travel direction (grip force acts along $x$)
- $y$: across the jaw width (out of the drawing plane)
- $z$: finger axis, pointing away from the gripper body
- $L$: distance along $z$ from the guide reference plane to the finger contact center

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" role="img" aria-label="Parallel Gripper Finger Load Geometry (svg_diagram)" font-family="sans-serif" font-size="12">
<title>Parallel Gripper Finger Load Geometry (svg_diagram)</title>
<text x="20" y="24" font-size="14" font-weight="bold" fill="currentColor">Parallel Gripper Finger Load Geometry (svg_diagram)</text>
<rect x="200" y="46" width="240" height="64" fill="#888" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="84" text-anchor="middle" fill="currentColor">Gripper body</text>
<rect x="215" y="110" width="65" height="20" fill="#888" fill-opacity="0.4" stroke="currentColor" />
<rect x="360" y="110" width="65" height="20" fill="#888" fill-opacity="0.4" stroke="currentColor" />
<rect x="260" y="130" width="20" height="170" fill="#888" fill-opacity="0.4" stroke="currentColor" />
<rect x="360" y="130" width="20" height="170" fill="#888" fill-opacity="0.4" stroke="currentColor" />
<rect x="280" y="220" width="80" height="70" fill="#e8a33d" fill-opacity="0.45" stroke="currentColor" />
<text x="320" y="238" text-anchor="middle" fill="currentColor">Workpiece</text>
<circle cx="320" cy="258" r="3" fill="currentColor" />
<line x1="110" y1="120" x2="520" y2="120" stroke="currentColor" stroke-dasharray="6 4" />
<text x="108" y="114" font-size="11" fill="currentColor">Guide ref. plane</text>
<line x1="150" y1="120" x2="150" y2="255" stroke="currentColor" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="140" y1="255" x2="190" y2="255" stroke="currentColor" stroke-dasharray="4 3" />
<text x="144" y="192" text-anchor="end" font-weight="bold" fill="currentColor">L</text>
<line x1="222" y1="255" x2="258" y2="255" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="218" y="248" text-anchor="end" fill="currentColor">F_G/2</text>
<line x1="418" y1="255" x2="382" y2="255" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="424" y="248" fill="currentColor">F_G/2</text>
<line x1="320" y1="258" x2="320" y2="340" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="328" y="336" fill="currentColor">m(g+a)</text>
<circle cx="540" cy="160" r="6" fill="none" stroke="currentColor" />
<circle cx="540" cy="160" r="1.8" fill="currentColor" />
<line x1="546" y1="160" x2="590" y2="160" stroke="currentColor" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="540" y1="166" x2="540" y2="210" stroke="currentColor" stroke-width="1.5" marker-end="url(#ah)" />
<text x="596" y="164" fill="currentColor">x</text>
<text x="534" y="226" fill="currentColor">z</text>
<text x="468" y="146" fill="currentColor">y (out of page)</text>
<text x="430" y="300" font-size="11" fill="currentColor">Per-jaw loads at contact:</text>
<text x="430" y="316" font-size="11" fill="currentColor">Fx = F_G/2 (grip)</text>
<text x="430" y="332" font-size="11" fill="currentColor">Fy = m·a/2 (lateral inertia)</text>
<text x="430" y="348" font-size="11" fill="currentColor">Fz = m(g+a)/2 (axial, worst case)</text>
<text x="20" y="384" font-size="11" fill="currentColor">L = guide reference plane to finger contact center (lever arm for all moments)</text>
<text x="20" y="402" font-size="11" fill="currentColor">My = (F_G/2)·L is usually the dominant moment on a parallel gripper</text>
</svg>

Each jaw guide behaves like a cantilevered linear bearing. A force $F$ acting at lever arm $L$ produces a moment $M = F \cdot L$. This is why finger length matters more than almost any other parameter.

### Selection Workflow

```mermaid
flowchart TD
    A["Define workpiece data: mass, geometry, tolerance, surface"] --> B["Choose grip strategy: force-fit or form-fit"]
    B --> C["Compute required total grip force"]
    C --> D["Pre-select size by grip force, stroke and mass"]
    D --> E["Derate grip force at actual finger length and pressure"]
    E --> F{"F_avail ≥ F_req ?"}
    F -- "No" --> D
    F -- "Yes" --> G["Resolve finger loads: Fz, Mx, My, Mz"]
    G --> H{"Combined utilization ≤ target ?"}
    H -- "No" --> I["Shorten fingers, reduce force, move load closer, or select larger size"]
    I --> D
    H -- "Yes" --> J["Check finger stiffness, finger mass and robot payload"]
    J --> K{"All checks pass ?"}
    K -- "No" --> I
    K -- "Yes" --> L["Validate with force sensor and acceleration tests"]
```

#### Step 1: Characterize the Workpiece and Process

Collect the following inputs before looking at any catalog:

- Mass $m$, center of gravity position, and its tolerance
- Gripping surfaces: geometry, material, surface finish, coating, oil or coolant presence
- Width range $W_{min}$ to $W_{max}$ at the gripping surfaces, including process tolerances
- Maximum robot acceleration and deceleration (including emergency stop) in each direction
- Gripper orientation relative to gravity and the motion direction
- Damage limits: maximum allowable contact pressure or force on the part
- Cycle time, environment (temperature, dust, washdown) and available air or electrical supply

#### Step 2: Choose the Gripping Strategy

| Strategy | Load transfer | Typical use | Consequence for sizing |
| --- | --- | --- | --- |
| Force-fit (friction) | Weight and inertia carried by friction | Flat or cylindrical parts, flexible finger placement | Grip force is sized by $m(g+a)/\mu$ and is usually the governing criterion |
| Form-fit | Weight and inertia carried by finger geometry (shoulders, pockets, undercuts) | Heavy parts, smooth or oily parts | Grip force only secures the part; the finger geometry and structure carry the load |
| Combined | Geometry carries the bulk, friction carries the remainder | Dynamic handling | Lowest grip force, but needs part-specific fingers |

Form-fit gripping can reduce the required grip force substantially, which allows a smaller gripper and lower guide moments. It requires part-specific finger geometry and defined part position.

#### Step 3: Compute the Required Grip Force

For force-fit gripping with equal friction at all contact surfaces, the friction capacity is $\mu_{eff}$ times the sum of the normal forces. Therefore, the required total grip force (sum of all finger forces) is independent of whether two or three fingers are used:

$$F_{G,req} = \frac{S \cdot m \cdot (g + a_{max})}{\mu_{eff}}$$

- $S$: safety factor
- $m$: workpiece mass (kg)
- $g = 9.81\ \mathrm{m/s^2}$
- $a_{max}$: maximum acceleration or deceleration of the robot at the flange (m/s²)
- $\mu_{eff}$: effective friction coefficient

Using $(g + a_{max})$ is a conservative scalar simplification that assumes gravity and acceleration act together along the contact faces. A refined analysis uses the vector $m(\vec g - \vec a)$ and takes only the component tangential to the contact surfaces, because the normal component presses the part against or away from a finger rather than sliding it.

**Effective friction for V-shaped fingers (cylindrical parts)**

For prism fingers with half-angle $\beta$ (half the included V angle), each finger contacts the part on two faces:

$$\mu_{eff} = \frac{\mu}{\sin\beta}$$

For a 90° V ($\beta = 45°$), $\mu_{eff} \approx 1.41\,\mu$. A V-prism also self-centers the part and resists lateral shift.

**Indicative friction coefficients**

| Finger and part pairing | Indicative $\mu$ (dry) |
| --- | --- |
| Smooth steel on machined steel | 0.10 to 0.20 |
| Aluminum on steel | 0.15 to 0.25 |
| Plastic (POM, PA) on steel | 0.15 to 0.30 |
| Serrated or knurled steel on steel | 0.25 to 0.50 (surface deformation required) |
| Polyurethane or elastomer pad (Shore 60A to 80A) on steel | 0.40 to 0.80 |
| Silicone or soft rubber on smooth surface | 0.80 or higher |

Oil, coolant, dust and wear can reduce friction by a factor of two to five. These are indicative ranges only. Measure with real parts and real fingers, and use the lower end if contamination is possible.

**Typical safety factors**

| Situation | Typical $S$ |
| --- | --- |
| Known friction, smooth motion, horizontal gripping axis, low acceleration | 1.5 to 2 |
| Standard industrial handling | 2 |
| Vertical lift where failure drops the part onto equipment or people | 3 or higher |
| Oily surfaces, unknown $\mu$, shock or emergency-stop loads | 3 to 4 or higher |

Values reflect common practice. Vendor guidance and internal standards may require different values.

**Orientation matters**

| Gripping axis versus weight | Weight path | Governing check |
| --- | --- | --- |
| Gripping axis horizontal, weight vertical | Friction on contact faces | $F_{G,req}$ from friction |
| Gripping axis vertical (part rests on fingers or support) | Fingers support weight directly | Finger bending and $F_z$; grip force only secures lateral motion |
| Gripping axis along motion direction | Inertia loads fingers in the normal direction | Grip force plus finger and guide loads |

#### Step 4: Check the Stroke and Envelope

For a symmetric two-jaw gripper whose fingers have closed gap $G_0$ (finger gap with jaws fully closed) and clearance $c$ per side at approach:

$$s \ge \frac{W_{max} - G_0}{2} + c$$

and the fingers must be able to close on the smallest part: $G_0 \le W_{min}$.

Additional rules:

- Keep the gripping position away from the stroke end stops, because end stops prevent part-presence detection and may alter force behavior. A reserve of at least 1 mm to 2 mm per jaw at each end is common practice.
- Larger stroke typically means a larger body, longer cycle time and greater air consumption.
- Include part tolerance, positioning error of the robot, and any misalignment in the clearance $c$.

#### Step 5: Determine Available Grip Force at the Actual Finger Length and Pressure

Rated grip force is specified at a defined condition. Convert it to the actual operating condition.

**Pneumatic parallel gripper**

$$F_G \approx \eta \cdot i \cdot p \cdot A_p$$

where $p$ is gauge pressure, $A_p$ the effective piston area, $i$ the mechanism transmission ratio (wedge, lever or rack and pinion) and $\eta$ the efficiency. Grip force is approximately proportional to pressure above the minimum operating pressure, but spring elements, friction and mechanism geometry make the curve non-ideal. Use the vendor force-versus-pressure chart.

**Electric lead-screw gripper**

$$F = \frac{2\pi\,\eta\,T}{P}$$

with motor torque $T$, screw lead $P$ and efficiency $\eta$. Continuous grip force is limited by motor heating, so hold force at standstill can differ from peak force. Check duty cycle.

**Angular gripper**

Jaws pivot, so the contact force depends on the perpendicular distance $d_\perp$ between the pivot axis and the line of action of the contact force:

$$F = \frac{T}{d_\perp}$$

For fingers that grip approximately perpendicular to the lever, a rated force $F_{ref}$ at reference length $L_{ref}$ scales as:

$$F(L) \approx F_{ref}\,\frac{L_{ref}}{L}$$

Angular grippers therefore lose grip force quickly as fingers get longer, and the contact geometry changes along the arc of jaw travel.

**Force transmission mechanisms (qualitative)**

| Mechanism | Force versus stroke | Finger-length tolerance |
| --- | --- | --- |
| Wedge-hook / T-slot | Nearly constant over stroke | Generally high moment capacity |
| Rack and pinion | Constant, proportional to piston area | Moderate |
| Lever or toggle | Varies; can increase toward end of stroke | Depends on layout; may self-lock |
| Angular pivot | Torque constant, force inversely proportional to lever arm | Low; force drops with length |

These are general design characteristics. Individual products differ.

Design practice is to ensure $F_G$ at the operating condition is greater than $F_{G,req}$ with additional margin for pressure fluctuation, wear and tolerance. Many designers use a target of operating at no more than about 70 percent to 80 percent of available force. This is a practice, not a standard [Inference].

### Finger Load Limits

#### Load Types on the Jaw Guide

| Load | Source | Effect |
| --- | --- | --- |
| Grip force $F_x$ at lever arm $L$ | Gripper's own force | Moment $M_y = F_x L$, usually the dominant load |
| Workpiece weight and vertical inertia | Mass of part | Force $F_z$ (axial) and moments if the part's center is offset from the jaw centerline |
| Lateral inertia | Robot acceleration across the jaw width | Force $F_y$, moment $M_x = F_y L$ and torque $M_z$ |
| Finger mass inertia | Mass of fingers at their center of mass $z_f$ | Additional moments proportional to $m_f\,a\,z_f$ |
| External process forces | Pressing, insertion, screwing | Any of the above, plus impact |
| Collisions and shock | Crashes, hard stops | Peak loads far above static limits |

#### Computing Finger Loads

For each jaw, resolve all forces acting at contact point $(x, y, z)$ relative to the guide reference. The moments follow from the cross product $\vec M = \vec r \times \vec F$:

$$\begin{aligned}
M_x &= y\,F_z - z\,F_y \\
M_y &= z\,F_x - x\,F_z \\
M_z &= x\,F_y - y\,F_x
\end{aligned}$$

Sign conventions are often not known in advance for a real application, so a conservative approach uses the sum of absolute values of each contribution.

#### Combined Loading Criterion

Datasheet limits cannot all be used at once. A commonly used interaction check for linear guides sums the utilization of each load component:

$$U = \frac{|F_z|}{F_{z,max}} + \frac{|M_x|}{M_{x,max}} + \frac{|M_y|}{M_{y,max}} + \frac{|M_z|}{M_{z,max}} \le U_{target}$$

with $U_{target} = 1$ as the hard limit. Many designers choose a lower target, such as 0.7 to 0.8, to cover dynamic effects and wear [Inference]. Some vendors publish their own interaction formula or require additional checks, such as a finger length versus pressure chart. Follow the vendor's method when it is provided.

For a given load case, utilization is linear in finger length: $U(L) = c_0 + c_1 L$. The maximum finger length for a chosen target is therefore:

$$L_{max} = \frac{U_{target} - c_0}{c_1}$$

#### Dynamic Loads and Shock

Catalog limits are static ratings. Dynamic conditions reduce usable capacity.

- Use maximum robot acceleration and deceleration, including the emergency stop and controlled-stop deceleration, when computing inertial loads.
- Add a dynamic or shock factor if the gripper contacts hard stops, presses parts into fixtures, or handles parts with a variable mass such as liquid-filled containers.
- Tool-changer and collision-protection devices protect the gripper only if they trigger below the guide's limits.

#### Finger Length and Finger Mass Limits

- Maximum finger length is often tied to pressure: higher pressure allows less finger length. Read the finger-length versus pressure chart in the datasheet.
- Finger mass increases the moving mass of the jaws, slows cycle time and adds inertial moments. Light fingers allow faster operation and reduce guide wear.
- Keep the finger center of gravity as close to the guide as possible.
- Symmetric fingers reduce parasitic moments about $z$ and keep the jaws balanced.

#### Finger Structural Check

The fingers are cantilever beams. For a rectangular section of width $w$ (along $y$) and thickness $t$ (along $x$) loaded by grip force $F$ at overhang $\ell$:

$$I = \frac{w\,t^3}{12}, \qquad \sigma = \frac{F\,\ell\,(t/2)}{I}, \qquad \delta = \frac{F\,\ell^3}{3\,E\,I}$$

Check three things:

1. Stress $\sigma$ against the material allowable with a safety factor, including fatigue for cyclic loading and stress concentrations at corners and fastener holes.
2. Tip deflection $\delta$ against the positioning tolerance and grip-force loss budget.
3. Finger stiffness $k = 3EI/\ell^3$ against dynamic needs, because low stiffness leads to vibration after closing.

| Material | Young's modulus $E$ (approx.) | Density (approx.) | Notes |
| --- | --- | --- | --- |
| Steel | 210 GPa | 7850 kg/m³ | Stiffest per section; heavy |
| Aluminum | 70 GPa | 2700 kg/m³ | Light; three times more deflection for the same section |
| Titanium | 110 GPa | 4500 kg/m³ | Good strength-to-weight; costly |
| CFRP | Layup dependent | About 1600 kg/m³ | Very light, directional stiffness |
| 3D-printed polymer | Roughly 1 GPa to 3 GPa | 1000 to 1200 kg/m³ | Prototyping and light parts; limited stiffness and creep |

Steel and aluminum have nearly the same specific stiffness ($E/\rho$). For a given mass, they deflect about the same, but aluminum permits a deeper section for the same weight.

### Pneumatic and Electric Considerations

**Pneumatic**

- Regulate pressure to the lowest value that meets the force requirement, since this directly reduces guide moments and wear.
- Approximate free-air consumption per full cycle (excluding tubing dead volume):

$$V_{cycle} \approx (A_{close} + A_{open})\,s_p\,\frac{p_g + p_{atm}}{p_{atm}}$$

where $s_p$ is the piston stroke.

- Specify grip-force maintenance (spring-assisted closing, mechanical lock, or pilot-operated check valves) when pressure loss must not release the part.
- Pressure fluctuation changes grip force proportionally, so verify the minimum plant pressure, not the nominal value.

**Electric**

- Grip force, speed and stroke are programmable, which makes force reduction for delicate parts easy.
- Check continuous versus peak force and duty cycle to avoid thermal limits.
- Check whether a self-locking mechanism or a brake holds the part on power loss.
- Finger mass reduces permitted acceleration and speed because the actuator moves that mass.

**Collaborative operation**

When a gripper is used in a human-collaborative application, grip force, speed, pinch points and finger geometry must be assessed against the applicable collaborative safety requirements (for example ISO/TS 15066 content, now largely incorporated into the current revision of ISO 10218; verify the edition applicable to the project). Collaborative limits can cap grip force well below what the part requires.

### Robot Payload and Integration

- Payload on the robot is $m_{total} = m_g + m_{fingers} + m_{adapter} + m_{workpiece}$. Include the moment about the flange due to the center of mass offset.
- Check the mounting interface (for example ISO 9409-1 flange patterns) and any tool changer's rated load and moment.
- Gripper weight tends to rise steeply with size, roughly with the cube of a characteristic dimension across a product family [Inference]. One size larger can be a significant payload penalty for small robots.
- ISO 14539 provides vocabulary and presentation of characteristics for grasp-type grippers, which helps compare datasheets.

### Worked Calculation

**Example**

Problem: Select a parallel gripper for a steel part and verify finger loads.

Given:

- Workpiece mass $m = 2.4$ kg, gripped on two parallel flat faces
- Maximum robot acceleration $a = 5\ \mathrm{m/s^2}$ in any direction
- Fingers with fine-serrated surfaces: $\mu = 0.25$, safety factor $S = 2$
- Finger length (guide reference to contact center) $L = 80$ mm
- Contact center offset from jaw guide centerline in $x$: $x_c = 25$ mm
- Finger mass $m_f = 0.16$ kg each, finger center of gravity at $z_f = 50$ mm
- Hypothetical candidate gripper, not tied to any real product. Total grip force 340 N at 6 bar, per-jaw limits $F_{z,max} = 800$ N, $M_{x,max} = 14$ N·m, $M_{y,max} = 16$ N·m, $M_{z,max} = 14$ N·m

Required total grip force:

$$F_{G,req} = \frac{2 \times 2.4 \times (9.81 + 5)}{0.25} \approx 284.4\ \mathrm{N}$$

The candidate offers 340 N, so the force requirement is met with about 20 percent margin. Operating at the rated maximum would load the guide unnecessarily. Set the operating force to about 300 N, which is roughly 5.3 bar if force is approximately proportional to pressure. The resulting effective safety factor is $0.25 \times 300 / (2.4 \times 14.81) \approx 2.11$.

Per-jaw loads at $F_G = 300$ N:

- $F_x = 150$ N, $F_z = m(g+a)/2 = 17.77$ N, $F_y = m\,a/2 = 6.0$ N
- $M_x = L F_y + m_f a z_f = 0.080 \times 6.0 + 0.16 \times 5 \times 0.05 = 0.52$ N·m
- $M_y = L F_x + x_c F_z = 0.080 \times 150 + 0.025 \times 17.77 = 12.44$ N·m (conservative sum)
- $M_z = x_c F_y = 0.15$ N·m

Utilization: $0.022 + 0.037 + 0.778 + 0.011 = 0.848$. The check passes with a 15 percent margin to the hard limit but is slightly above a 0.8 design target.

Finger structure check (steel, overhang $\ell = 60$ mm, section $w = 25$ mm, $t = 12$ mm):

- $I = 25 \times 12^3 / 12 = 3600\ \mathrm{mm^4}$
- $\sigma = 150 \times 60 \times 6 / 3600 = 15$ MPa
- $\delta = 150 \times 60^3 / (3 \times 210000 \times 3600) \approx 0.014$ mm
- In aluminum, $\delta \approx 0.043$ mm, three times larger

Python script reproducing the calculation:

```python
G = 9.81

def required_grip_force(m, a, mu_eff, S):
    return S * m * (G + a) / mu_eff

def finger_loads(F_total, m, a, L, x_c, m_f, z_f, n=2):
    Fx = F_total / n
    Fz = m * (G + a) / n
    Fy = m * a / n
    return {
        "Fz": Fz,
        "Mx": L * Fy + m_f * a * z_f,
        "My": L * Fx + x_c * Fz,
        "Mz": x_c * Fy,
    }

def utilization(loads, limits):
    return sum(abs(loads[k]) / limits[k] for k in limits)

def max_finger_length(F_op, m, a, x_c, m_f, z_f, limits, target=1.0):
    base = finger_loads(F_op, m, a, 0.0, x_c, m_f, z_f)
    c0 = utilization(base, limits)
    c1 = (m * a / 2) / limits["Mx"] + (F_op / 2) / limits["My"]
    return (target - c0) / c1

m, a, mu, S = 2.4, 5.0, 0.25, 2.0
x_c, m_f, z_f = 0.025, 0.16, 0.050
limits = {"Fz": 800.0, "Mx": 14.0, "My": 16.0, "Mz": 14.0}  # hypothetical, per jaw

F_req = required_grip_force(m, a, mu, S)
F_op = 300.0
print(f"Required total grip force: {F_req:.1f} N")
print(f"Operating grip force: {F_op:.1f} N (effective safety factor {mu * F_op / (m * (G + a)):.2f})")

for L in (0.080, 0.100):
    loads = finger_loads(F_op, m, a, L, x_c, m_f, z_f)
    u = utilization(loads, limits)
    print(f"L = {L*1000:.0f} mm: Fz={loads['Fz']:.2f} N, Mx={loads['Mx']:.2f}, "
          f"My={loads['My']:.2f}, Mz={loads['Mz']:.2f} N·m -> u = {u:.3f} "
          f"{'PASS' if u <= 1.0 else 'FAIL'}")

for target in (1.0, 0.8):
    Lmax = max_finger_length(F_op, m, a, x_c, m_f, z_f, limits, target)
    print(f"Max finger length at utilization {target:.1f}: {Lmax*1000:.1f} mm")
```

**Output**

```plaintext
Required total grip force: 284.4 N
Operating grip force: 300.0 N (effective safety factor 2.11)
L = 80 mm: Fz=17.77 N, Mx=0.52, My=12.44, Mz=0.15 N·m -> u = 0.848 PASS
L = 100 mm: Fz=17.77 N, Mx=0.64, My=15.44, Mz=0.15 N·m -> u = 1.044 FAIL
Max finger length at utilization 1.0: 95.5 mm
Max finger length at utilization 0.8: 75.1 mm
```

Interpretation: extending the fingers by only 20 mm turns a passing design into a failing one. Options are to shorten the fingers to about 75 mm to meet a 0.8 target, reduce force if the part allows, add a form-fit feature to lower the required grip force, or select the next larger size.

### Design Strategies to Stay Within Limits

- Minimize finger length. Place the contact as close to the guide reference as the part geometry allows.
- Bring the workpiece center of gravity close to the guide centerline to reduce $F_z$ moment arms.
- Use form-fit features (shoulders, V-prisms, pockets) so that friction does not need to carry the entire load.
- Increase friction with pads or serrations instead of increasing force. Friction is a linear multiplier on capacity, while force scales moment directly.
- Reduce finger mass with pockets, ribs and lighter materials, while checking stiffness.
- Regulate pressure or current to the minimum that satisfies the safety factor.
- Limit robot acceleration while carrying the part. A modest reduction in $a$ lowers the required grip force and the inertial moments.
- Split load paths: use a support or rest pad for heavy parts so the fingers only clamp.
- For long or heavy parts, consider two grippers or a larger gripper rather than longer fingers.

### Failure Modes and Diagnostics

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Part slips during acceleration | Insufficient $\mu$ or force, contamination | Measure friction with real parts; raise $S$ |
| Jaw play at fingertip | Guide overload or wear | Measure tip play with dial indicator; compare to new unit |
| Jaws bind or stick | Moment overload, misalignment, debris | Recompute utilization; check cleanliness and alignment |
| Grip force lower than expected | Pressure drop, long finger on angular gripper, leakage | Measure force with force sensor at fingertip |
| Position drift or loss of repeatability | Guide wear, finger deflection | Measure repeat accuracy; check finger stiffness |
| Cracked fingers | Fatigue at notches, undersized section | Stress and fatigue analysis; add fillets |
| Dropped part on power or air loss | No grip-force maintenance | Add spring, lock or check valve |

### Common Selection Mistakes

- Selecting by "recommended workpiece weight" alone. That value assumes specific friction and safety conditions that may not match the application.
- Comparing per-jaw grip force with total grip force from different vendors.
- Ignoring finger length when reading grip force. Rated values refer to a defined distance.
- Using the full rated pressure by default, which maximizes guide moment.
- Neglecting emergency-stop deceleration, which is often the largest acceleration in the cycle.
- Forgetting finger mass and gripper mass in payload and inertial moment calculations.
- Treating each moment limit independently instead of using a combined-load check.
- Placing the gripping position at the stroke end, which removes tolerance reserve.

### Validation and Commissioning

1. Measure grip force at the fingertip with a force sensor at the operating pressure or current, at the actual finger length.
2. Measure friction by a pull test of the real part against the real finger surface, including contamination.
3. Run the robot at maximum acceleration with a real or dummy part, and confirm no slip or movement.
4. Test the loss-of-power behavior (air off, power off) to confirm the part is retained or released as intended.
5. Check jaw tip play and repeatability after a defined cycle count, and trend them over time.
6. Document the final calculation: inputs, assumptions, safety factor, utilization and limits used.

**Conclusion**

Gripper size selection is a structured calculation rather than a catalog lookup. Start from workpiece mass, motion and friction to determine required grip force, then verify stroke and available force at the real finger length, and finally check finger loads against jaw-guide limits with a combined-load criterion. Finger length is the key lever: it multiplies grip force into guide moment, reduces force on angular designs, and lowers stiffness. Short, light, stiff fingers, form-fit features and the lowest adequate grip force allow smaller, faster and more durable grippers. Datasheet definitions, assumptions and limits vary by manufacturer, so the vendor's documentation and physical validation take precedence over any generic calculation.

**Related Topics**

- Finger and jaw design for parallel and angular grippers (materials, geometry, quick-change interfaces)
- Contact pad materials, friction measurement and surface treatments
- Grip force measurement and monitoring with force and position sensing
- Electric servo gripper control: force, speed and position profiles
- Pneumatic gripper circuits: pressure regulation, speed control and grip-force maintenance
- Three-finger concentric grippers and self-centering
- Form-fit finger design for heavy, oily or irregular parts
- Collaborative gripper safety: force limiting and pinch-hazard assessment
- Robot payload, tool center point and tool-changer integration
- Gripper life estimation, wear and preventive maintenance