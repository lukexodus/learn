## Internal and external gripping

### Overview

Robotic grippers hold a workpiece by applying contact forces to its surfaces. Two fundamental grip modes are defined by which surface of the part the fingers touch and in which direction the clamping force acts:

- **External gripping (outside grip, OD grip):** the fingers close inward and press on the outer surfaces of the part, such as the sides of a block or the outside diameter of a shaft.
- **Internal gripping (inside grip, ID grip):** the fingers expand outward inside a cavity, bore, tube, or recess and press against the inner wall.

Both modes can be friction-based (force closure) or can combine friction with geometry (form closure) using shoulders, steps, or undercuts. The same gripper mechanism, such as a parallel two-finger or centric three-finger unit, often supports both modes. What changes is the finger design, the direction of the actuating stroke, and the available holding force.

**Key Points**

- External grip: the force vector points toward the part's center, and fingers wrap the outside.
- Internal grip: the force vector points away from the bore axis, and fingers sit inside the part.
- Internal grip needs a bore, hollow, or cavity that is accessible and large enough to receive the retracted fingers.
- Required force, stroke range, finger geometry, fail-safe behavior, and part deformation all differ between the two modes.

### Fundamental Concepts

#### Contact Model and Force Closure

**Coulomb friction** limits the tangential contact force $f_t$ to a multiple of the normal force $f_n$:

$$|f_t| \le \mu f_n$$

All admissible contact forces lie inside the **friction cone**, whose half-angle is:

$$\theta_f = \arctan \mu$$

**Force closure** means the set of contact forces can resist any external disturbance on the part. A two-finger frictional grasp is stable against translation when the line joining the two contact points lies inside both friction cones (an antipodal grasp). Resisting a twist about the line joining the contacts additionally requires an area contact (a "soft finger"), which is why pad size matters.

In both modes the contact normals are collinear for a symmetric grasp. The difference is direction. In an external grip on a convex part, the finger force points toward the part interior. In an internal grip, the finger force points into the bore wall, which is radially outward from the bore axis.

#### Geometry of the Contact

| Aspect | External grip | Internal grip |
| --- | --- | --- |
| Part surface | Typically convex or flat | Concave (bore wall) |
| Finger pad shape | Flat, V-groove, or concave arc matching the part | Convex arc matching the bore radius, or flat |
| Contact area growth | Limited by pad/part conformity | Limited by pad radius vs. bore radius |
| Centering tendency (3-finger) | Self-centering on the OD | Self-centering on the ID |

#### Diagram of Force Directions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>External and Internal Gripping Force Directions (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">External and Internal Gripping Force Directions (svg_diagram)</text>
<text x="195" y="56" text-anchor="middle" font-size="13" fill="currentColor">External grip: fingers close on outer surface</text>
<rect x="145" y="110" width="100" height="130" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="195" y="180" text-anchor="middle" font-size="13" fill="currentColor">Part</text>
<rect x="115" y="90" width="30" height="170" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<rect x="245" y="90" width="30" height="170" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<line x1="55" y1="175" x2="112" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="335" y1="175" x2="278" y2="175" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="62" y="165" font-size="13" fill="currentColor">F</text>
<text x="322" y="165" font-size="13" fill="currentColor">F</text>
<line x1="130" y1="235" x2="130" y2="195" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="260" y1="235" x2="260" y2="195" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#arr)" />
<text x="122" y="188" font-size="12" fill="currentColor">Ff</text>
<text x="252" y="188" font-size="12" fill="currentColor">Ff</text>
<line x1="195" y1="244" x2="195" y2="300" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="207" y="288" font-size="13" fill="currentColor">m·g</text>
<text x="570" y="56" text-anchor="middle" font-size="13" fill="currentColor">Internal grip: fingers expand against bore wall</text>
<path d="M450,90 H500 V250 H640 V90 H690 V270 H450 Z" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<text x="475" y="185" text-anchor="middle" font-size="12" fill="currentColor">Part</text>
<rect x="500" y="104" width="140" height="16" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<text x="570" y="84" text-anchor="middle" font-size="12" fill="currentColor">Gripper body</text>
<rect x="500" y="120" width="35" height="100" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<rect x="605" y="120" width="35" height="100" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<line x1="570" y1="170" x2="538" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="570" y1="170" x2="602" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="545" y="160" font-size="13" fill="currentColor">F</text>
<text x="588" y="160" font-size="13" fill="currentColor">F</text>
<line x1="517" y1="215" x2="517" y2="180" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="623" y1="215" x2="623" y2="180" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#arr)" />
<text x="508" y="176" font-size="12" fill="currentColor">Ff</text>
<text x="614" y="176" font-size="12" fill="currentColor">Ff</text>
<line x1="570" y1="274" x2="570" y2="320" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="582" y="308" font-size="13" fill="currentColor">m·g</text>
<text x="380" y="334" text-anchor="middle" font-size="12" fill="currentColor">Friction Ff = μF per contact; ΣFf ≥ SF·m(g+a) (svg_diagram)</text>
</svg>

### Gripping Force Calculation

#### Friction-Only Grip

For a friction grip where the load acts parallel to the contact surfaces (for example, a part hanging between two opposing pads), the force each finger must apply is:

$$F_{finger} = \frac{SF \cdot m\,(g + a)}{n \cdot \mu_{eff}}$$

where:

- $m$ is the part mass in kg.
- $g = 9.81\ \text{m/s}^2$.
- $a$ is the peak acceleration of the motion, taken in the worst-case direction.
- $n$ is the number of fingers in contact (2 for a parallel gripper, 3 for a centric gripper).
- $\mu_{eff}$ is the effective friction coefficient.
- $SF$ is the safety factor. A value of 2 is common, and higher values are used for uncertain friction, shock, or oily parts.

The formula is the same for external and internal grips. What changes in practice is the achievable $\mu_{eff}$, the contact area, and the force the gripper can generate in each stroke direction.

#### V-Shaped Pads

For an external grip on a cylindrical part using V-groove pads with included angle $\alpha$, the normal force on each face is $F/(2\sin(\alpha/2))$. The effective friction coefficient becomes:

$$\mu_{eff} = \frac{\mu}{\sin(\alpha/2)}$$

For a 90° V-groove, $\mu_{eff} \approx 1.41\,\mu$. V-pads also center the cylinder. A convex pad does not form a V-groove inside a bore, so internal grips rely on pad curvature and the bore's own geometry.

#### Indicative Friction Coefficients

Values are indicative only. Contamination, lubrication, surface finish, and pressure change them considerably, so measure for the real material pair.

| Pad / part pair | Approximate $\mu$ range |
| --- | --- |
| Steel pad on dry steel | 0.15 – 0.30 |
| Steel pad on oiled steel | 0.05 – 0.15 |
| Polyurethane pad on steel | 0.4 – 0.7 |
| Silicone / rubber pad on steel | 0.6 – 1.0 |
| Serrated hardened pad on soft material | Effective higher (mechanical bite) |

#### Resisting Twist and Offset Loads

A part whose center of mass is offset by $\ell$ from the grip axis produces a moment $M = m\,g\,\ell$ that the contacts must resist. For a circular contact patch of radius $r_c$ with uniform pressure, the torsional friction capacity per contact is:

$$T_{max} = \frac{2}{3}\,\mu\,F\,r_c$$

Grip near the center of mass where possible. Larger or longer pads increase the moment capacity, which matters especially for internal grips, where long overhanging parts are common.

#### Load Direction Matters

- **Load parallel to the contact surface (shear):** friction carries the load, so the formula above applies.
- **Load along the contact normal (a part supported by a finger):** the finger carries it as a normal force, and grip force only needs to prevent slip from other disturbances.

Example: a bore with a horizontal axis loads the lower finger in compression, while the same part with a vertical axis loads every contact in shear. Gripping force needs differ substantially between the two.

### Comparison of Internal and External Gripping

| Criterion | External grip | Internal grip |
| --- | --- | --- |
| Typical parts | Blocks, shafts, housings, cubes, bottles | Rings, bearing races, sleeves, tubes, caps, hollow bodies |
| Access needed | Free outer surface | Open bore or cavity |
| Outer surface preserved | No, pads touch the OD | Yes, OD stays untouched (painted, polished, coated surfaces) |
| Tight nesting / dense trays | Needs finger clearance between parts | Fingers enter the part, so no side clearance needed |
| Self-centering | Yes (centric or V-pads) | Yes (centric, or two opposing expanding fingers) |
| Risk to thin walls | Crushing (inward deformation) | Bulging (outward deformation) |
| Bore condition | Not relevant | Finish, chips, coolant, and burrs affect friction |
| Gripping force available | Depends on actuator stroke direction | Often differs from the external value, per datasheet |
| Range of part sizes | Limited by open stroke | Limited by retracted tip size and expanded tip size |
| Fail-safe behavior | Spring-closed holds on power loss | Spring-expanded holds on power loss |
| Presence sensing logic | Missing part: jaws travel to the closed end | Missing part: jaws travel to the open (expanded) end |

### Internal Gripping in Detail

#### Common Mechanisms

- **Parallel two-finger gripper with fingers set to expand:** the same actuator used for external grips, with fingers mounted for opening-stroke gripping.
- **Centric three-finger gripper (120° spacing):** gives best centering and load distribution on round bores.
- **Expanding mandrel / collet gripper:** a split sleeve or segmented collet is driven radially outward by a tapered pin or cone, giving continuous contact around the bore.
- **Inflatable bladder or elastomeric bellows:** compliant expansion conforms to irregular or delicate bores.
- **Wedge-hook or lever-based fingers:** a piston-driven wedge pushes the fingers outward and multiplies force.
- **Stepped or lip fingers:** the fingertip has a shoulder that sits behind a step or face of the part, adding form closure to resist axial pull.

#### Design Considerations

- **Entry geometry:** fingers must fit through the smallest bore opening in the retracted state, with an approach clearance and lead-in chamfers.
- **Pad curvature:** a convex pad whose radius is at or slightly below the minimum bore radius avoids edge-binding. Matching it exactly gives full conformity only at one diameter.
- **Axial support:** friction alone must hold axial loads on vertical-axis bores. Stepped or hooked fingers add a positive stop.
- **Contamination:** chips, coolant, and honing oil in bores reduce friction and can jam the entry. Cleaning or air-blow stations may be necessary.
- **Surface scoring:** hard pads on a precision-bored or honed surface can scratch it. Polymer or brass pads are common mitigations.
- **Part tilt on insertion:** compliant fixtures or remote center compliance can help when positioning error is comparable to the clearance.

### External Gripping in Detail

#### Common Mechanisms

- **Parallel two-finger grippers:** the workhorse for prismatic parts, with constant finger parallelism across the stroke.
- **Angular (pivoting) grippers:** fingers rotate about pivots. They are compact and give high force at the tip but shift the contact point as the opening changes.
- **Centric three-finger or four-finger grippers:** center round parts on the gripper axis.
- **Adaptive and underactuated fingers:** linkage-coupled phalanges that wrap irregular shapes.
- **Soft and fin-ray fingers:** compliant pads for fragile or variable parts.

#### Design Considerations

- **Pad geometry:** flat for flat faces, V-groove or concave arc for cylinders, serrated for rough material.
- **Grip location:** as close to the center of mass as possible, and not near features that deform.
- **Finger length:** longer fingers reduce the force the gripper can hold at the tip, since vendors derate force with distance from the jaw face.
- **Clearance and approach:** the open stroke must exceed the part width by at least twice the approach clearance.

### Stroke, Range, and Tolerance

Let $O_{max}$ and $O_{min}$ be the inner spacing between fingertip surfaces when fully open and fully closed.

**External grip** requires the part width $W$ to satisfy:

$$W + 2c \le O_{max} \quad\text{and}\quad W \ge O_{min} + 2s_r$$

where $c$ is the approach clearance per side and $s_r$ is a reserve stroke per jaw.

**Internal grip** uses the outer spacing between tips, $T_{closed}$ and $T_{open}$. For a bore with diameter range $D_{min}$ to $D_{max}$ (including tolerance):

$$T_{closed} + 2c \le D_{min} \quad\text{and}\quad D_{max} + 2s_r \le T_{open}$$

**Key Points**

- Keep a reserve stroke (often about 1 mm per jaw) so the piston does not bottom out. Near the end of stroke the force and repeatability can degrade, and the part may be gripped at the stroke limit rather than at a controlled position.
- Include all tolerance contributors: part dimension, positioning error, and finger wear.
- Angular grippers shift the contact point along an arc as the opening changes, which affects centering for both modes.

### Actuator Force, Asymmetry, and Mechanical Advantage

#### Piston Area Asymmetry

In a double-acting pneumatic cylinder with a rod, the force on the rod side is smaller because of the reduced annular area:

$$F_{full} = \eta\,p\,A_{piston}, \qquad F_{rod\text{-}side} = \eta\,p\,(A_{piston} - A_{rod})$$

where $p$ is the supply pressure and $\eta$ is the mechanical efficiency. Depending on gripper design, the closing stroke or the opening stroke uses the larger area, so **external and internal gripping forces for the same gripper can differ in the datasheet.** Always read the correct column for the mode used.

#### Wedge Mechanism

For a wedge with each face inclined at angle $\beta$ to the drive axis, driven by an axial force $F_p$ and ignoring friction, the force on each finger is:

$$F_{finger} = \frac{F_p}{2\tan\beta}$$

Friction in the wedge and guides reduces this, so vendor datasheet values supersede hand estimates [Inference: actual losses vary with lubrication and wear].

#### Electric Grippers

Electric servo grippers regulate force through motor current or torque. They offer adjustable force, position feedback, and the ability to switch between external and internal modes by software. Force may have to be limited when holding thin-walled parts.

### Fail-Safe Holding and Sensing

#### Holding on Power or Pressure Loss

- **External grip:** a spring-closed (normally closed) design keeps the part clamped when pressure drops.
- **Internal grip:** the spring must push the fingers outward, which in many catalogs corresponds to the "spring opening" configuration from the gripper's own frame of reference. Check which spring-assist variant matches the intended mode.
- Mechanical self-locking (wedge or toggle) can also maintain force, but behavior can vary by design and wear.

#### Part-Presence Detection

Jaw position feedback reveals what the fingers are doing:

- **External:** a jaw position matching the expected part width indicates presence. Reaching the closed end indicates a missing part. Reaching the open stop indicates the part is too large.
- **Internal:** a jaw position matching the expected bore diameter indicates presence. Reaching the fully open (expanded) end indicates a missing part or oversized bore. Reaching the retracted end indicates the bore is too small.

```python
def classify_grip(position_mm, expected_mm, tol_mm, pos_closed_end, pos_open_end, mode):
    """Return a status string from a measured jaw spacing.
    For internal mode, position_mm is the tip-to-tip (outer) spacing."""
    if abs(position_mm - expected_mm) <= tol_mm:
        return "PART_OK"
    if mode == "external":
        if position_mm <= pos_closed_end + 0.2:
            return "NO_PART"
        if position_mm >= pos_open_end - 0.2:
            return "PART_TOO_LARGE_OR_MISSED"
    else:
        if position_mm >= pos_open_end - 0.2:
            return "NO_PART_OR_BORE_TOO_LARGE"
        if position_mm <= pos_closed_end + 0.2:
            return "BORE_TOO_SMALL_OR_MISSED"
    return "WRONG_SIZE"
```

### Workpiece Deformation and Damage

#### Thin-Walled Tubes and Rings

A two-point squeeze (external) or a two-point expansion (internal) deforms a thin ring in a similar way. Using classical thin-ring results for a diametral line load $W$ per unit axial length, the diameter change along the load line is approximately:

$$\Delta D \approx 0.149\,\frac{W R^3}{E I}$$

and the peak bending moment at the load points per unit length is approximately:

$$M_{max} \approx 0.318\,W R$$

with $I = t^3/12$ per unit length, wall thickness $t$, mean radius $R$, and elastic modulus $E$. The peak bending stress is $\sigma = 6M_{max}/t^2$. These are idealized thin-ring estimates that ignore local contact effects, so treat them as first-pass checks [Inference: accuracy degrades for thick walls or small pads].

Mitigation options:

- Use more contacts (three or more fingers) or a continuous collet to spread the load.
- Use wider pads to lower the line load.
- Reduce force to the minimum needed, using a controlled-force electric gripper.
- Grip near a stiffened region such as a flange or end ring.

#### Other Failure Modes

- **Slip:** insufficient force or contaminated surfaces, especially bores covered in coolant.
- **Marking or scoring:** hard pads on soft or finished surfaces.
- **Distortion after release:** residual elastic deformation can affect roundness on high-precision parts. This matters when the part is next clamped in a chuck or measured.
- **Jamming on entry:** bores with burrs, chamfer defects, or positioning error larger than the clearance.

### Worked Example

Three cases are compared: a 2 kg part held externally, the same part with V-pads, and a 0.5 kg bearing ring held internally by three fingers. A thin steel tube check follows.

**Example**

```python
import math

G = 9.81  # m/s^2

def grip_force_per_finger(mass_kg, accel_ms2, mu, n_fingers,
                          safety_factor=2.0, v_included_angle_deg=None):
    """Normal force each finger must apply for a friction-only grip.
    Valid when the load acts parallel to the contact surfaces."""
    mu_eff = mu
    if v_included_angle_deg is not None:
        mu_eff = mu / math.sin(math.radians(v_included_angle_deg / 2))
    load = safety_factor * mass_kg * (G + accel_ms2)
    return load / (n_fingers * mu_eff)

def ring_deflection(force_n, pad_width_mm, radius_mm, wall_mm, E_mpa):
    """Thin-ring diametral change and peak bending stress for a two-point
    squeeze (external) or expansion (internal)."""
    w = force_n / pad_width_mm            # line load, N/mm
    inertia = wall_mm ** 3 / 12.0         # mm^4 per mm of width
    delta = 0.1488 * w * radius_mm ** 3 / (E_mpa * inertia)
    moment = 0.3183 * w * radius_mm       # N*mm per mm
    stress = 6.0 * moment / wall_mm ** 2  # MPa
    return delta, stress

def internal_range_ok(bore_min, bore_max, tip_closed, tip_open,
                      approach_clearance=0.5, reserve=1.0):
    enters = tip_closed + 2 * approach_clearance <= bore_min
    grips = bore_max + 2 * reserve <= tip_open
    return enters and grips

print(f"External, flat pads      : {grip_force_per_finger(2.0, 5.0, 0.30, 2):.2f} N per finger")
print(f"External, 90 deg V pads  : {grip_force_per_finger(2.0, 5.0, 0.30, 2, v_included_angle_deg=90):.2f} N per finger")
print(f"Internal, 3 fingers      : {grip_force_per_finger(0.5, 3.0, 0.25, 3):.2f} N per finger")

d, s = ring_deflection(force_n=20, pad_width_mm=10, radius_mm=20, wall_mm=1.0, E_mpa=200000)
print(f"Thin tube: delta = {d:.3f} mm, sigma = {s:.1f} MPa")

print(f"Range OK: {internal_range_ok(38.0, 41.0, 30.0, 46.0)}")
```

**Output**

```text
External, flat pads      : 98.73 N per finger
External, 90 deg V pads  : 69.81 N per finger
Internal, 3 fingers      : 17.08 N per finger
Thin tube: delta = 0.143 mm, sigma = 76.4 MPa
Range OK: True
```

**Interpretation**

- The V-pads reduce the required finger force by about 29% compared with flat pads at the same friction coefficient.
- The internal case needs much less force because the part is lighter, three contacts share the load, and the peak acceleration is lower. Each finger's normal force is still checked against the ring's wall stiffness.
- The thin tube estimate shows that a 20 N pad load on a 1 mm wall tube deforms it by roughly 0.14 mm in diameter, so low-force or multi-contact gripping is appropriate. Actual behavior may vary with contact geometry and material.

### Selection Workflow

```mermaid
flowchart TD
    A["Start: part geometry and process data"] --> B{"Outer surface reachable and tolerant of contact?"}
    B -- "No" --> H{"Bore present, clean, walls rigid enough?"}
    B -- "Yes" --> C{"Tight nesting or neighbors block fingers?"}
    C -- "Yes" --> H
    C -- "No" --> D{"Hollow or ring-shaped part?"}
    D -- "No" --> E["Use external grip"]
    D -- "Yes" --> F{"Bore finish, wall stiffness, tolerance acceptable?"}
    F -- "Yes" --> G["Compare internal and external options"]
    F -- "No" --> E
    H -- "Yes" --> J["Use internal grip"]
    H -- "No" --> K["Re-evaluate: shoulder grip, vacuum, or custom tooling"]
```

### Practical Guidelines

- Choose the mode by access and surface sensitivity first, then verify force, stroke, and deformation.
- Compute the required force with a safety factor and the worst-case acceleration, then verify against the datasheet value for the correct stroke direction.
- Use three or more contacts on round bores and thin-walled parts to improve centering and reduce local deformation.
- Add form-closure features such as shoulders, lips, or steps for heavy or axial loads.
- Keep the fingers short and the grip point near the center of mass.
- Specify the pad material for the surface: polymer on finished surfaces, serrated steel on rough stock.
- Reserve stroke at both ends, and include approach clearance and positioning error in the range check.
- Validate with a physical drop or acceleration test using representative parts, including oily or dirty conditions.

### Common Mistakes

- Using the external-grip force from the datasheet for an internal application whose stroke direction has a smaller piston area.
- Sizing the retracted fingertip envelope too close to the minimum bore, leaving no approach clearance.
- Ignoring the bore tolerance, so the gripper runs at the end of its stroke.
- Assuming a dry friction coefficient for parts coated with oil or coolant.
- Expanding rigid fingers in a thin-walled sleeve and distorting its roundness.
- Choosing the wrong spring-assist variant, so the part drops when pressure is lost.
- Applying external-grip presence-sensing logic to an internal grip.

**Conclusion**

External and internal gripping are two complementary strategies for the same force-closure problem. External grips are the default for accessible, robust outer surfaces. Internal grips suit hollow parts, dense nesting, and surfaces that must not be touched. The mode choice drives finger geometry, stroke range, achievable force, fail-safe configuration, sensing logic, and the risk of part deformation. Reliable designs verify each of these against the real part, its tolerances, and its surface condition.

**Related Topics**

- Form closure and force closure grasp analysis
- Friction cone and grasp wrench space metrics
- Finger and pad design, materials, and surface texturing
- Parallel, angular, and centric gripper kinematics
- Pneumatic and electric gripper force characteristics
- Expanding mandrel and collet tooling
- Soft grippers and inflatable bladder gripping
- Vacuum and magnetic alternatives for hollow parts
- Gripper compliance and remote center compliance devices
- Grip force sensing and slip detection
- Gripper selection and sizing methodology