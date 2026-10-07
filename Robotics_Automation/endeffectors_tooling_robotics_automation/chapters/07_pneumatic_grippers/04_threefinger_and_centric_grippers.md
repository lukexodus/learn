## Three-Finger and Centric Grippers


Three-finger and centric grippers drive multiple jaws symmetrically toward a common axis so that a part is automatically centered on the gripper centerline regardless of its diameter. Three-jaw designs (jaws spaced 120° apart) are the standard for round parts because three contact points define a circle without overconstraint. Two-jaw and four-jaw centric variants exist for specific geometries. This topic covers the operating principle, drive mechanisms, centering accuracy, force and stroke behavior, finger design, sizing, air supply and control, sensing, application fit, comparison against parallel grippers, and troubleshooting for pneumatic three-finger and centric grippers.

### Fundamentals

**Key Points**

- A **centric** gripper moves all jaws radially and in unison, so the part axis coincides with the gripper axis for any part diameter within the stroke range.
- Three jaws at 120° spacing form a statically determinate grasp on a cylinder: three contact points fix the axis position, and a fourth would generally overconstrain it.
- One piston, acting through a common mechanism (wedge, cam, scroll, or lever), drives all jaws simultaneously, so synchronization is mechanical rather than dependent on air balance.
- Total grip force is the sum of the radial forces of all jaws; the force on each contact is a share of the piston-derived force.
- Stroke is quoted **per jaw** (radial travel), so the gripped diameter range equals twice the per-jaw stroke.
- Catalog values (force, stroke, repeatability, moment ratings, timing) are quoted at stated conditions and vary by manufacturer and model; verify with vendor data and testing.

### Terminology

| Term | Meaning |
| --- | --- |
| Centric gripper | Gripper whose jaws close symmetrically toward a shared axis |
| Three-jaw (three-finger) gripper | Centric gripper with jaws at 120° spacing |
| Radial stroke per jaw ($s_j$) | Radial travel of a single jaw |
| Diameter range ($\Delta D$) | Range of part diameters gripped, $\Delta D = 2 s_j$ |
| Gripping force ($F_G$) | Total force, often the sum of jaw forces at a reference finger length |
| Jaw force ($F_j$) | Radial force on a single jaw at the contact |
| Centering accuracy | Deviation of the part axis from the gripper axis after grasp |
| Concentricity | Coaxiality between the gripped part and a reference such as the tool flange |
| Scroll drive | Rotating plate with spiral groove that moves all jaws radially |
| Wedge-plunger drive | Central piston with conical or inclined surfaces that push jaws outward or inward |

### Operating Principle

```mermaid
flowchart LR
    A[Compressed air to close port] --> B[Central piston moves]
    B --> C[Common mechanism: wedge, cam, scroll, or lever]
    C --> D[All jaws move radially inward in unison]
    D --> E[Fingers contact part at three points]
    E --> F[Part centered on gripper axis]
    F --> G[Grip force builds to pressure-set level]
    G --> H[Sensor reports closed or part-present state]
```

Air is admitted to the close chamber while the open chamber vents. The piston force

$$F_p = p_g\,\frac{\pi D^2}{4}\,\eta$$

acts through the mechanism to move the jaws. When the fingers contact the part, motion stops and force builds to the level set by pressure and the mechanism's transmission ratio.

### Geometry of Three-Point Contact

#### Centering by symmetry

With three jaws at 120°, a circular part of diameter $D$ contacts each finger at a radial distance $R = D/2$ from the axis (for point contacts). If all jaws move the same radial distance, the part axis lies on the gripper axis. For a part whose diameter varies, the axis stays fixed while the contact radius changes.

Radial jaw travel needed to move from an open contact radius $R_{open}$ to a part of radius $R_{part}$:

$$s_j = R_{open} - R_{part}$$

Total diameter range for stroke $s_j$ per jaw:

$$\Delta D = 2\,s_j$$

**Example**

Per-jaw radial stroke 5 mm:

$$\Delta D = 2 \times 5 = 10\ \text{mm}$$

**Output**

The gripper handles a 10 mm span of diameters, for example from 30 mm to 40 mm, with the part axis staying on the gripper axis throughout.

#### Force balance on a cylinder

For three symmetric contacts each applying radial force $F_j$ toward the axis, the radial components cancel and the part is held in equilibrium with no net lateral force:

$$\sum \vec{F}_j = 0 \quad \text{for } \theta_i = 0°, 120°, 240°$$

Tangential (friction) forces at the contacts resist axial load and torque.

#### Contact with V-shaped fingers

Fingers often have a V-shaped profile to grip a range of diameters without slipping around the circumference. Each finger with V included angle $2\gamma$ contacts the part at two lines, increasing normal force for a given radial jaw force:

$$N_{contact} = \frac{F_j}{2\sin\gamma}$$

per finger (total across both faces of the V, ideal, frictionless), which amplifies contact stress and friction capacity but also raises marking risk.

### Drive Mechanisms

| Mechanism | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Wedge-plunger (conical piston) | Central piston with inclined or conical surfaces pushes jaws radially | High force multiplication, compact, near-constant force over stroke | Wedge friction; requires lubrication |
| Cam or curved-slot drive | Piston drives a plate with curved slots that move the jaws | Smooth synchronized motion | Slot wear affects centering |
| Scroll plate | Rotating plate with spiral groove moves jaws (as in a lathe chuck) | Large stroke, precise centering | Complex, rotation source required |
| Lever or toggle | Piston moves linkages to the jaws | Compact | Force varies with jaw position |
| Rack-and-pinion (for two-jaw centric) | Shared pinion with two racks | Mechanical synchronization | Backlash; limited to two jaws |
| Individual pistons per jaw | Each jaw has its own piston | Simple | Centering depends on pressure balance and friction |

Mechanically coupled drives (wedge, cam, scroll) keep centering independent of air pressure, whereas independent pistons can drift off-center if friction differs between jaws.

#### Wedge-plunger force

For a piston driving $n_j$ jaws through inclined surfaces of half-angle $\alpha$, the ideal radial force per jaw is:

$$F_j = \frac{F_p}{n_j\,\tan\alpha}$$

Including friction coefficient $\mu_w$ at the inclined surfaces, a simplified relation is:

$$F_j \approx \frac{F_p}{n_j}\,\frac{1 - \mu_w\tan\alpha}{\tan\alpha + \mu_w}$$

[Inference: this simplified friction form is illustrative only; real drives include guide friction, contact geometry, and lubrication effects, so use vendor force charts.]

**Example**

Piston $D = 32$ mm, $p_g = 6$ bar, $\eta = 0.9$, three jaws, wedge half-angle $\alpha = 20°$, $\mu_w = 0.08$.

$$F_p = 0.6 \times \frac{\pi (32)^2}{4} \times 0.9 = 0.6 \times 804.2 \times 0.9 = 434.3\ \text{N}$$



$$F_j \approx \frac{434.3}{3} \times \frac{1 - 0.08 \times 0.364}{0.364 + 0.08} = 144.8 \times \frac{0.9709}{0.444} = 144.8 \times 2.187 = 316.6\ \text{N}$$

**Output**

Each jaw delivers roughly 317 N radially in this idealized model, for a total gripping force near 950 N. Real grippers of this size typically specify lower figures once losses and finger-length derating are included, so the vendor's rated force at the actual finger length must govern the design.

### Force Requirements for Round Parts

#### Radial holding against axial load and torque

A cylinder held by three contacts, each with radial force $F_j$ and friction coefficient $\mu$, resists axial load $F_{ax}$ through friction:

$$3\,\mu\,N \ge S\,F_{ax}$$

where $N$ is the normal force per contact. With flat contact pads $N = F_j$; with V-fingers $N$ is larger by the wedge factor above.

Resisting a torque $T_{load}$ about the part axis at radius $R$:

$$3\,\mu\,N\,R \ge S\,T_{load}$$

Combined axial and torsional loads share the same friction budget, so a conservative check uses the vector sum at each contact:

$$\sqrt{\left(\frac{F_{ax}}{3}\right)^2 + \left(\frac{T_{load}}{3R}\right)^2} \le \frac{\mu N}{S}$$

**Example**

A vertically held shaft: mass 2.5 kg, $D = 40$ mm ($R = 0.020$ m), peak acceleration 6 m/s², $\mu = 0.4$ on flat pads, $S = 2$, negligible torque.

$$F_{ax} = 2.5 \times (9.81 + 6) = 39.5\ \text{N}$$



$$N_{req} = \frac{S\,F_{ax}}{3\,\mu} = \frac{2 \times 39.5}{3 \times 0.4} = 65.8\ \text{N per jaw}$$

**Output**

Each jaw must deliver about 66 N radial force at the contact. With V-fingers of included angle 90° ($\gamma = 45°$), the normal force per finger is amplified by $1/(2\sin 45°) = 0.707$... so the amplification is actually a reduction of normal-load-per-radial-force ratio only when expressed the other way; the accurate statement is $N_{contact} = F_j/(2\sin\gamma) = 0.707 F_j$ per face, while two faces together carry $1.414 F_j$ of normal load. The friction capacity per finger then scales with the sum over both faces, so a V of 90° raises effective friction capacity by about 41% compared with a flat pad at the same radial force.

### Finger Length, Moments, and Derating

Catalog force is quoted at a maximum finger length or offset. Longer fingers place the contact farther from the jaw guide, increasing moments:

$$M_y = F_{load}\,L_f, \qquad M_x = F_j\,e$$

where $L_f$ is finger length from the jaw reference and $e$ is the offset of the contact from the jaw center in the gripping direction. Axis definitions differ by manufacturer, so consult the datasheet drawing.

A conservative interaction check for each jaw guide:

$$\frac{F_z}{F_{z,perm}} + \frac{M_x}{M_{x,perm}} + \frac{M_y}{M_{y,perm}} + \frac{M_z}{M_{z,perm}} \le 1$$

The exact criterion is manufacturer specific; use the vendor's method where published.

**Example**

Per-jaw permissible values: $F_{z,perm} = 400$ N, $M_{x,perm} = 6$ N·m, $M_{y,perm} = 6$ N·m, $M_{z,perm} = 4$ N·m. Applied per jaw: $F_z = 20$ N, $M_x = 0.8$ N·m, $M_y = 0.9$ N·m, $M_z = 0.4$ N·m.

$$\frac{20}{400} + \frac{0.8}{6} + \frac{0.9}{6} + \frac{0.4}{4} = 0.05 + 0.133 + 0.15 + 0.10 = 0.433$$

**Output**

Utilization is about 0.43, leaving reserve for dynamic loads. Load is shared across three jaws, but a lateral (side) load on the part is usually carried mostly by one or two jaws, so worst-case load distribution should be evaluated rather than assuming equal sharing.

### Centering Accuracy and Repeatability

| Contribution | Description |
| --- | --- |
| Jaw guide clearance | Play between jaw and body allows jaw offset |
| Drive backlash | Slack in cam, wedge, or linkage |
| Unequal jaw friction | Can cause one jaw to lead when driven by independent pistons |
| Finger mounting tolerance | Dowel and screw fit affect finger position |
| Finger deflection | Long fingers deflect differently under asymmetric load |
| Part form error | Out-of-round or lobed parts shift the apparent axis |

Combined centering error, assuming independent contributions:

$$e_{c} \approx \sqrt{e_{guide}^2 + e_{backlash}^2 + e_{mount}^2 + e_{defl}^2}$$

[Inference: RSS combination assumes independent random contributions; systematic offsets add directly.]

**Key Points**

- Gripper datasheets give **repeatability** (variation over repeated cycles) separately from **centering accuracy** (how well the part axis matches the gripper axis); do not confuse them.
- Three-point contact on a lobed (constant-width but non-circular) part can grip successfully while the axis location is not the geometric center, so precision applications should verify part form.
- Achieving high concentricity requires stiff, short fingers and, where needed, finger machining in place (grinding the finger contact surfaces while mounted on the gripper).

### Finger Design

| Aspect | Guidance |
| --- | --- |
| Mounting | Dowel pins or locating keys to define finger position on each jaw; identical fingers on all jaws |
| Length | As short as possible; deflection scales with $L^3$ |
| Contact profile | V-shaped or arc-profiled for round parts; flat pads for hex or prismatic parts |
| Arc-profile radius | Match nominal part radius for line or area contact; for a range of diameters, use V or compliant pads |
| Pad materials | Polyurethane or rubber for protection and friction; hardened steel or serrated inserts for rigid high-force grips |
| Soft jaws | Blank fingers machined in place to the exact part profile (common in chuck-like applications) |
| Internal grip | Fingers with outward-facing contact surfaces to grip inside a bore |
| Mass | Lightweight material and pockets, provided stiffness remains adequate |

#### Machine-in-place fingers

Blank fingers are mounted, the gripper is closed to a defined diameter (often on a setting ring or plug), and the finger contact surfaces are machined to that diameter. This removes finger mounting tolerance from the concentricity budget. The machining should be done with the gripper at the working pressure or a representative preload so the finger deflection is included.

#### Finger deflection

$$\delta = \frac{F L^3}{3 E I}, \qquad I = \frac{b h^3}{12}$$

**Example**

Aluminum finger ($E = 70$ GPa), $L = 40$ mm, $b = 14$ mm, $h = 8$ mm, radial contact force 100 N:

$$I = \frac{14 \times 8^3}{12} = 597.3\ \text{mm}^4$$



$$\delta = \frac{100 \times 40^3}{3 \times 70000 \times 597.3} = \frac{6.4 \times 10^{6}}{1.254 \times 10^{8}} = 0.051\ \text{mm}$$

**Output**

Each finger deflects about 0.05 mm, shifting the effective contact radius. Equal deflection on all three jaws changes the effective diameter but not the axis position; unequal loading (side loads, part weight) produces axis shift.

### Stroke and Diameter Range Selection

Required per-jaw stroke:

$$s_{j,req} = \frac{\Delta D}{2} + c + s_{clamp}$$

where $\Delta D$ is the part diameter tolerance band (including variants sharing the gripper), $c$ is the radial approach clearance covering positioning error, and $s_{clamp}$ is the reserve travel for force development. Position error in any lateral direction reduces the effective clearance, and because three jaws surround the part, clearance is needed in all radial directions.

**Example**

Diameters 28 to 34 mm ($\Delta D = 6$ mm), radial approach clearance 1.0 mm, clamp reserve 0.5 mm:

$$s_{j,req} = \frac{6}{2} + 1.0 + 0.5 = 4.5\ \text{mm}$$

**Output**

A gripper with at least 4.5 mm radial stroke per jaw is needed; 5 mm stroke per jaw would provide a small margin. Adjustable stroke limiters or stop kits can reduce the open position to improve cycle time.

### Capture Range and Approach

A centric gripper accepts misalignment only within the clearance between the open jaws and the part:

- Lateral misalignment must be smaller than the radial clearance $c$ at the open position.
- Fingers with chamfered or tapered lead-ins widen the capture range.
- The part must be free to slide during closing (supported on a low-friction surface or hanging from a fixture) so that centering can move it; otherwise the gripper and the support fight.
- Angular misalignment (part tilt) causes one finger to contact earlier than the others and can tilt the part in the grip; use finger designs with sufficient axial length of contact.

### Internal Gripping

For gripping inside a bore, fingers open outward against the wall. The centering behavior is identical, but:

| Aspect | Consideration |
| --- | --- |
| Force source | Open chamber of the piston; annular area may be smaller, lowering force |
| Minimum bore | Set by fingers at closed position plus clearance |
| Maximum bore | Set by fully open finger position |
| Thin-walled parts | Risk of deformation; limit pressure and use wide contact pads |
| Bore chamfer | Lead-in helps insertion; finger tips need tapers |

### Comparison With Parallel and Angular Grippers

| Aspect | Three-finger centric | Parallel two-jaw | Angular |
| --- | --- | --- | --- |
| Centering | Automatic on axis for round parts | Centering if synchronized, otherwise datum jaw | Depends on design |
| Best geometry | Cylindrical, spherical, hexagonal | Prismatic, flat faces | Round, irregular, compact |
| Contact points | Three, statically determinate on circles | Two faces or lines | Two |
| Stroke type | Radial per jaw | Linear per jaw | Angular |
| Force on part | Distributed around circumference | Two opposing faces | Two, torque-limited |
| Diameter tolerance | Handled by radial stroke | Handled by linear stroke | Contact varies with angle |
| Non-round parts | Limited (rectangular parts gripped at three points are unstable) | Well suited | Limited |
| Concentricity | High when fingers machined in place | Depends on centering | Moderate |

**Key Points**

- Use three-finger grippers when the part is round and axis position matters (loading shafts into a chuck, inserting cylinders into bores, handling bottles and vials).
- Avoid three-finger grippers for flat or rectangular parts, where two-jaw parallel grippers are simpler and more stable.
- Two-jaw centric grippers with V-fingers can also center round parts but grip at only two lines, which offers less stability against tilt than three points.

### Four-Jaw and Other Centric Variants

| Variant | Use | Note |
| --- | --- | --- |
| Two-jaw centric | Prismatic or round parts with V-fingers | Simple; can pivot around the two-contact line |
| Three-jaw centric | Round parts | Standard; determinate on circles |
| Four-jaw centric | Square parts, larger parts, and non-round parts requiring four points | Overconstrained on a circle; needs symmetric part or compliance |
| Six-jaw and larger | Large or delicate round parts (for example wafers and lenses at reduced force) | Distributes load |
| Adaptive multi-finger | Irregular objects | Underactuated linkages; lower force |

### Air Supply and Control

| Component | Guidance |
| --- | --- |
| Filter-regulator | Point-of-use unit, sized for peak flow, vendor-specified filter grade |
| Valve | 5/2 solenoid for double-acting; 3/2 for single-acting; mount close to the gripper |
| Flow control | Meter-out throttle check valves to limit jaw speed and impact |
| Pressure | Lowest value that meets force needs with margin; respect vendor minimum and maximum |
| Air quality | Clean, dry, non-lubricated unless the gripper is specified for lubrication |
| Tubing | Short, adequately sized, robot-rated where flexed |

Force scales with pressure above the minimum operating pressure:

$$\frac{F_2}{F_1} \approx \frac{p_2}{p_1}$$

Air consumption per cycle (double-acting), including tubing dead volume:

$$V_{cycle,free} = \left(V_{close} + V_{open} + V_{tubing}\right)\frac{p_g + p_{atm}}{p_{atm}}$$

**Example**

Piston $D = 32$ mm, piston stroke 6 mm, both chambers swept once per cycle, tubing volume 0.008 L per side at 6 bar gauge:

$$V_{swept} = \frac{\pi (32)^2}{4} \times 6 = 4825\ \text{mm}^3 = 0.00483\ \text{L}$$



$$V_{cycle,free} = (0.00483 \times 2 + 0.008 \times 2) \times 6.92 = 0.02566 \times 6.92 = 0.178\ \text{NL}$$

**Output**

Consumption is about 0.18 NL per cycle. Tubing volume again exceeds swept volume, so valve placement close to the gripper reduces both air consumption and response time.

### Fail-Safe Variants

| Variant | Behavior on air loss | Notes |
| --- | --- | --- |
| Double-acting | Grip decays as pressure falls | Add pilot-operated check valves or accumulators for retention |
| Single-acting, spring closing (normally closed) | Spring holds the part | Spring-defined force, usually lower than the pressurized grip |
| Single-acting, spring opening (normally open) | Releases on air loss | Suitable where release is the safe state |
| Double-acting with integrated safety spring | Spring maintains partial grip | Verify retained force against the load |

For a vertically held part, the retained force must cover at least the static weight with margin, and the grip should be tested at each orientation the part experiences.

### Sensing

| Sensor | Function |
| --- | --- |
| Magnetic sensors in body slots | Open and closed end positions of the piston |
| Adjustable-position sensor | Part-present window when the piston stops mid-stroke |
| Analog position sensor | Piston position converted to diameter for part-size verification |
| Pressure switch | Confirms grip pressure |

Piston position converts to gripped diameter through the mechanism's geometry. For a wedge drive with plunger travel $x_p$ and half-angle $\alpha$, radial jaw travel is:

$$s_j = x_p \tan\alpha$$

so gripped diameter is:

$$D = D_{open} - 2\,x_p\tan\alpha$$

```python
import math

def diameter_from_plunger(x_p_mm, alpha_deg, d_open_mm):
    """Gripped diameter from plunger travel for an ideal wedge drive."""
    return d_open_mm - 2.0 * x_p_mm * math.tan(math.radians(alpha_deg))

def classify_grip(x_p_mm, alpha_deg, d_open_mm, nominal_mm, tol_mm, x_closed_mm):
    if x_p_mm >= x_closed_mm - 0.1:
        return "EMPTY_GRIP"          # plunger reached full closure with no part
    d = diameter_from_plunger(x_p_mm, alpha_deg, d_open_mm)
    return "OK" if abs(d - nominal_mm) <= tol_mm else "OUT_OF_TOLERANCE"

print(classify_grip(6.0, 20.0, 40.0, 35.6, 0.5, 12.0))
print(classify_grip(11.95, 20.0, 40.0, 35.6, 0.5, 12.0))
print(classify_grip(3.0, 20.0, 40.0, 35.6, 0.5, 12.0))
```

**Output**

```plaintext
OK
EMPTY_GRIP
OUT_OF_TOLERANCE
```

At 6 mm plunger travel the ideal model gives $40 - 2 \times 6 \times 0.364 = 35.6$ mm, matching the nominal. The model ignores backlash and deflection, so acceptance windows should be calibrated with reference parts.

### Application Guidelines

| Application | Recommended features |
| --- | --- |
| Machine tending (shafts, round blanks) | Heavy-duty three-jaw, hardened or machined-in-place fingers, spring-retained fail-safe |
| Loading into chucks and collets | High centering accuracy, short stiff fingers, compliance or floating mount for insertion |
| Bottle, vial, and container handling | Soft pads, V or arc fingers, reduced pressure, sealed variants |
| Insertion of pins and bearings | Concentric grip, chamfered fingers, RCC or floating tool mount |
| Spherical or irregular round objects | Arc-profile fingers or adaptive pads |
| Internal bore gripping | Outward fingers, force limiting for thin walls |
| Cleanroom or food | Sealed body, washdown materials, filtered exhaust |
| High-speed pick and place | Short stroke, light fingers, meter-out tuning, valve near the gripper |

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Part off-center in the grip | Guide wear, drive backlash, fingers not identical, part out of round | Measure jaw play; verify finger sets; measure part form |
| Weak grip | Low pressure at the port, regulator droop, worn seals, finger length beyond rating | Measure pressure while cycling; leak test; compare finger length with derating curve |
| Part rotates or slips in the grip | Low friction, torque above budget, wrong pad material | Increase friction with pads or V geometry; check load calculation |
| Fingers close unevenly | Independent-piston design with unequal friction, jaw binding | Clean and lubricate guides; inspect drive |
| Jaw binding or jerky motion | Contamination, side loads, lubrication loss | Clean, relubricate per manual; verify loads |
| Finger loosening | Worn dowels, loose screws | Torque check; replace pins |
| Air leak at exhaust | Piston seal wear | Replace seals |
| Part tilts during grasp | Tilted approach, short finger contact length | Increase finger contact length; improve alignment |
| Drops on air loss | Double-acting design without retention | Add retention valves or choose spring-closed variant |
| Crushed or marked parts | Over-pressure, hard fingers | Regulate pressure; use soft pads |

### Maintenance

1. Inspect finger mounting, dowels, and screws on a schedule.
2. Check jaw play with a dial indicator and compare with manufacturer limits.
3. Lubricate guides and wedge or cam surfaces per the manual.
4. Verify air quality and service filters and drains.
5. Replace pads and seals preventively by cycle count or condition.
6. Re-machine or replace soft jaws when wear affects concentricity.
7. Log cycle count against rated service life, remembering that the rating conditions (load, finger length, speed, contamination) differ from real use.

### Selection Checklist

1. Define part diameter range, form, mass, gripped feature, surface, and required concentricity.
2. Compute worst-case load (axial, torque, acceleration, emergency stop) and required radial force per jaw with a safety factor and a validated friction coefficient.
3. Compute required per-jaw stroke including tolerance, clearance, and clamp reserve.
4. Choose external or internal grip and the number of jaws (three for round parts).
5. Design fingers (length, profile, material, machine-in-place if concentricity demands) and compute deflection.
6. Select gripper size from vendor force charts at the working pressure and actual finger length.
7. Verify moments and forces per jaw with the vendor interaction method, including worst-case load distribution.
8. Define fail-safe behavior and verify retained force in each orientation.
9. Specify air supply, valves, flow control, and tubing near the gripper.
10. Add sensing for end positions and, where needed, analog position or pressure feedback.
11. Verify tool mass against the robot payload and the cycle-time target.
12. Validate with parts at diameter extremes, worst-case trajectories, and air-loss tests.

### Conclusion

Three-finger and centric grippers use symmetric, mechanically coupled jaws to place the axis of a round part on the gripper axis for any diameter in range, with three contacts giving a determinate, stable grasp. Performance follows from piston area and pressure, the transmission ratio of the wedge, cam, or scroll mechanism, and finger design, while centering accuracy depends on guide clearance, backlash, and finger tolerances. Correct selection accounts for per-jaw stroke, finger-length derating, moment loads with worst-case distribution, fail-safe behavior, and air-supply quality. Ratings differ across manufacturers, so results should be confirmed with vendor data and testing.

**Related Topics**

- Parallel grippers and two-jaw centering mechanisms
- Angular and radial grippers
- Wedge-plunger, cam, and scroll drive mechanisms
- Soft jaws and machine-in-place finger fabrication
- Concentricity and centering accuracy measurement
- Internal (bore) gripping and thin-walled part handling
- Floating mounts and remote center compliance for insertion tasks
- Pilot-operated check valves and fail-safe pneumatic circuits
- Electric three-finger and adaptive multi-finger grippers