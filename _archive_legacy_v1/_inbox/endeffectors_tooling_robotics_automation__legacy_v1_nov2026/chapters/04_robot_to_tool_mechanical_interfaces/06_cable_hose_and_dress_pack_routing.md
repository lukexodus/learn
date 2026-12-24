## Cable, hose, and dress pack routing


### Overview

A **dress pack** is the assembly of cables, hoses, protective sleeves, clamps, and connectors that carries power, signals, compressed air, vacuum, and other media from the robot base to the end effector. It must survive millions of bending and twisting cycles while the robot moves through its whole work envelope, and it must do so without snagging, pulling on the tool, or changing the tool's position.

Routing decisions made at the robot-to-tool interface determine:

- **Reliability:** cable and hose fatigue are among the common causes of unplanned stops in robot cells [Inference: the share varies by application].
- **Performance:** a dress pack adds mass, stiffness, and drag that load the wrist and can limit speed or reach.
- **Process quality:** hoses that push or pull on the tool can shift grasp position, and shedding or abrasion can contaminate the process.
- **Maintainability:** quick-change, labeled, and properly protected packs shorten repair time.

**Key Points**

- Fatigue life is governed by **bend radius**, **torsion per unit length**, **cycle count**, and **temperature and chemical exposure**, so each must be checked against the component datasheet.
- A well-routed pack converts joint motion into **bending of a free loop**, not tension, compression, or uncontrolled twist.
- Mixed media (stiff hoses, soft cables) must be able to slide relative to each other inside the sleeve, or the pack buckles and chafes.
- Pressurized hoses push on the tool with a measurable force, so air routing is part of the tool's mechanical design.
- Fewer conductors and hoses give a lighter, more flexible, longer-lasting pack, which is the reason to use fieldbus and valve manifolds at the tool.

### Media Carried by a Dress Pack

| Medium | Typical end-effector use | Routing concern |
| --- | --- | --- |
| Motor power and encoder lines | Servo or electric gripper, rotary axis on the tool | Shielded, continuous-flex rated, limited bend radius |
| 24 V DC supply | Valves, sensors, tool electronics | Voltage drop on long runs, current rating |
| Digital I/O and sensor lines | Presence sensors, valve coils | Many conductors, so use a shared signal module |
| Fieldbus or industrial Ethernet (EtherCAT, PROFINET, EtherNet/IP) | Smart tools, IO-Link master, vision | Shielded twisted pair rated for motion, controlled bend radius |
| IO-Link | Sensors and valve islands on the tool | Fewer wires, standard M12 connectors |
| Camera cable | Vision on the tool | Flex-rated, shield integrity, connector strain relief |
| Compressed air | Pneumatic grippers, ejectors, blow-off, locking | Tube stiffness, pressure thrust, leakage at fittings |
| Vacuum | Suction cups | Collapse resistance, larger bore, kink resistance |
| Coolant or process fluid | Cooled tooling, dispensing, painting | Chemical compatibility, pressure rating |
| Welding cables, shielding gas, wire conduit | Welding tools | Heat and spatter resistance, high current |

### Routing Architectures

#### External Dress Pack

Cables and hoses run **outside** the arm on the upper arm and forearm. They attach at clamps and pass through guide loops. External routing is simple to install and service and is common on small or retrofit installations. The pack is exposed to snagging on fixtures, adjacent robots, and workpieces, and the loop at the wrist swings through the work space.

#### Internal (Hollow-Arm or Hollow-Wrist) Routing

Cables and hoses run **inside** the arm, through hollow joints and the wrist. This protects the pack, reduces swing, and shortens programming and simulation effort. Space is limited by the hollow bore, the number and size of passages is fixed, and replacement usually requires opening the arm.

#### Hybrid Routing

Some media (power, signal) run internally and others (air, vacuum, process fluids) run externally. Many robots provide internal tool power and I/O and leave air or larger hoses to external routing.

#### Collaborative Robots

Collaborative arms usually provide an internal path for tool power and I/O to a flange connector, with limited internal capacity for hoses. Extra cables and air lines are clamped on the outside. For collaborative use, avoid creating pinch or entanglement points and keep loops small, since the safety assessment includes the dress pack as part of the robot and tool system.

#### Linear and Parallel Mechanisms

On gantries and Cartesian axes the pack runs in an **energy chain** (drag chain) or on a festoon system. On SCARA, delta, and similar robots, routing follows the particular kinematics, and rotary unions are often used for the tool axis.

| Criterion | External | Internal | Hybrid |
| --- | --- | --- | --- |
| Snag and collision risk | Higher | Low | Medium |
| Swing envelope | Larger | Minimal | Medium |
| Service access | Easy | Requires opening the arm | Mixed |
| Media capacity | Flexible | Limited by the bore | Good |
| Programming and simulation effort | More (pack must be modeled) | Less | Medium |
| Wear at joints | Visible, replaceable | Hidden, protected | Mixed |
| Cost | Lower | Higher | Medium |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img">
<title>External Dress Pack Routing Along a Six-Axis Robot (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">External Dress Pack Routing Along a Six-Axis Robot (svg_diagram)</text>
<rect x="60" y="250" width="120" height="36" rx="4" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<text x="120" y="273" text-anchor="middle" font-size="12" fill="currentColor">Base</text>
<rect x="98" y="205" width="44" height="45" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<line x1="120" y1="205" x2="300" y2="120" stroke="currentColor" stroke-width="16" stroke-opacity="0.3" stroke-linecap="round" />
<line x1="300" y1="120" x2="500" y2="150" stroke="currentColor" stroke-width="12" stroke-opacity="0.3" stroke-linecap="round" />
<circle cx="120" cy="205" r="9" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="300" cy="120" r="9" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="500" cy="150" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="520" y="140" width="28" height="22" fill="currentColor" fill-opacity="0.25" stroke="currentColor" />
<rect x="552" y="132" width="64" height="40" rx="4" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<text x="584" y="156" text-anchor="middle" font-size="11" fill="currentColor">Gripper</text>
<line x1="562" y1="172" x2="562" y2="196" stroke="currentColor" stroke-width="3" />
<line x1="606" y1="172" x2="606" y2="196" stroke="currentColor" stroke-width="3" />
<path d="M70,250 C50,205 80,170 112,176 L292,96 C318,80 346,92 338,116 L488,132 C516,114 540,126 552,144" fill="none" stroke="currentColor" stroke-width="2.5" stroke-dasharray="7 4" />
<rect x="106" y="170" width="12" height="12" fill="currentColor" />
<rect x="330" y="112" width="12" height="12" fill="currentColor" />
<rect x="482" y="126" width="12" height="12" fill="currentColor" />
<rect x="545" y="140" width="12" height="12" fill="currentColor" />
<rect x="62" y="244" width="12" height="12" fill="currentColor" />
<text x="46" y="240" font-size="13" font-weight="bold" fill="currentColor">A</text>
<text x="304" y="82" font-size="13" font-weight="bold" fill="currentColor">B</text>
<text x="346" y="108" font-size="13" font-weight="bold" fill="currentColor">C</text>
<text x="502" y="112" font-size="13" font-weight="bold" fill="currentColor">D</text>
<text x="552" y="122" font-size="13" font-weight="bold" fill="currentColor">E</text>
<text x="40" y="318" font-size="12" fill="currentColor">A Base clamp: fixed anchor, bend-controlled exit from the base</text>
<text x="40" y="336" font-size="12" fill="currentColor">B Elbow service loop: absorbs slack change at the elbow joint (J3)</text>
<text x="40" y="354" font-size="12" fill="currentColor">C Forearm clamp: fixes the pack on the forearm, leaving a free length to the wrist</text>
<text x="40" y="372" font-size="12" fill="currentColor">D Wrist loop: turns wrist rotation into bending, not twisting; E Tool-side strain relief and connector</text>
</svg>

### Mechanical Requirements at the Wrist and Tool Interface

#### Where the Pack Meets the Interface

The robot-to-tool mechanical interface is normally a flange (for example, the ISO 9409-1 pattern) or a tool changer. The dress pack ends at one of these points:

- **Directly at the tool:** connectors and hose fittings fixed to the tool body, with strain relief.
- **At a tool changer:** pass-through modules for air, power, and signals. The robot-side pack ends at the master half, and the tool-side stub runs from the tool half to the tool.
- **At a rotary union or slip ring:** where the tool rotates continuously.

At the interface:

- Provide **strain relief** that holds the cable jacket or hose, so no pull reaches the connector or fitting.
- Keep **connectors accessible** and oriented so cables leave in the direction of the loop, avoiding sharp bends right at the connector.
- Use **keyed or coded connectors** so tools and ports cannot be cross-connected.
- Leave space for the **tool changer's lock and release motion** without pinching the hoses.
- Consider **tool-side stubs** that are short and stiff enough not to swing, and allow clamping directly on the tool body.

#### Load and Mass

The dress pack acts as an extra load on the arm. Add the linear mass of every element and sleeve:

$$m_{pack} = \sum_i \lambda_i L_i$$

where $\lambda_i$ is the linear mass (kg/m) and $L_i$ the length of element $i$. The part of the pack that hangs beyond the forearm should be considered in the payload and inertia limits given by the robot manufacturer, in addition to tool and workpiece mass. Pack stiffness and drag torque also add to joint load and may slightly change accuracy [Inference: effect size depends on pack design].

#### Pressure Thrust from Hoses

A pressurized hose pushes against its ends and bends. With internal gauge pressure $p$ and inner area $A = \pi d_i^2/4$, the end thrust is:

$$F = p\,A$$

For a hose forming a bend of angle $\phi$, the resultant force trying to straighten it is approximately:

$$F_{bend} \approx 2\,p\,A\,\sin\left(\frac{\phi}{2}\right)$$

A pressure-induced force of tens of newtons on a lightweight tool can shift the part in the grasp or distort position. Reduce it with smaller-bore hoses at the tool, short stubs, and a rigid mounting of the last bend on the tool body.

#### Electrical Considerations

- **Shielding:** use shielded cables for encoder, fieldbus, and servo lines, with a 360° shield termination at the connector or a shield clamp, bonded to the robot and tool chassis.
- **Separation:** keep power and signal lines apart, or use separately shielded cables, to reduce interference.
- **Voltage drop:** for a supply current $I$ and conductor cross-section $A$ over length $L$ (go and return), the drop is:

$$\Delta V = I \cdot \rho\,\frac{2L}{A}$$

with $\rho \approx 0.0175\ \Omega\,\text{mm}^2/\text{m}$ for copper at about 20 °C.

- **Protective earth:** bond metallic tool bodies and the robot through the intended earth conductor.
- **Fewer wires:** an IO-Link master or fieldbus node on the tool, and a valve island on the forearm or tool, reduce conductor and hose count, which makes the pack lighter and more flexible.

### Component Selection

#### Cables

| Property | Why it matters |
| --- | --- |
| Fine-stranded conductors (flexible conductor classes per IEC 60228) | Fatigue life under repeated bending |
| Continuous-flex and torsion rating | Rated cycle count and twist per meter at stated bend radius |
| Jacket material (PUR, TPE) | Abrasion, oil, coolant, and UV resistance |
| Halogen-free and flame-retardant ratings | Plant and building requirements |
| Shield construction (braid, foil, combined) | EMC performance and flex life |
| Temperature range | Hot processes and cold storage |
| Approvals | Regional requirements (for example, UL, CE) |

Robot-rated cables are marked for continuous flexing and torsion. Ordinary fixed-installation cable is not a substitute, and it fails early in a dress pack [Inference: life depends on construction and load].

#### Hoses and Tubing

| Material | Typical use | Notes |
| --- | --- | --- |
| Polyurethane (PU) | Pneumatic lines | Flexible, abrasion-resistant, check hydrolysis and oil compatibility |
| Polyamide (PA) | Pneumatic lines | Stiffer, higher pressure, kink-resistant |
| PTFE and fluoropolymers | Chemicals, high temperature | Stiff, need larger bend radius |
| Reinforced hose | Vacuum, higher pressure, process fluids | Heavier, defined minimum bend radius |
| Convoluted or spiral-reinforced | Vacuum lines | Resist collapse, noisier |

Hose manufacturers state a **minimum bend radius** as an absolute value in millimeters, and this should be used directly.

#### Protective Sleeves and Covers

| Type | Use |
| --- | --- |
| Corrugated conduit (split or closed) | General abrasion protection, easy access when split |
| Textile or braided sleeves | Light protection, flexibility |
| Spiral wrap | Quick bundling and repair |
| Heat- and spatter-resistant covers (silicone, glass fiber, aramid) | Welding and hot processes |
| Smooth, sealed covers | Clean, food, and wash-down environments |
| Hose guards and protectors | Local abrasion points |

The sleeve must be large enough for the elements to **move relative to one another**. A tight sleeve causes buckling and chafing.

#### Supports, Retractors, and Rotary Joints

- **Clamps and strain reliefs** fix the pack at defined anchor points, and should hold the jacket without crushing it.
- **Spring or balancer retractors** take up slack and keep a loop at a controlled position.
- **Energy chains and festoon systems** guide packs on linear axes.
- **Rotary unions and slip rings** carry air, fluids, or electrical signals through a continuously rotating joint, so twisting is not an issue. They have limits on speed, pressure, flow, and leakage, and wear with use.

### Motion Analysis

#### Bending

The **minimum bend radius** $R_{min}$ is normally specified as a multiple $k$ of the element's outer diameter $d$:

$$R_{min} = k\,d$$

For a homogeneous cylinder bent to radius $R$, the outer-fiber strain is approximately:

$$\varepsilon \approx \frac{d}{2R} = \frac{1}{2k}$$

A larger $k$ gives lower strain and longer life. Indicative ratios are below. Use the manufacturer's value where available.

| Installation | Typical $k = R/d$ for cables |
| --- | --- |
| Fixed, no movement | About 4 to 6 |
| Occasional flexing | About 7.5 to 10 |
| Continuous flexing (robot dress pack) | About 10 to 15, or as stated in the datasheet |

[Inference: values vary by cable construction and standard.] In a bundle, the tightest permitted radius is set by the **stiffest or least bend-tolerant element** or by the sleeve, whichever is larger.

#### Joint Slack

If a cable runs at offset $r$ from a joint axis and the joint turns by $\Delta\theta$, the path length changes by:

$$\Delta L = r\,\Delta\theta \quad(\Delta\theta \text{ in radians})$$

A cable on the outside of an elbow is stretched, and one on the inside is compressed. The pack needs a loop that provides at least this much slack, or the cable is pulled tight or buckles. Routing as close to the joint axis as possible minimizes $\Delta L$.

#### Torsion

Cables and hoses tolerate only a limited twist per unit length. For a required rotation $\theta$ between two anchor points and an allowable twist rate $\tau$ (degrees per meter) from the datasheet, the free length must be:

$$L_{free} \ge \frac{\theta}{\tau}$$

Because hoses tolerate little twist, free lengths needed for large wrist rotation become impractical. The usual responses are:

- an **S-loop or spiral wrap** that converts rotation into bending of a long loop
- **limiting wrist rotation** in the program or with axis limits so the pack does not wind up
- **rotary unions** for continuous rotation
- an **internal routing path** where the cables lie near the rotation axis, so twist is small

#### Cycle Life

Estimate yearly cycles for the most heavily moving segment:

$$N_{year} = f_{cyc}\cdot 60 \cdot h_{day}\cdot d_{year}$$

where $f_{cyc}$ is cycles per minute, $h_{day}$ operating hours per day, and $d_{year}$ operating days per year. Compare with the rated cycles for the element under similar bend radius and travel. Rated values are measured under test conditions, so use a safety margin and plan replacement by cycle count rather than waiting for failure [Inference: field life can be shorter or longer than rated].

### Worked Example

The script analyses a dress pack carrying a servo gripper cable, an Ethernet cable, a pneumatic tube, a vacuum hose, and a camera cable. It computes the bundle and sleeve size, minimum bend radius, torsion-limited free length, mass, joint slack, bending strain at different $k$, hose pressure thrust, voltage drop, and cycle life. Element data are illustrative, so use real datasheet values in design.

**Example**

```python
import math

RHO_CU = 0.0175  # ohm*mm^2/m at about 20 C


class Element:
    def __init__(self, name, od_mm, kg_per_m, k_bend, torsion_deg_per_m):
        self.name = name
        self.od_mm = od_mm
        self.kg_per_m = kg_per_m
        self.k_bend = k_bend
        self.torsion = torsion_deg_per_m

    @property
    def r_min_mm(self):
        return self.k_bend * self.od_mm


def bundle_od_mm(elements, packing=0.55):
    area = sum(math.pi / 4 * e.od_mm ** 2 for e in elements)
    return math.sqrt(4 * area / (math.pi * packing))


def analyse(elements, sleeve_k=4.0, sleeve_clearance_mm=6.0, sleeve_kg_per_m=0.12,
            length_m=2.5, twist_deg=180.0):
    d_b = bundle_od_mm(elements)
    d_sleeve = d_b + sleeve_clearance_mm
    r_elem = max(e.r_min_mm for e in elements)
    r_sleeve = sleeve_k * d_sleeve
    r_min = max(r_elem, r_sleeve)
    limiting = min(elements, key=lambda e: e.torsion)
    l_free = twist_deg / limiting.torsion
    kg_m = sum(e.kg_per_m for e in elements) + sleeve_kg_per_m
    return {
        "bundle_od": d_b, "sleeve_od": d_sleeve, "r_elem": r_elem,
        "r_sleeve": r_sleeve, "r_min": r_min, "limiting": limiting,
        "l_free": l_free, "kg_m": kg_m, "mass": kg_m * length_m,
    }


def slack_for_offset(r_offset_mm, delta_theta_deg):
    return r_offset_mm * math.radians(delta_theta_deg)


def outer_fibre_strain(k):
    return 1.0 / (2.0 * k)


def hose_thrust_n(id_mm, p_gauge_bar, bend_deg=0.0):
    area = math.pi / 4 * (id_mm / 1000.0) ** 2
    f_end = p_gauge_bar * 1e5 * area
    f_bend = 2 * f_end * math.sin(math.radians(bend_deg) / 2) if bend_deg else 0.0
    return f_end, f_bend


def voltage_drop_v(current_a, length_m, area_mm2):
    r = RHO_CU * (2 * length_m) / area_mm2
    return current_a * r, r


def cycles_per_year(cycles_per_min, hours_per_day, days_per_year):
    return cycles_per_min * 60 * hours_per_day * days_per_year


pack = [
    Element("Servo gripper power/signal cable", 8.5, 0.085, 10, 180),
    Element("Industrial Ethernet cable",        7.0, 0.060, 12, 360),
    Element("Pneumatic tube PU 8 mm",           8.0, 0.035,  4,  90),
    Element("Vacuum hose 10 mm OD",            10.0, 0.060,  4,  60),
    Element("Camera cable",                     6.0, 0.050, 12, 180),
]
res = analyse(pack, length_m=2.5, twist_deg=180.0)
print(f"Element min bend radius     : {res['r_elem']:.1f} mm")
print(f"Bundle OD / sleeve OD       : {res['bundle_od']:.1f} mm / {res['sleeve_od']:.1f} mm")
print(f"Sleeve min bend radius      : {res['r_sleeve']:.1f} mm")
print(f"Bundle min bend radius      : {res['r_min']:.1f} mm")
print(f"Limiting torsion element    : {res['limiting'].name} ({res['limiting'].torsion:.0f} deg/m)")
print(f"Free length for 180 deg twist: {res['l_free']:.2f} m")
print(f"Linear mass / total (2.5 m) : {res['kg_m']:.3f} kg/m / {res['mass']:.2f} kg")

dl = slack_for_offset(80.0, 200.0)
print(f"Slack for 80 mm offset over 200 deg joint travel: {dl:.1f} mm")

for k in (7.5, 10, 15):
    print(f"k = R/d = {k:>4}: outer-fibre strain {outer_fibre_strain(k)*100:.1f} %")

f1, b1 = hose_thrust_n(5.5, 6.0, 90.0)
f2, b2 = hose_thrust_n(8.0, 6.0, 90.0)
print(f"Tube ID 5.5 mm at 6 bar(g): end thrust {f1:.1f} N, 90 deg bend resultant {b1:.1f} N")
print(f"Tube ID 8.0 mm at 6 bar(g): end thrust {f2:.1f} N, 90 deg bend resultant {b2:.1f} N")

dv, r = voltage_drop_v(3.0, 3.0, 0.75)
print(f"24 V supply, 3 A, 3 m, 0.75 mm2: loop R {r:.3f} ohm, drop {dv:.2f} V ({dv/24*100:.2f} %)")

cy = cycles_per_year(30, 16, 330)
life = 10_000_000 / cy
print(f"Wrist cycles per year       : {cy:,.0f}")
print(f"Life at 10 million rated cycles: {life:.2f} years")
```

**Output**

```text
Element min bend radius     : 85.0 mm
Bundle OD / sleeve OD       : 24.2 mm / 30.2 mm
Sleeve min bend radius      : 120.7 mm
Bundle min bend radius      : 120.7 mm
Limiting torsion element    : Vacuum hose 10 mm OD (60 deg/m)
Free length for 180 deg twist: 3.00 m
Linear mass / total (2.5 m) : 0.410 kg/m / 1.03 kg
Slack for 80 mm offset over 200 deg joint travel: 279.3 mm
k = R/d =  7.5: outer-fibre strain 6.7 %
k = R/d =   10: outer-fibre strain 5.0 %
k = R/d =   15: outer-fibre strain 3.3 %
Tube ID 5.5 mm at 6 bar(g): end thrust 14.3 N, 90 deg bend resultant 20.2 N
Tube ID 8.0 mm at 6 bar(g): end thrust 30.2 N, 90 deg bend resultant 42.7 N
24 V supply, 3 A, 3 m, 0.75 mm2: loop R 0.140 ohm, drop 0.42 V (1.75 %)
Wrist cycles per year       : 9,504,000
Life at 10 million rated cycles: 1.05 years
```

**Interpretation**

- The **sleeve**, not the individual elements, sets the minimum bundle bend radius (120.7 mm against 85.0 mm), so a larger sleeve factor or a smaller bundle directly changes the loop size.
- The vacuum hose limits twist. A 180° wrist rotation would need a 3 m free length for pure twist, which is why wrist rotation is normally handled with a bending loop, a rotary union, or limited rotation.
- A cable 80 mm off the joint axis needs about 280 mm of slack over 200° of travel. Moving it closer to the axis reduces the slack requirement in proportion.
- Outer-fiber strain falls from 6.7% to 3.3% when $k$ increases from 7.5 to 15, showing why generous radii improve life.
- Even a modest 6 bar air line pushes with 14 to 43 N at a bend, so the last bend before the tool should be fixed to the tool body.
- A 3 m, 0.75 mm² run for a 3 A load drops about 1.75% of a 24 V supply, which is acceptable, but longer runs or higher currents need a larger cross-section.
- At 9.5 million cycles per year against a 10 million cycle rating, the pack reaches rated life in about a year. A replacement schedule should be set by cycle count, ideally with margin.

### Design Rules for Routing

1. **Anchor, then loop.** Between each pair of fixed clamps on a moving joint, leave one defined free length that bends but does not stretch.
2. **Route near the neutral axis.** Keep the pack close to each joint's axis to reduce slack change.
3. **Respect radii.** Hold the largest minimum bend radius among elements and sleeve at every point, including at clamps and connectors.
4. **Avoid twist in hoses.** Mount hoses so that rotation turns into bending, and keep pneumatic tubing free of residual twist after installation.
5. **Let elements slide.** Do not bind a mixed bundle tightly. Use a sleeve with clearance and, where needed, low-friction liners.
6. **Control length.** Give enough length for the full motion range and no more. Excess slack swings, snags, and increases wear.
7. **Clear the envelope.** Check clearance to fixtures, workpieces, other robots, and the robot's own links for all reorientation motions, not only for the main path.
8. **Manage wind-up in the program.** Reorient the wrist back to neutral between cycles when possible, and set axis limits to prevent multi-turn winding.
9. **Protect from the process.** Use heat- and spatter-resistant covers for welding and hot processes, and sealed smooth covers for food and clean environments.
10. **Put weight near the axis.** Locate heavy valve islands and connectors on the forearm or near the tool's center of mass rather than on the loop.
11. **Reserve capacity.** Include spare conductors or a spare hose in the pack to allow later additions without new routing [Inference: commonly 20 to 30% spare].
12. **Label and document.** Mark both ends of each element and keep a drawing of the routing, clamp positions, and part numbers.

### Routing Design Workflow

```mermaid
flowchart TD
    A["Collect media list and tool requirements"] --> B["Choose routing architecture: internal, external, or hybrid"]
    B --> C["Select cables, hoses, and sleeves rated for the motion"]
    C --> D["Compute allowances: bend radius, twist length, joint slack, mass"]
    D --> E["Define anchor points, loops, clamps, and clearances"]
    E --> F["Simulate full axis ranges and reorientation paths"]
    F --> G{"Interference or limit violations?"}
    G -- "Yes" --> H["Adjust loops, anchors, or axis limits"]
    H --> D
    G -- "No" --> I["Build, label, and test on the robot at speed"]
    I --> J["Set inspection interval and replacement cycle count"]
```

### Simulation and Commissioning

- **Offline simulation:** robot simulation tools can show the pack's envelope and some support cable modeling. Use them to check swing and clearance during reorientation, and treat results as estimates [Inference: modeling accuracy varies by tool].
- **Slow-speed run-through:** drive each axis to its limits at low speed and watch the loops, clamps, and connector strain.
- **Full-speed test:** run the real program at cycle speed and look for whip, snagging, or unexpected tension.
- **Measure:** check that the tool's position and repeatability do not change when the pack moves or pressure changes.
- **Record baseline:** note air pressure drops, electrical continuity, shield resistance, and any observed wear points.

### Inspection and Maintenance

| Item | What to look for | Action |
| --- | --- | --- |
| Jackets and sleeves | Abrasion, cuts, flattening, discoloration | Replace or add protection |
| Clamps and strain reliefs | Loose clamps, worn pads, crushed cable | Retighten or replace |
| Connectors | Loose coupling nuts, bent pins, moisture, cracked boots | Reseat, clean, replace |
| Cables (electrical) | Intermittent signal, encoder faults, shield damage, ground faults | Test continuity, insulation, and shield; replace if degraded |
| Hoses | Leaks at fittings, kinks, permanent set, cracking | Leak test, replace |
| Loops and free length | Changed shape, tight pull, rubbing | Reposition, adjust length |
| Rotary unions | Leakage, noise, increased drag | Service or replace |
| Cycle count | Approaching rated life | Replace the pack as a set |

Replace the whole dress pack on a schedule where possible, since a failure in the middle of production costs more than a planned change. Keep a spare, preassembled and tested pack for quick replacement.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Intermittent I/O or fieldbus dropouts | Conductor or shield fatigue, connector strain | Wiggle test at connectors, continuity and shield test |
| Encoder or servo faults on the tool | Damaged power or encoder cable, EMC problem | Inspect cable at the wrist loop, check shield termination |
| Air leaks | Fitting wear, tube cuts or fatigue | Leak test, inspect at clamps and fittings |
| Sluggish gripper | Kinked or crushed tube, restriction at a bend | Check bend radius, clamp pressure |
| Pack catches on fixtures | Excess length, wrong loop position, changed program path | Adjust loop, clamp, or path |
| Tool position shifts | Hose thrust or stiffness, pressure change | Fix last bend to tool, use smaller bore, check clamps |
| Jacket cracking | Chemical attack, heat, UV | Check chemical and temperature compatibility |
| Premature failure at the wrist | Torsion beyond rating, wind-up in program | Adjust wrist limits, use a rotary union or a longer loop |

### Standards and Related Specifications

Verify the current edition and applicability for each:

| Standard | Relevance |
| --- | --- |
| ISO 9409-1 | Mechanical interface plate for robot flanges |
| IEC 60204-1 | Electrical equipment of machines, including conductor and cable requirements |
| IEC 60228 | Conductor classes, including flexible and finely stranded types |
| ISO 4414 | General rules and safety for pneumatic systems |
| ISO 10218 series | Robot safety requirements, including how cell and tool components are assessed |
| Manufacturer datasheets | Continuous-flex cycles, bend radius, torsion rating, temperature, chemical resistance |

### Practical Guidelines

- Reduce the number of media at the tool with fieldbus, IO-Link, and valve manifolds. A lighter, simpler pack lasts longer and is easier to route.
- Select robot-rated cables and appropriate hoses from datasheets, and design the pack for the limiting element's bend radius and torsion.
- Start from the robot manufacturer's recommended dress pack layout and mounting points where they exist, and adapt them for the tool.
- Place the elbow loop and wrist loop where they move without contacting links or the tool, and check them at the joint limits.
- Fix the last bend of every pressurized hose to the tool body.
- Plan replacement by cycle count, and keep spares.
- Keep documentation and labels current after any change.

### Common Mistakes

- Using fixed-installation cable or standard tubing in a moving pack.
- Binding a mixed bundle tightly, causing buckling and abrasion.
- Setting a bend radius from the cable alone and ignoring the sleeve and hose.
- Leaving too much slack, so loops swing into the work area.
- Leaving too little slack at an elbow or wrist, so cables are stretched at joint limits.
- Letting the wrist wind up over many turns because the program never reorients.
- Ignoring hose pressure thrust at the tool and then blaming the gripper for position shifts.
- Terminating shields with pigtails, or leaving shields unterminated.
- Omitting strain relief at connectors and fittings.
- Not testing the pack at full speed and across all reorientation paths.
- Running a pack until failure rather than replacing it on a cycle schedule.

**Conclusion**

Dress pack routing is a mechanical design task that carries electrical, pneumatic, and safety consequences. A reliable pack follows a few principles: select cables and hoses rated for the motion, route along the joint axes, convert joint motion into bending of defined free loops, limit twist, respect the largest bend radius in the bundle, and fix the pack at well-chosen anchors with proper strain relief at the tool interface. Calculations for slack, torsion, mass, pressure thrust, and cycle life turn those principles into dimensions, and simulation plus full-speed testing confirm them. Planned inspection and replacement by cycle count keep a good routing design reliable in production.

**Related Topics**

- ISO 9409-1 robot flange interface and mounting patterns
- Tool changer pass-through modules for air, power, and signals
- Rotary unions, slip rings, and continuous-rotation tooling
- IO-Link, fieldbus nodes, and valve islands on the tool
- Continuous-flex and torsion-rated cable construction
- Hose and tubing selection for pneumatic and vacuum end effectors
- Energy chains and festoon systems for linear axes
- Payload, inertia, and center-of-mass effects of the tool and dress pack
- EMC, shielding, and grounding for robot cabling
- Collaborative robot tool cabling and pinch-point avoidance
- Condition monitoring and predictive replacement of dress packs