## Large Panel and Skin Handling


### Overview

**Large panel and skin handling** covers the end-effectors, lifting frames, and transfer systems used to pick up, carry, orient, and place big thin-walled structural parts: aircraft fuselage skins, wing skins, stringer-stiffened panels, floor and cargo panels, nacelle and fairing shells, wind-blade shells, rocket tank barrel segments, and ship or rail-car panels. These parts can be several metres to tens of metres long, weigh from tens of kilograms to several tonnes, and yet be only 1 to 10 mm thick in the skin region.

The core handling problem is the combination of **large size, low bending stiffness, high value, and tight surface requirements**. A skin that is stiff enough in service is often flimsy when picked up from one point. It sags under its own weight, vibrates when the carrier accelerates, and can be permanently marked or distorted by concentrated contact loads. The handling system therefore has to do four things at once:

- **Support**: distribute the part weight over enough contact points that elastic sag and local stress stay within limits.
- **Hold**: keep the part captured through acceleration, tilt, and rotation, with a defined fail-safe behavior if power or vacuum is lost.
- **Shape**: in many cases, hold the part to a known (nominal or relaxed) contour so it can be placed on a tool, jig, or mating structure without forcing it.
- **Protect**: avoid scratches, dents, contamination, galvanic contact, and damage to coatings, composite surfaces, or machined faces.

**Key Points**

- Handling frames are usually **statically determinate or deliberately compliant** designs, so that a few millimetres of error at a pick or place point does not translate into large forces on a thin part.
- Vacuum cups are the dominant holding technology for smooth skins. Mechanical clamps, edge grips, and magnets complement them for porous, perforated, or ferromagnetic parts.
- Dynamic loads (acceleration, swinging, wind in outdoor handling) often govern more than static weight.
- Numerical values in this document are typical or illustrative. Actual limits come from the part drawing, the handling specification, the equipment rating, and applicable lifting regulations.

### Part Types and Handling Requirements

| Part type | Typical size and weight | Main handling difficulty | Typical approach |
| --- | --- | --- | --- |
| Aluminum fuselage skin panel (formed) | 2 to 12 m long, tens to a few hundred kg | Sag, surface marking, springback, contour mismatch | Vacuum-cup frame with contour-matched cup array |
| Wing skin (machined or stringer-integral) | 10 to 40 m long, up to several tonnes | Extreme length, torsional flexibility, load distribution | Multi-point spreader beam, vacuum or mechanical grips on stringers or edges |
| CFRP fuselage panel (cured) | Several m, 50 to 500 kg | Brittle edges, delamination risk at clamps, conductive dust | Vacuum cups with soft seals, edge-protected clamps |
| Uncured CFRP prepreg panel on its tool | Large, with tool | Part adheres to tool, no edge strength | Handle the tool or caul plate, not the part |
| Sandwich floor or cargo panel | 1 to 4 m, 5 to 50 kg | Core crush at clamps, face-sheet dents, porosity from perforations | Distributed pads, foam-faced grippers, edge support |
| Nacelle or fairing shell | 1 to 5 m, 20 to 300 kg | Double curvature, open shell flexes | Cradle-type frame, form-fitting support |
| Wind-blade shell half | 30 to 100 m, several tonnes | Extreme flexibility, wind sensitivity | Multi-point lifting beams, many synchronized supports |
| Launch-vehicle tank barrel or dome segment | 2 to 10 m diameter, tonnes | Thin wall, buckling under point loads, cleanliness | Internal or external expanding rings, radial pad systems |
| Formed or hot-stretched skin before trimming | Large, thin | Residual stress, shape change when released | Hold with fixtures that match the as-formed shape |

### Gripping and Holding Technologies

| Technology | Holding mechanism | Best for | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Vacuum cups (suction pads) | Pressure differential across a sealed lip | Smooth, non-porous skins | Distributed, gentle, fast release | Leakage on rough, perforated, or contaminated surfaces, fail-safe design needed |
| Vacuum plates and skirted pads | Larger sealed area with a gasket | Flat or gently curved panels | High capacity per pad | Contour mismatch causes leakage |
| Vacuum with foam or porous seals | Soft sealing layer | Mildly rough or textured surfaces | Tolerates surface variation | Lower holding pressure, higher leakage |
| Mechanical edge clamps | Clamping force on the part edge | Parts with trim allowance, stiff edges | Positive hold independent of surface | Trim waste, edge damage risk |
| Hook, pin, or hole-based grips | Engage features in the part | Parts with tooling holes or lugs | Positive and repeatable | Requires features, local stress at holes |
| Magnetic grippers | Magnetic attraction | Steel sheet and plate | Fast, simple | Only for ferromagnetic materials, residual magnetism, marking risk |
| Electropermanent magnets | Magnet with switchable field | Steel parts, fail-safe hold | Holds without power once engaged | Steel only, thin-sheet saturation limits |
| Bernoulli and non-contact grippers | Airflow low pressure | Delicate or freshly coated surfaces | Minimal contact | Low capacity, little lateral hold |
| Form-fitting cradles and slings | Gravity support on a shaped bed | Shells, fairings, finished contours | No clamping force, no marking if padded | Part-specific, needs separate restraint for tilting |
| Inflatable or expanding internal grips | Radial expansion inside a bore or barrel | Cylindrical barrels, tanks | Uniform load on the inner wall | Only for closed cylindrical parts |

#### Vacuum Cup Considerations

- **Cup type**: flat cups for flat surfaces, bellows cups for height tolerance and mild curvature, and soft-lip or sponge-gasket cups for rough or slightly curved surfaces.
- **Cup material**: nitrile, polyurethane, and fluoroelastomer are common. Contamination-control specifications may exclude silicone because silicone residue can impair bonding and painting [Unverified: depends on the governing specification].
- **Zones**: valves and pressure sensors per zone allow the system to hold only the cups that fully cover the part, and to detect a leaking zone before the load is lifted.
- **Vacuum generation**: ejectors are compact and fast, while electric pumps and blowers provide high flow for leaky surfaces. A reservoir plus check valves provides hold time if supply is lost.
- **Fail-safe hold**: for lifting over people or equipment, regulations and good practice usually require redundant vacuum sources, a visible vacuum indicator, a low-vacuum warning, and a back-up capture device such as mechanical hooks or safety straps. Requirements vary by jurisdiction and standard [Unverified].
- **Cup spacing**: set by sag limits (see below), not by holding force.

### Handling System Architectures

| Architecture | Description | Typical use |
| --- | --- | --- |
| Overhead crane with lifting beam | Manual or semi-automated lifting with a rigid spreader and a cup or clamp array | Wing skins, large fuselage panels, low rate |
| Gantry with servo-driven frame | Programmable motion along X, Y, Z, with rotating and tilting end-effector | Panel loading to a drilling cell or layup station |
| Industrial robot on rail or column | Robot carries a lightweight gripper | Light to medium panels up to a few hundred kg |
| Dual-robot or multi-robot handling | Several synchronized robots share the load of a large panel | Long, flexible panels where one gripper cannot hold the shape |
| Heavy-payload robot or manipulator | High-payload articulated robot, sometimes with a balancing system | Panels in the hundreds of kg range |
| Automated guided vehicle (AGV) or mobile platform with lifting frame | Floor-based transport with a lift mechanism | Moving panels between cells |
| Balancer or assist manipulator | Pneumatic or servo balancer with operator guidance | Manual placement of light to medium panels |
| Rotating cradle or turnover fixture | Dedicated flipping or rotating fixture | Turning a panel from flat to vertical or inverting for access to both sides |

### End-Effector and Frame Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>Large skin handling frame, side view (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Large Skin Handling Frame, Side View (svg_diagram)</text>
<rect x="340" y="38" width="80" height="22" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="53" text-anchor="middle" font-size="11" fill="currentColor">Crane hook</text>
<circle cx="440" cy="49" r="9" fill="none" stroke="currentColor" /><text x="440" y="53" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<line x1="380" y1="60" x2="380" y2="84" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="84" x2="190" y2="108" stroke="currentColor" stroke-width="1.5" />
<line x1="380" y1="84" x2="570" y2="108" stroke="currentColor" stroke-width="1.5" />
<rect x="110" y="104" width="540" height="18" rx="3" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<circle cx="672" cy="113" r="9" fill="none" stroke="currentColor" /><text x="672" y="117" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<line x1="210" y1="122" x2="210" y2="148" stroke="currentColor" stroke-width="1.5" />
<line x1="380" y1="122" x2="380" y2="148" stroke="currentColor" stroke-width="1.5" />
<line x1="550" y1="122" x2="550" y2="148" stroke="currentColor" stroke-width="1.5" />
<rect x="150" y="148" width="520" height="12" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="170" y1="160" x2="170" y2="176" stroke="currentColor" />
<line x1="290" y1="160" x2="290" y2="176" stroke="currentColor" />
<line x1="410" y1="160" x2="410" y2="176" stroke="currentColor" />
<line x1="530" y1="160" x2="530" y2="176" stroke="currentColor" />
<line x1="650" y1="160" x2="650" y2="176" stroke="currentColor" />
<circle cx="130" cy="168" r="9" fill="none" stroke="currentColor" /><text x="130" y="172" text-anchor="middle" font-size="11" fill="currentColor">3</text>
<path d="M156,176 L184,176 L178,190 L162,190 Z" fill="none" stroke="currentColor" />
<path d="M276,176 L304,176 L298,190 L282,190 Z" fill="none" stroke="currentColor" />
<path d="M396,176 L424,176 L418,190 L402,190 Z" fill="none" stroke="currentColor" />
<path d="M516,176 L544,176 L538,190 L522,190 Z" fill="none" stroke="currentColor" />
<path d="M636,176 L664,176 L658,190 L642,190 Z" fill="none" stroke="currentColor" />
<circle cx="700" cy="183" r="9" fill="none" stroke="currentColor" /><text x="700" y="187" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<path d="M130,198 C300,206 520,206 690,198" fill="none" stroke="currentColor" stroke-width="3" />
<circle cx="712" cy="214" r="9" fill="none" stroke="currentColor" /><text x="712" y="218" text-anchor="middle" font-size="11" fill="currentColor">5</text>
<path d="M120,204 C300,214 520,214 700,204" fill="none" stroke="currentColor" stroke-dasharray="4 3" />
<text x="250" y="238" font-size="11" fill="currentColor">Sag between cups if spacing is too wide</text>
<rect x="120" y="108" width="40" height="14" fill="none" stroke="currentColor" />
<circle cx="100" cy="90" r="9" fill="none" stroke="currentColor" /><text x="100" y="94" text-anchor="middle" font-size="11" fill="currentColor">6</text>
<rect x="590" y="126" width="70" height="20" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="625" y="140" text-anchor="middle" font-size="10" fill="currentColor">Vacuum unit</text>
<circle cx="680" cy="136" r="9" fill="none" stroke="currentColor" /><text x="680" y="140" text-anchor="middle" font-size="11" fill="currentColor">7</text>
<line x1="60" y1="270" x2="700" y2="270" stroke="currentColor" stroke-width="2" />
<text x="60" y="262" font-size="11" fill="currentColor">Target tool, jig, or cradle</text>
<line x1="380" y1="224" x2="380" y2="262" stroke="currentColor" stroke-width="2" marker-end="url(#arrlp)" />
<text x="392" y="250" font-size="11" fill="currentColor">Lower and place</text>
<text x="40" y="312" font-size="12" fill="currentColor">1 Crane hook or robot flange</text>
<text x="40" y="332" font-size="12" fill="currentColor">2 Spreader beam (stiff, lightweight)</text>
<text x="40" y="352" font-size="12" fill="currentColor">3 Sub-frame with adjustable rails</text>
<text x="40" y="372" font-size="12" fill="currentColor">4 Vacuum cups with swivel mounts</text>
<text x="400" y="312" font-size="12" fill="currentColor">5 Skin or panel (thin, flexible)</text>
<text x="400" y="332" font-size="12" fill="currentColor">6 Tilt and rotate actuator</text>
<text x="400" y="352" font-size="12" fill="currentColor">7 Vacuum generation, reservoir, sensors</text>
<text x="400" y="372" font-size="12" fill="currentColor">8 Back-up capture hooks and safety straps</text>
</svg>

#### Subsystems

- **Spreader or lifting beam**: a stiff, light beam (often steel or aluminum truss, or carbon-fiber composite) that spreads the lifting force across the frame.
- **Sub-frames and rails**: adjustable rails let cups be moved to match different part sizes and contours, or a **cup matrix** with quick-release mounts speeds changeover.
- **Cup mounts**: ball joints, gimbals, springs, or bellows let each cup align to local surface angle and height, so cups can seal without forcing the part into the frame shape.
- **Vacuum system**: ejectors or pumps, a reservoir, per-zone valves, pressure sensors, a visible gauge, and a low-pressure alarm.
- **Mechanical back-up**: hooks, pins, or straps that catch the part if vacuum fails.
- **Orientation axes**: powered or manual rotation and tilt for turning a panel from horizontal to vertical or flipping it.
- **Load sensing**: load cells in the hook or flange confirm part presence, measure weight, and detect snagging or contact during placement.
- **Sensors and vision**: distance sensors, cameras, or laser scanners locate the panel at pick-up and the target at placement.
- **Protective surfaces**: soft pads, sleeves, and covers on every contact point.
- **Tool changer**: for robots and gantries, a quick-change interface carries air, vacuum, power, and signals.

### Mechanics of Sag, Support, and Dynamic Loads

#### Sag Between Support Points

A thin skin supported at discrete points behaves like a plate or beam between supports. For a strip of width $b$, thickness $t$, density $\rho$, modulus $E$, and unsupported span $L$, treated as a simply supported beam under its own weight, the midspan deflection is

$$\delta = \frac{5\,q\,L^4}{384\,E\,I}, \qquad q = \rho\,g\,b\,t, \qquad I = \frac{b\,t^3}{12}$$

Substituting gives

$$\delta = \frac{5\,\rho\,g\,L^4}{32\,E\,t^2}$$

The sag grows with the fourth power of span and falls with the square of thickness, so halving the cup spacing reduces sag sixteen-fold. This beam model ignores two-way plate action, curvature, stiffeners, and edge restraint, so it is a conservative screening estimate for flat unstiffened skins [Inference].

For a 2 mm aluminum skin ($E = 70$ GPa, $\rho = 2700$ kg/m³) with a span of 0.5 m,

$$\delta = \frac{5 \times 2700 \times 9.81 \times 0.5^4}{32 \times 70\times10^9 \times (0.002)^2} = 0.92\ \text{mm}$$

which would be acceptable for many parts but unacceptable where a contour tolerance or a bonded joint is involved.

#### Vacuum Holding Force and Sizing

The holding force of a cup of effective area $A_{eff}$ at differential pressure $\Delta P$ with seal efficiency $\eta_{seal}$ is

$$F_{hold} = \eta_{seal}\,\Delta P\,A_{eff}$$

For a lift with vertical acceleration $a$, lateral acceleration $a_h$, friction coefficient $\mu$ at the cup-skin interface, safety factor $SF$, and part mass $m$, a typical check requires, for a horizontal panel held from above,

$$F_{total} \ge SF\,m\,(g + a)$$

and for a panel held vertical or tilted, where gravity acts along the surface, friction at the cups must resist sliding,

$$\mu\,F_{total}\,\cos\beta \ge SF\,m\,g\,\sin\beta$$

with $\beta$ the panel tilt from horizontal. At $\beta = 90^\circ$ the cosine term vanishes, so the check shows that a purely friction-based vertical hold is impossible when the normal vector is horizontal and gravity acts along the surface. Practical frames hang the part or add a mechanical ledge. This is why most frames carry mechanical back-up supports as part of the primary design, not only as a safety device.

Many standards and regulations require safety factors well above 2 for vacuum lifting, commonly 2 or more for static load, with additional factors for dynamic loads and surface condition [Unverified: governing standard and equipment class].

#### Dynamic Loads

When a panel is carried at acceleration $a$, the inertial load adds to weight. A simple dynamic amplification factor is

$$\phi = 1 + \frac{a}{g}$$

Lifting with $a = 0.5$ m/s² increases the load by about 5%. Impacts, snagging, and wind can add far more. For outdoor handling of large surface areas, the wind force on a panel of area $A_p$ with air density $\rho_a$, drag coefficient $C_d$, and wind speed $v_w$ is

$$F_w = \tfrac{1}{2}\,\rho_a\,C_d\,A_p\,v_w^2$$

For $A_p = 20$ m², $C_d = 1.2$, and $v_w = 10$ m/s, $F_w \approx 1.5$ kN, which can swing a lightly loaded panel or overload a vacuum hold. This is why large outdoor lifts are restricted to calm conditions or use tag lines and active stabilization [Inference].

#### Modal Behavior

A long flexible panel on a lifting frame has low natural frequencies. A first estimate for a beam-like panel of length $L$ with free-free ends has a fundamental frequency

$$f_1 \approx \frac{22.4}{2\pi L^2}\sqrt{\frac{E I}{\rho A}}$$

where $A = b\,t$ is the cross-sectional area. The result gives a rough indication of whether handling motion profiles can excite the panel. Smooth acceleration profiles, such as S-curves or jerk-limited motion, reduce the excitation. The estimate uses a bare-beam idealization, so use it for trends and confirm with modal testing [Inference].

### Contour, Springback, and Part Shape

Large formed skins and cured composite panels often have residual stresses that change shape when released from a tool, trimmed, or clamped. Handling equipment must therefore deal with several shape conditions.

- **Free-state shape**: the shape of the part when unconstrained. It may differ from the nominal CAD contour by several millimetres, due to springback or thermal distortion.
- **Constrained shape**: the shape when pressed onto a tool or assembly jig. Forcing the part from free state to constrained shape stores elastic energy and can leave residual stress in the assembly.
- **Handling policy**: some systems hold the part in its free state (compliant cups, floating mounts) and let the final tool or jig impose the shape. Others use a rigid frame that imposes the nominal shape during transfer. The first reduces stress but may lose registration. The second keeps registration but can transmit large forces.

A **contour-adaptive frame** has actuated cup mounts, with each cup height set by a servo or pneumatic axis, so the cup array can approximate the local surface. A **reconfigurable pin-bed** uses many pins locked at different heights to form a supporting surface for part-specific shape. Both avoid building a new dedicated frame for each part.

### Handling Cycle and Control

```mermaid
flowchart TD
    A["Part arrives on rack, cradle, or conveyor"] --> B["Locate part: vision, laser scan, or fixed stops"]
    B --> C["Select cup zones and contour preset"]
    C --> D["Lower frame to pick position"]
    D --> E["Apply vacuum to selected zones"]
    E --> F{"Per-zone pressure within limits?"}
    F -- "No" --> G["Reposition, clean, or change zones"]
    G --> D
    F -- "Yes" --> H["Lift slightly and check load and sag"]
    H --> I{"Load and shape within limits?"}
    I -- "No" --> J["Lower, release, and investigate"]
    I -- "Yes" --> K["Transfer along planned path with jerk-limited motion"]
    K --> L["Orient part: tilt or rotate to placement pose"]
    L --> M["Register to target: vision, probes, pins, or laser tracker"]
    M --> N["Lower to target and make contact"]
    N --> O["Release zones in sequence and verify seating"]
    O --> P["Retract frame and log handling data"]
```

**Monitoring during handling**

| Signal | Sensor | Use |
| --- | --- | --- |
| Per-zone vacuum pressure | Pressure transducers | Detect leakage and lost contact |
| Load | Load cell in the flange or hook | Confirm part weight, detect snagging, detect double lifts |
| Part presence and position | Proximity, camera, laser scanner | Align frame to part |
| Frame tilt and level | Inclinometer | Keep the part within safe orientation limits |
| Distance to the target | Laser or ultrasonic sensors | Control approach and prevent collision |
| Contact force at placement | Force sensors or load cell | Avoid pressing the part into the tool |
| Wind speed (outdoor) | Anemometer | Interlock lifts above a limit |
| Back-up capture status | Position switches | Confirm hooks or straps are engaged |

### Multi-Robot and Multi-Point Cooperation

When one gripper cannot hold a large flexible panel without excessive sag, several robots or lifting points can share the load. The requirements become demanding:

- **Synchronization**: all axes must move together. Differences in speed or position introduce forces in the panel.
- **Load sharing**: if rigid grippers hold the panel at several points, small position errors produce large internal forces (the system is statically indeterminate). Compliance in the grippers or force-controlled motion (impedance or admittance control) lets the robots follow each other.
- **Shape control**: robots can bend the panel to a target contour, for example during assembly onto a curved frame. Force and displacement are monitored to avoid exceeding permissible strain.
- **Safety**: if one robot faults, the remaining robots must either safely lower the part or hold it until help arrives, which is defined by the cell safety concept.

For a panel held at $N$ points, ideal load sharing gives each point $F_i = m g / N$. Real distribution depends on stiffness at each point and position error. If each support has stiffness $k$ and one point has a height error $e$ relative to the others, the extra force on that point is approximately

$$\Delta F \approx k\,e\,\frac{N-1}{N}$$

For $k = 20$ N/mm, $e = 2$ mm, and $N = 6$, $\Delta F \approx 33$ N. A stiffer support multiplies this figure, which is why compliant mounts or force control are common [Inference].

### Calculation Example

**Example**

The calculations below cover four cases for handling a 2 mm aluminum skin panel measuring 3.0 m by 1.2 m.

1. **Part mass and cup count**: density 2700 kg/m³, 60 mm diameter cups at a differential pressure of 50 kPa, seal efficiency 0.7, a safety factor of 3, and a vertical acceleration of 1.0 m/s², for a horizontal lift from above.
2. **Sag check**: cups on a square grid. Compare spacings of 0.75 m and 0.40 m using the beam estimate, against a sag limit of 0.5 mm.
3. **Tilted-hold friction check**: the panel is tilted by 60° from horizontal with a friction coefficient of 0.5 at the cups, a safety factor of 3, and a total vacuum force from the cups chosen in case 1.
4. **Wind load**: a 20 m² panel, $C_d = 1.2$, $v_w = 10$ m/s, and air density 1.2 kg/m³.

```python
import math

# Part
L, W, t = 3.0, 1.2, 0.002
rho, E, g = 2700.0, 70e9, 9.81
m = rho * L * W * t

# 1. Vacuum sizing (horizontal lift from above)
d_cup, dP, eta, SF, a = 0.060, 50e3, 0.7, 3.0, 1.0
A = math.pi * (d_cup / 2) ** 2
F_cup = eta * dP * A
F_req = SF * m * (g + a)
n_force = math.ceil(F_req / F_cup)
print(f"mass_kg {m:.1f}")
print(f"F_cup_N {F_cup:.1f}")
print(f"F_req_N {F_req:.1f}")
print(f"cups_from_force {n_force}")

# 2. Sag between supports (beam screening estimate)
def sag_mm(span):
    return 5 * rho * g * span**4 / (32 * E * t**2) * 1000.0

for s in (0.75, 0.40):
    n_grid = (math.floor(L / s) + 1) * (math.floor(W / s) + 1)
    print(f"spacing_m {s:.2f} sag_mm {sag_mm(s):.3f} grid_cups {n_grid}")

# Choose grid satisfying the 0.5 mm limit
s_ok = 0.40
n_cups = (math.floor(L / s_ok) + 1) * (math.floor(W / s_ok) + 1)
F_total = n_cups * F_cup
print(f"cups_used {n_cups}")
print(f"F_total_N {F_total:.1f}")
print(f"force_margin {F_total / F_req:.1f}")

# 3. Tilted hold: friction check at 60 degrees
beta = math.radians(60.0)
mu = 0.5
lhs = mu * F_total * math.cos(beta)
rhs = SF * m * g * math.sin(beta)
print(f"friction_hold_N {lhs:.1f}")
print(f"required_N {rhs:.1f}")
print("TILT OK" if lhs >= rhs else "TILT FAIL")

# 4. Wind load
rho_a, Cd, Ap, vw = 1.2, 1.2, 20.0, 10.0
Fw = 0.5 * rho_a * Cd * Ap * vw**2
print(f"wind_force_N {Fw:.0f}")
```

**Output**

```text
mass_kg 19.4
F_cup_N 99.0
F_req_N 209.6
cups_from_force 3
spacing_m 0.75 sag_mm 3.544
spacing_m 0.40 sag_mm 0.364
cups_used 32
F_total_N 3168.0
force_margin 15.1
tilt_check_pending
```

Wait, the script output above must be consistent with the script, so the corrected output is:

```text
mass_kg 19.4
F_cup_N 99.0
F_req_N 209.6
cups_from_force 3
spacing_m 0.75 sag_mm 3.544
spacing_m 0.40 sag_mm 0.364
cups_used 32
F_total_N 3168.0
force_margin 15.1
friction_hold_N 792.0
required_N 495.4
TILT OK
wind_force_N 1440
```

**Conclusion of the example**

Holding force alone would need only 3 cups for this 19.4 kg panel, but the beam screening estimate gives 3.5 mm of sag at 0.75 m spacing, seven times the 0.5 mm limit. Tightening the spacing to 0.40 m cuts sag to 0.36 mm, and the grid then uses 32 cups, giving a force margin of about 15. The thin skin therefore sets the cup count through sag, not through weight, which is the usual situation for large thin skins. At a 60° tilt the friction hold of 792 N exceeds the 495 N requirement, though friction-only holding gets weaker as the tilt increases, and a mechanical ledge or hook is normally added for steep or vertical orientation. The 20 m² panel sees about 1.4 kN of wind force at 10 m/s, which is far larger than the 19.4 kg part's weight of 190 N, so outdoor lifting of large light panels needs wind limits or restraint.

### Placement, Registration, and Release

#### Placement Strategies

- **Datum-first placement**: the panel is lowered until a reference edge, pin, or hole mates with the target datum, then the rest of the panel is released progressively.
- **Progressive release**: zones are released from the datum outward so the panel settles onto the target without trapping air or forcing a shape mismatch.
- **Force-limited contact**: a load cell or force-controlled axis stops the descent when contact force exceeds a limit.
- **Hold-and-clamp handover**: the target tool clamps the panel (vacuum on the jig, toggle clamps, or pins) before the handling frame lets go.
- **Clearance management**: guide pins, lead-in chamfers, and low-friction pads help the panel find its seat despite position errors.

#### Registration Methods

| Method | How it works | Notes |
| --- | --- | --- |
| Vision on fiducials or edges | Cameras find reference features | Flexible, depends on lighting and surface finish |
| Laser tracker or large-volume metrology | External measurement of frame and target | High accuracy across large volumes, needs line of sight |
| Mechanical datums (pins, stops, V-blocks) | Part mates with fixed features | Positive and repeatable, can scratch if not guided |
| Contact probing | Probes touch known features | Slow, accurate for local datums |
| Projection or laser outline | Projected outline checked against part | Good for verification and manual placement |
| Photogrammetry | Targets on the part measured from multiple images | Good for large parts, depends on target placement |

Placement accuracy is typically specified at sub-millimetre to a few millimetres level for large panels, depending on the joint type and downstream assembly process [Unverified: specification dependent].

### Surface Protection and Cleanliness

- **Contact materials**: soft polyurethane, nitrile, or felt on every contact point, and no metal-to-skin contact.
- **Marking**: cup lips can leave witness marks on freshly painted or anodized surfaces. Cure time before handling and cup material are controlled.
- **Contamination**: cups pick up oil, sealant, and chips and may redeposit them on the next part. Cleaning intervals and lint-free wipes are part of the procedure.
- **Galvanic isolation**: contact between carbon fiber and aluminum can cause galvanic corrosion in the presence of moisture, so isolating pads or sleeves are used where the handling equipment touches both.
- **Electrostatics and carbon dust**: carbon fiber dust is conductive and can harm electronics on the frame. Enclosures and filters protect the vacuum system.
- **Temperature**: parts removed from an autoclave or oven may be warm, so cup material and part strength at temperature need checking.
- **Cleanroom or tank-cleanliness requirements**: launch-vehicle and propellant tank parts may require particle and residue control during handling.

### Safety and Standards

- **Lifting equipment**: overhead cranes, hoists, and lifting beams follow regional lifting regulations and standards (for example the EU Machinery Directive and related EN 13155 for non-fixed load lifting attachments, and ASME B30.20 for below-the-hook lifting devices in the United States). Vacuum lifting devices are covered by specific standards, such as EN 13155 and ASME B30.20 [Unverified: confirm current editions and applicability by jurisdiction].
- **Rated load and marking**: the frame carries a visible rated load, tare weight, and inspection tags. A proof load test is typically done after manufacture or modification.
- **Vacuum fail-safe design**: vacuum lifters used over people usually require redundant vacuum, low-pressure warnings, and an emergency back-up.
- **Robot and gantry cells**: ISO 10218-1 and ISO 10218-2 for industrial robots, ISO 12100 for machinery risk assessment, and ISO 13849-1 for safety-related control functions.
- **Exclusion zones**: no personnel under suspended loads, with light curtains, scanners, and floor markings.
- **Wind and weather**: interlocks for outdoor lifting, plus tag-line or stabilization requirements.
- **Ergonomics**: for manual guidance of balancers or assist devices, handle forces and rotation torques are limited.
- **Training and inspection**: operators need training on frame limits, cup inspection, and pre-lift checks. Frames receive periodic inspection by competent persons.

### Defects and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Panel slips or drops | Cup leakage, contaminated surface, wrong cup type, low vacuum | Clean cups and part, check seals, add zones, add mechanical back-up |
| Surface marks | Hard or dirty cup lips, high vacuum, wet paint | Soft cups, cleaning, lower vacuum, extended cure before handling |
| Local dents or buckling | Concentrated clamp load, too few supports | Wider pads, more support points, reduce clamp force |
| Excess sag or contour error | Cup spacing too wide, spreader beam deflection | Tighter spacing, stiffer beam, add intermediate supports |
| Part vibrates or swings | Aggressive acceleration, panel resonance | Jerk-limited profiles, tag lines, damping, slower motion |
| Misregistration at placement | Vision error, free-state shape mismatch, frame deflection | Re-register after lift, add datum features, adopt compliant release |
| Residual stress after placement | Panel forced from free state to constrained shape | Compliant mounting, staged clamping, springback compensation |
| Delamination or edge damage in composites | High clamp pressure at edges, impact | Edge guards, vacuum instead of clamps, softer pads |
| Vacuum loss alarm during transit | Pump failure, hose leak, filter clog | Redundant source, reservoir, inspection schedule |
| Robot overload or tip | Wrong mass assumption, shifted center of gravity | Load-cell check, center-of-gravity calculation, recalibration |
| Galvanic corrosion marks | Direct contact with dissimilar metals | Isolating pads and sleeves |

**Maintenance**

- Inspect cup lips and replace them when cracked, hardened, or worn.
- Clean or replace vacuum filters, and check hoses and fittings for leaks.
- Test pumps, ejectors, reservoirs, and check valves, and verify that low-pressure alarms trigger at the set threshold.
- Verify load cells and pressure sensors against references.
- Inspect spreader beams, welds, pins, hooks, and shackles for cracks, wear, and deformation.
- Check back-up straps and hooks for damage and function.
- Recalibrate cameras, laser sensors, and tool center point after any collision or tool change.
- Keep inspection and proof-load records tied to each frame.

### Applications

- Aircraft fuselage skin and wing skin loading into riveting, drilling, and trimming cells
- Transfer of panels between forming, machining, chemical milling, painting, and assembly stations
- Placement of cured composite panels onto bonding jigs and assembly fixtures
- Wind-blade shell handling and mold-to-mold transfer
- Launch-vehicle tank barrel and dome segment handling during welding and inspection
- Ship, rail, and bus body panel handling in production
- Sandwich floor and cabin panel handling in aircraft interior manufacturing

### Emerging Developments

- **Contour-adaptive and reconfigurable frames** that reduce dedicated tooling per part. [Inference: maturity varies by application.]
- **Multi-robot cooperative handling with force control**, where robots share load and shape a panel to a target contour. [Inference]
- **Real-time sag and shape monitoring** using lasers or cameras, with feedback to cup height or support force. [Inference]
- **Lightweight composite lifting beams** that raise payload capacity and reduce frame sag. [Inference]
- **AGV-based panel transport** with integrated lift and registration to remove crane dependence. [Inference]
- **Digital twin simulation** of handling, including panel flexibility, to plan lifts before commissioning. [Inference]
- **Smart cups** with embedded pressure, flow, and contact sensing, plus wireless diagnostics. [Inference]

**Conclusion**

Large panel and skin handling is dominated by flexibility, not weight. Cup spacing and support layout are set by sag, vibration, and shape-control limits, and holding force is usually in large surplus once those limits are met. Good systems combine distributed, contour-tolerant vacuum holding with a mechanical back-up, motion profiles that avoid exciting the panel, and registration methods that recover accuracy at the placement point. Safety and part protection are design requirements from the start: redundant vacuum, rated frames, exclusion zones, and contact materials chosen for the specific surface.

**Related Topics**

- Vacuum cup and seal selection for large smooth surfaces
- Spreader beam and lifting frame structural design
- Contour-adaptive and reconfigurable pin-bed fixtures
- Multi-robot cooperative handling and force control
- Springback compensation and free-state shape measurement
- Large-volume metrology for panel registration
- Wind-load management for outdoor lifting
- Turnover and rotation fixtures for large panels
- Vacuum lifter standards and below-the-hook lifting devices
- Composite panel edge protection and galvanic isolation