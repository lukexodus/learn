## Tire and Wheel Handling Grippers


### Overview

Tire and wheel handling covers the robotic gripping, transfer, orientation, stacking, mounting, and inspection of pneumatic tires, road wheels (steel and alloy), and complete tire-wheel assemblies. Applications include tire manufacturing (green tire and cured tire transfer), tire warehouses and palletizing, wheel machining and finishing lines, tire-to-wheel mounting and balancing cells, automotive final assembly (wheel-to-hub mounting), and automated tire-changing services.

These parts are hard to grip for four reasons:

- **Large, bulky, lightweight-for-size geometry**: a passenger tire has a diameter of roughly 600 to 800 mm but a mass of only about 8 to 12 kg, so the gripper must span a large envelope.
- **Compliant, non-rigid bodies**: rubber deforms under clamp load, and an uncured (green) tire deforms even under its own weight.
- **Surface sensitivity**: machined, painted, or chrome-plated alloy wheels must not be scratched or marked, and tire sidewalls carry regulatory markings.
- **Orientation requirements**: valve-stem position, bolt-pattern (pitch-circle) index, and match-mounting marks must be preserved or re-established.

**Key Points**

- A tire is a hollow toroid, so it can be gripped **externally** (tread or sidewall), **internally** (inner bead), or by **support** (fork or underside).
- A wheel is gripped by its **rim flange**, **centre bore**, **bolt holes**, or **inner barrel**, chosen to avoid the visible face.
- Fail-safe holding (spring-closed or self-locking mechanisms) is essential because these loads are heavy and can injure people if dropped.

### Part Characteristics

| Part | Typical mass (approx.) | Typical size | Handling challenge |
| --- | --- | --- | --- |
| Passenger car tire | 8–12 kg | 600–800 mm outer diameter | Compliant tread, low friction when wet or dusty |
| Light truck / SUV tire | 15–25 kg | 700–900 mm | Higher mass, deeper tread |
| Truck / bus tire | 50–80 kg | 1000–1100 mm | Heavy, stiff bead, large stroke needed |
| Off-the-road (OTR) tire | hundreds of kg to several tonnes | over 1500 mm | Requires hydraulic manipulators rather than conventional robot grippers |
| Green (uncured) tire | 8–20 kg | similar to cured | Tacky, easily deformed, sensitive to contamination |
| Steel wheel | 8–14 kg | 15–22 in | Robust, magnetic |
| Alloy wheel | 7–15 kg | 15–22 in and larger | Cosmetic surface protection, non-magnetic |

Values are approximate and vary by model [Unverified].

Common wheel and tire terms used below:

- **Bead**: the reinforced inner edge of a tire that seats against the wheel rim flange.
- **Pitch-circle diameter (PCD)**: the diameter of the circle passing through the wheel's bolt-hole centres (for example, 5 holes on a 114.3 mm circle).
- **Centre bore**: the central hole of a wheel that locates on the hub spigot.
- **Match-mounting**: rotating a tire relative to its wheel so the tire's high point of radial force variation aligns with the wheel's low point.

### Gripping Modes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" role="img" aria-label="Tire gripping modes (svg_diagram)">
<rect x="0" y="0" width="720" height="330" fill="#ffffff" stroke="#999999" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Tire Gripping Modes (svg_diagram)</text>

<rect x="150" y="34" width="40" height="18" fill="#bbbbbb" stroke="#333333" />
<text x="170" y="47" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Flange</text>
<rect x="62" y="52" width="216" height="14" fill="#999999" stroke="#333333" />
<rect x="62" y="66" width="10" height="90" fill="#777777" stroke="#333333" />
<rect x="268" y="66" width="10" height="90" fill="#777777" stroke="#333333" />
<rect x="62" y="150" width="10" height="40" fill="#e0a060" stroke="#333333" />
<rect x="268" y="150" width="10" height="40" fill="#e0a060" stroke="#333333" />
<circle cx="170" cy="170" r="98" fill="none" stroke="#111111" stroke-width="10" />
<circle cx="170" cy="170" r="55" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="5 3" />
<line x1="40" y1="170" x2="60" y2="170" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="170" x2="280" y2="170" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<text x="170" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">External tread clamp</text>
<text x="170" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Orange pads: soft PU contact surfaces</text>

<circle cx="540" cy="170" r="100" fill="none" stroke="#111111" stroke-width="10" />
<circle cx="540" cy="170" r="62" fill="none" stroke="#333333" stroke-width="3" />
<circle cx="540" cy="170" r="16" fill="#999999" stroke="#333333" />
<line x1="540" y1="154" x2="540" y2="116" stroke="#555555" stroke-width="4" />
<line x1="553" y1="178" x2="586" y2="197" stroke="#555555" stroke-width="4" />
<line x1="527" y1="178" x2="494" y2="197" stroke="#555555" stroke-width="4" />
<circle cx="540" cy="112" r="8" fill="#e0a060" stroke="#333333" />
<circle cx="590" cy="199" r="8" fill="#e0a060" stroke="#333333" />
<circle cx="490" cy="199" r="8" fill="#e0a060" stroke="#333333" />
<line x1="540" y1="100" x2="540" y2="88" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<line x1="598" y1="204" x2="612" y2="212" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<line x1="482" y1="204" x2="468" y2="212" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<text x="540" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Internal bead expander (top view)</text>
<text x="540" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Radial fingers press on the inner bead surface</text>
</svg>

### Gripper Families

| Gripper type | Typical use | Strengths | Limitations |
| --- | --- | --- | --- |
| External claw / tread clamp (parallel or scissor) | Cured tire pick from conveyor or rack | Simple, fast, high payload | Needs side clearance, squeezes tire, pose-sensitive |
| Internal bead expander (3–6 radial fingers) | Palletizing, lying tires, feeding mounting stations | Approaches from above, no side clearance needed | Needs open centre, limited bead access when stacked |
| Rim-flange hook gripper | Wheels on conveyors and in machining | Positive location, avoids the visible face | Needs accessible flange, wheel-diameter-specific jaws |
| Centre-bore expanding mandrel | Wheel machining, painting, and inspection | Precise centring, holds by bore only | Centre bore must be clean and undamaged |
| Bolt-hole pin gripper | Wheel-to-hub mounting | Directly indexes the bolt pattern for mounting | Pattern-specific, or needs adjustable pin radius |
| Fork / underside support | Stack handling, heavy tires | Very high payload, form-fit | Bulky, needs clear access under the part |
| Multi-tire stack gripper | Loading or unloading stacks of 4–6 tires | Fewer cycles per tire | High combined mass, complex stack stability |
| Vacuum (large cups or pads) | Smooth, sealed wheel faces or cured sidewalls | Gentle, no clamp squeeze | Ineffective on tread, porous or dusty surfaces, needs large flow |
| Ring or segment gripper | Green tire transfer | Supports uncured carcass shape | Tyre-size-specific, needs careful design |
| Needle gripper | Uncured rubber strips, plies, tread and sidewall components | Non-suction grip on tacky or porous rubber | Leaves small penetrations, not for finished tires |

**Key Points**

- Tread clamps are the most common for cured tires because a robot can reach the outer diameter from above or from the side.
- Internal expanders keep the gripper compact and avoid contact with the tread, which suits stacks and tight racks.
- Wheels are almost never gripped on the cosmetic face; bore, bolt holes, and inner flange are the preferred features.

### Design Requirements

#### Stroke and Envelope

For an external clamp, the opening stroke must cover the tire's maximum outer diameter tolerance plus vision or fixture position error and an approach clearance:

$$s_{open} \geq D_{max} - D_{grasp} + 2\,\epsilon_{pose} + 2\,c_{margin}$$

Here $D_{max}$ is the largest outer diameter in the product family, $D_{grasp}$ is the jaw spacing at the closed grasp position, $\epsilon_{pose}$ is the expected position error along the clamp axis, and $c_{margin}$ is the per-side clearance margin. Long strokes are typically achieved with rack-and-pinion or synchronised dual-cylinder linear guides.

For an internal expander, the fingers must retract below the smallest bead inner diameter (with clearance) and expand to the largest, so the radial stroke satisfies

$$s_{rad} \geq \frac{D_{bead,max} - D_{bead,min}}{2} + c_{ins}$$

where $c_{ins}$ is the insertion clearance.

#### Contact Pad Design

- Use **polyurethane (PU) or rubber-faced pads** for tires. Higher friction reduces required clamp force, and softer pads spread contact pressure.
- Use **soft, non-marking nylon or PU pads** on alloy wheels, and match jaw radius to the rim flange radius to avoid line contact.
- Keep pads **replaceable**, because tire dust, rubber transfer, and mould-release agents wear and contaminate them.
- **Contact pressure** on the tire is $p = F_g / A_{pad}$. A clamp force of about 355 N on a pad of 100 cm² gives roughly 35.5 kPa, which is low enough for a cured passenger tire, while a small pad concentrates stress and can leave marks or deform the tread.
- Avoid pads on sidewall lettering, DOT codes, and the uniformity or match-mark paint dot where the process needs them visible.

#### Fail-Safe Holding

Dropping a tire stack or wheel is a safety event. Common measures include:

- **Spring-closed (normally closed) jaws**: pneumatic pressure opens the gripper, and loss of air keeps it closed on the part.
- **Self-locking mechanisms** such as wedge, toggle, or lead-screw drives that do not back-drive.
- **Dual check valves** or pressure-holding valves on the grip line so that supply loss does not release the part.
- **Mechanical safety catches** or secondary supports (a fork or lip) beneath heavy parts.

Safety-related control functions should be designed to the applicable functional-safety standards (for example, ISO 13849-1 for safety-related control system performance levels) and to industrial robot safety requirements (ISO 10218-1 and ISO 10218-2), with the required performance level set by risk assessment for the specific cell.

### Grasp Mechanics

#### External Tread Clamp

For a friction grip with $n_c$ contacts, the required normal force per contact is

$$F_g \geq \frac{SF \cdot m\,(g + a)}{n_c\,\mu}$$

where $SF$ is a safety factor, $m$ the part mass, $g$ gravitational acceleration, $a$ the peak acceleration of the motion, and $\mu$ the friction coefficient between pad and tire. Friction against rubber can vary widely with contamination, moisture, and temperature, with values from roughly 0.3 to above 0.8 reported, so it should be measured for the actual pad and tire pair [Unverified].

A V-shaped or contoured jaw profile adds a **wedging effect**. For a V-groove of included angle $2\beta$ where the load acts along the groove direction, the effective friction coefficient is

$$\mu_{eff} = \frac{\mu}{\sin\beta}$$

For $\beta = 45^\circ$ (a 90° included angle), $\mu_{eff} \approx 1.41\,\mu$. The exact benefit depends on how well the jaws conform to the tread curvature, so the formula is an upper-level estimate for design rather than a guarantee [Inference].

**Off-centre grasp moment.** If the pads are offset from the tire's centre of mass by a distance $e$ (from pose error or an asymmetric grasp), gravity produces a moment

$$M = m\,g\,e$$

which the pad friction and contact patch must resist. Gripping on the diameter through the tire centre minimises this moment.

**Example**

A cured passenger tire with $m = 12\ \text{kg}$ is lifted at $a = 5\ \text{m/s}^2$ with $SF = 2$ using two flat PU pads with $\mu = 0.5$:

$$F_g \geq \frac{2 \times 12 \times (9.81 + 5)}{2 \times 0.5} \approx 355.4\ \text{N}$$

With 90° V-jaws ($\mu_{eff} \approx 0.707$):

$$F_g \geq \frac{2 \times 12 \times 14.81}{2 \times 0.707} \approx 251.3\ \text{N}$$

**Output**

Each jaw needs roughly 355 N with flat pads, or roughly 251 N with V-profile jaws. Practical designs add margin for wet or dusty tires and for reduced pneumatic supply pressure.

#### Internal Bead Expander

With $n_f$ radial fingers pressing outward on the bead's inner surface with normal force $N$ each, the friction holding force is $n_f\,\mu\,N$, so

$$N \geq \frac{SF \cdot m\,(g + a)}{n_f\,\mu}$$

Hooked or stepped finger tips that engage under the bead seat add form-fit holding and reduce the friction requirement, which is preferable for heavier tires.

**Example**

For $m = 12\ \text{kg}$, $a = 5\ \text{m/s}^2$, $SF = 2$, $n_f = 3$, and $\mu = 0.6$:

$$N \geq \frac{2 \times 12 \times 14.81}{3 \times 0.6} \approx 197.5\ \text{N}$$

**Output**

Each finger must press outward with roughly 197.5 N. The radial force also loads the bead in hoop tension, so it should stay within the tire manufacturer's handling limits.

#### Centre-Bore Expanding Mandrel for Wheels

An expanding mandrel with $n_s$ segments contacts the bore surface. The retained axial load is limited by friction:

$$n_s\,\mu\,N_s \geq SF \cdot m\,(g + a)$$

For wheels that must resist rotation about their axis (for example, during tyre mounting or bolt tightening), the holding torque is

$$T_{hold} = n_s\,\mu\,N_s\,r_{bore}$$

with $r_{bore}$ the bore radius, and it must exceed the applied process torque times a safety factor. Because the bore is a small radius, the torque capacity is limited. Torque-heavy operations therefore often use bolt-hole pins or rim-flange jaws in addition.

### Wheel-to-Hub Mounting

Mounting a wheel on a vehicle hub requires the wheel's bolt holes to align with the hub studs. The gripper typically holds the wheel by its rim flange or by dedicated pins and presents it to the hub with vision or force-guided compliance.

**Lateral tolerance.** For a stud of diameter $d_{stud}$ passing through a hole of diameter $d_{hole}$, the lateral misalignment before contact is

$$\delta_{max} = \frac{d_{hole} - d_{stud}}{2}$$

Conical hole seats and stud-tip chamfers extend the capture range slightly. A remote-centre-compliance (RCC) wrist, a passive device that lets the tool pivot about a point near the interface so that small misalignments correct themselves during insertion, is often added to help.

**Angular tolerance.** For a bolt circle of radius $R_p = PCD/2$, a rotation error $\Delta\theta$ moves each stud tangentially by $R_p\,\Delta\theta$, so the allowable angular error is

$$\Delta\theta_{max} \approx \frac{\delta_{max}}{R_p}$$

**Example**

For a 12 mm stud in a 14 mm hole on a 114.3 mm PCD ($R_p = 57.15\ \text{mm}$):

$$\delta_{max} = \frac{14 - 12}{2} = 1\ \text{mm}, \qquad \Delta\theta_{max} \approx \frac{1}{57.15} \approx 0.0175\ \text{rad} \approx 1.0^\circ$$

**Output**

Lateral alignment must be within about 1 mm and angular alignment within about 1° before capture features help. The vision system or a stud-locating fixture must therefore resolve the bolt pattern more finely than this.

### Orientation and Process Features

- **Valve-stem alignment**: a camera or a laser sensor finds the valve hole and the gripper or an external rotary axis indexes the wheel to a defined angle before mounting.
- **Match-mounting**: the tire's marked high point is aligned with the wheel's marked low point, so the gripper must hold a defined angular reference during tire-to-wheel assembly.
- **Tire orientation**: some tires are directional or asymmetric, so the system reads sidewall markings (or a bar or DOT code) to decide which face is up.
- **Bead lubrication and mounting**: lubricated beads are slippery, so hold force and pad selection must account for lubricant on the pad.

### Cell Workflow

```mermaid
flowchart TD
    A[Tire or wheel arrives on conveyor or rack] --> B[Identify: barcode, DOT code, vision size check]
    B --> C{Part type?}
    C -- Tire --> D[Select tread clamp or internal expander]
    C -- Wheel --> E[Select rim-flange, bore, or bolt-hole grip]
    D --> F[Approach and grip]
    E --> F
    F --> G{Grip verified? position feedback, load check}
    G -- No --> H[Release, re-scan, retry]
    H --> B
    G -- Yes --> I[Lift and transfer]
    I --> J{Orientation needed?}
    J -- Yes --> K[Index valve stem or match mark]
    J -- No --> L[Place or mount]
    K --> L
    L --> M{Placement verified?}
    M -- No --> N[Alarm, reject, or manual assist]
    M -- Yes --> O[Release and return]
    O --> A
```

### Sensing and Verification

- **Jaw or finger position feedback** (linear encoder, potentiometer, or proximity sensors) confirms the grasp width matches the expected part size and flags a wrong size or a missed grasp.
- **Grip force or pressure monitoring** verifies that the target clamp force is reached and held.
- **Part-present sensors** (photoelectric, inductive, or capacitive) confirm the part is in the gripper before transfer.
- **Payload check** by force-torque sensing or a load cell detects missing parts, double picks in a stack, or a wrong tire type.
- **Vision** measures tire diameter, checks sidewall orientation, and finds the valve stem or bolt pattern.

### Example Code: Force Sizing and Mounting Tolerance

The sketch below reproduces the calculations above. Behaviour depends on the friction and geometry inputs, so validate results on physical parts.

```python
import math

G = 9.81  # m/s^2

def tread_clamp_force(mass, mu, accel, sf=2.0, n_contacts=2, v_half_angle_deg=None):
    """Normal force per jaw for an external friction grip (optional V-jaw wedge)."""
    mu_eff = mu / math.sin(math.radians(v_half_angle_deg)) if v_half_angle_deg else mu
    return sf * mass * (G + accel) / (n_contacts * mu_eff)

def bead_expander_force(mass, mu, accel, sf=2.0, n_fingers=3):
    """Outward normal force per finger for an internal friction grip."""
    return sf * mass * (G + accel) / (n_fingers * mu)

def lug_tolerances(stud_d_mm, hole_d_mm, pcd_mm):
    """Lateral (mm) and angular (deg) capture tolerance before chamfer assistance."""
    lateral = (hole_d_mm - stud_d_mm) / 2.0
    angular = math.degrees(lateral / (pcd_mm / 2.0))
    return lateral, angular

flat = tread_clamp_force(12, 0.5, 5)
vjaw = tread_clamp_force(12, 0.5, 5, v_half_angle_deg=45)
bead = bead_expander_force(12, 0.6, 5)
lat, ang = lug_tolerances(12, 14, 114.3)

print(f"Tread clamp, flat pads: {flat:.1f} N per jaw")
print(f"Tread clamp, 90 deg V-jaws: {vjaw:.1f} N per jaw")
print(f"Internal expander (3 fingers): {bead:.1f} N per finger")
print(f"Lug lateral tolerance: {lat:.2f} mm; angular tolerance: {ang:.2f} deg")
```

**Output**

```plaintext
Tread clamp, flat pads: 355.4 N per jaw
Tread clamp, 90 deg V-jaws: 251.3 N per jaw
Internal expander (3 fingers): 197.5 N per finger
Lug lateral tolerance: 1.00 mm; angular tolerance: 1.00 deg
```

### Green Tire and Uncured Component Handling

Green tires and rubber components are tacky, low in stiffness, and easily distorted, so grippers for them follow different rules:

- **Ring or segment grippers** support the carcass from inside the bead area or under the shoulder to keep its circularity.
- **Low, distributed contact pressure** and non-stick or PTFE-coated contact surfaces reduce sticking and deformation.
- **Needle grippers** hold flat or strip components (plies, tread strips, sidewalls) by penetrating shallowly into the rubber. Needle length, angle, and count must be tuned so the needles hold without tearing or leaving defects that affect the finished tire [Inference].
- **Contamination control** matters, since dust, lubricants, or fibres on the gripper can transfer to the rubber and compromise bonding.

### Failure Modes and Remedies

| Failure mode | Typical cause | Remedy |
| --- | --- | --- |
| Tire slips during transfer | Low friction, wet or dusty tread, insufficient force | Higher-friction pads, V-jaws, more force, lower acceleration, pad cleaning |
| Tire deformed or marked | Small pad area, excessive clamp force | Larger pads, force limiting, lower pressure setting |
| Wheel surface scratched | Hard or contaminated pad, sliding on release | Soft non-marking pads, controlled release, pad inspection |
| Bead damaged by expander | Over-expansion, sharp finger edges | Rounded finger tips, force limits, correct diameter range |
| Wheel does not seat on hub | Bolt-pattern misalignment beyond tolerance | Better vision, RCC or force-guided insertion, chamfers |
| Wrong valve or match-mark angle | Indexing error, slippage in hold | Rotary index axis, form-fit hold, verification sensor |
| Stack collapses | Off-centre grasp, insufficient clamp on lower tires | Stack clamp with support fork, limit stack height |
| Drop on air loss | Normally-open jaws, no holding valve | Spring-closed jaws, check valves, mechanical catches |
| Cross-size mismatch | Wrong jaw set or stroke for tire size | Adjustable jaws, size detection before grip, recipe-driven stroke |

### Selection Workflow

1. **Define the part family**: tire and wheel sizes, mass range, cured or green state, wheel finish (painted, machined, chrome), and required features to preserve.
2. **Choose the access direction**: side access favours external clamps, top access with an open centre favours internal expanders, and stacks favour forks or stack clamps.
3. **Size the force**: compute friction and form-fit requirements with a safety factor, then include margin for lubricant, dust, and reduced supply pressure.
4. **Design the pads and jaws**: choose material, hardness, and geometry, with replaceable inserts and size-adjustment features.
5. **Add fail-safe holding**: spring-closed or self-locking actuation, holding valves, and secondary supports for heavy loads.
6. **Integrate sensing and orientation**: position feedback, part presence, weight check, and valve or bolt-pattern vision.
7. **Test and validate** with real tires and wheels across the full size range and in worst-case surface conditions, then refine pad materials and force settings.

**Conclusion**

Tire and wheel grippers succeed by combining large stroke, compliant but high-friction contact, careful protection of sensitive surfaces, and fail-safe holding. Tires favour external tread clamps and internal bead expanders because of their compliance and bulk, while wheels favour bore, flange, and bolt-hole gripping to protect the visible face and to index directly to the mounting pattern. Force sizing gives the minimum requirement, but pad friction under real contamination, orientation accuracy, and safety design typically determine reliability in production.

**Related Topics**

- Green tire building drum transfer and bead-ring handling
- Needle gripper design for uncured rubber plies and strips
- Adjustable-diameter grippers and quick-change jaw sets for mixed tire sizes
- Remote centre compliance (RCC) wrists and force-guided insertion for wheel mounting
- Vision-based detection of valve stems, bolt patterns, and DOT codes
- Tire stack palletizing patterns and layer grippers
- Hydraulic manipulators for OTR and mining tires
- Automated tire-changing and lug-nut tightening systems
- Tire uniformity, balancing, and match-mounting workflows
- Functional safety for heavy-load grippers (ISO 13849-1, ISO 10218)