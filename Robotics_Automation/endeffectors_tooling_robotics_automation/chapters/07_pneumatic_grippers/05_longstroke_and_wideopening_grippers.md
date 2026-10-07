## Long-Stroke and Wide-Opening Grippers


### Overview

A **pneumatic gripper** is an end-effector that uses compressed air to move one or more **jaws** in order to grip, hold, and release a workpiece. Most standard grippers have short jaw travel, often only a few millimeters per jaw, which limits the range of part sizes a single gripper can handle. **Long-stroke** and **wide-opening** grippers extend this range so that one gripper can pick parts of widely differing dimensions, or can reach around large, bulky, or irregular parts.

The two terms are related but not identical:

- **Long-stroke gripper:** A gripper whose jaws travel a long linear distance per jaw. The emphasis is on jaw *travel*.
- **Wide-opening gripper:** A gripper that achieves a large opening between the fingertips. This may come from long linear travel, from an angular (pivoting) motion that swings the fingers far apart, or from a combination of both. The emphasis is on the *opening dimension*.

Typical use cases include:

- Handling multiple part sizes without changing fingers (mixed-model production lines).
- Picking large-diameter or bulky parts such as bottles, cans, cartons, castings, and tires.
- Reaching over obstacles or into containers where the approach envelope is tight.
- Applications where a part must be released with generous clearance to avoid collisions.

**Key Points**

- Long stroke increases part-size flexibility but reduces stiffness, grip force, and moment capacity for a given body size.
- Longer strokes require larger cylinders, more air volume, and generally longer cycle times.
- Stroke length, grip force, and permitted moment loads must be checked together, not individually.
- Published ratings vary by manufacturer and model; the values in this document are illustrative.

---

### Gripper Architectures for Long Stroke

Several mechanical architectures provide long jaw travel or wide opening. Each makes different trade-offs between stroke, force, rigidity, and size.

```mermaid
flowchart TD
    A[Long-stroke and wide-opening gripper architectures] --> B[Linear parallel jaw]
    A --> C[Angular / pivoting jaw]
    A --> D[Rack-and-pinion synchronized]
    A --> E[Belt or cable driven]
    A --> F[Scissor or toggle linkage]
    A --> G[Multi-cylinder / tandem]
    B --> B1[Direct piston-driven guides]
    B --> B2[Wedge or cam driven jaws]
    C --> C1[180 degree opening]
    C --> C2[Fixed pivot fingers]
    D --> D1[Synchronized dual-jaw travel]
    E --> E1[Very long stroke, low profile]
    F --> F1[Large opening from short piston stroke]
    G --> G1[Increased force and stroke]
```

#### Linear Parallel Long-Stroke Grippers

Two (or more) jaws slide on linear guides (T-slot, roller, ball, or cross-roller guides) and remain parallel to each other as they open and close. The piston is typically coupled to the jaws through a rack-and-pinion, a lever, or a direct connection.

**Characteristics**

- Fingertips remain parallel, so the grip surface stays flat against the part.
- Stroke can range from a few millimeters to several hundred millimeters, depending on product design.
- Body length grows with stroke because the guide and cylinder must span the full travel.
- Guide type determines moment capacity and lifetime; cross-roller and ball guides give higher rigidity than plain slides.

#### Angular (Pivoting) Wide-Opening Grippers

Jaws rotate about fixed pivot pins. The fingertip path is an arc, so the effective opening can be large relative to the body size. Some designs open to 180° (the jaws lie flat) or beyond, giving a very wide opening in a compact body.

**Characteristics**

- Large opening angle in a small body.
- Grip force varies with jaw angle (force is highest at a specific angle and reduces at wide openings).
- Fingertip contact orientation changes as the jaw pivots, so parts are gripped at an angle unless fingers are shaped to compensate.
- Well suited to round or cylindrical parts.

#### Rack-and-Pinion Synchronized Grippers

A piston drives a rack, which engages a pinion; a second rack on the opposite side moves the other jaw. This keeps both jaws moving equal distances in opposite directions, so the part is **self-centering**.

**Characteristics**

- Synchronized (centered) travel of both jaws.
- Good for part centering on the gripper axis.
- Stroke is limited by rack length and body size; long-stroke versions use extended racks.

#### Belt or Cable Driven Grippers

A belt or cable loops around pulleys so that a single moving element drives both jaws in opposite directions. This can deliver very long stroke in a slender body.

**Characteristics**

- Very long stroke possible with a low profile.
- Lower stiffness and moment capacity than rigid guide designs.
- Belt or cable stretch and wear affect repeatability [Inference: repeatability varies with tension and duty cycle].

#### Scissor and Toggle Linkage Grippers

A linkage (scissor, toggle, or four-bar) multiplies the piston stroke into a larger jaw opening, or multiplies force near the closed position.

**Characteristics**

- Large jaw opening from a short cylinder stroke.
- Non-linear force and speed: force can be very high near the toggle (over-center) point.
- Linkage pins add backlash and wear points.

#### Tandem and Multi-Cylinder Configurations

Two or more cylinders are combined in series or in parallel. Series (tandem stroke) arrangements add stroke; parallel arrangements add force. Multi-position (three-position) cylinders can provide a short and a long stroke in one gripper.

---

### Comparison of Architectures

| Architecture | Typical Stroke Capability | Fingertip Motion | Centering | Relative Force | Relative Rigidity | Compactness |
| --- | --- | --- | --- | --- | --- | --- |
| Linear parallel (direct piston) | Medium to long | Straight, parallel | Not inherent unless synchronized | Medium to high | High | Medium |
| Rack-and-pinion | Medium to long | Straight, parallel | Yes | Medium | Medium to high | Medium |
| Angular pivoting | Wide opening (angular) | Arc | Yes (often) | Medium, varies with angle | Medium | High |
| Belt or cable | Very long | Straight, parallel | Yes | Low to medium | Low to medium | High (low profile) |
| Scissor or toggle | Medium to long (opening) | Mixed | Yes | High near closed position | Medium | Medium |
| Tandem cylinder | Long | Straight, parallel | Depends on design | Varies | Medium to high | Low (large body) |

---

### Fundamental Calculations

#### Piston Force from Air Pressure

The force produced by a pneumatic cylinder is the product of gauge pressure and piston area:

$$F_p = P \cdot A = P \cdot \frac{\pi D^2}{4}$$

For the **rod (retract) side**, the effective area is reduced by the rod cross-section:

$$A_{rod} = \frac{\pi \left(D^2 - d^2\right)}{4}$$

where $D$ is the bore diameter and $d$ is the rod diameter.

**Example**

A gripper has a bore diameter $D = 32\ \text{mm}$ and operates at $P = 0.6\ \text{MPa}$ (6 bar).

$$A = \frac{\pi (0.032)^2}{4} = 8.04 \times 10^{-4}\ \text{m}^2$$



$$F_p = 0.6 \times 10^{6} \cdot 8.04 \times 10^{-4} \approx 482\ \text{N}$$

**Output**

The theoretical piston force is roughly 482 N before mechanical losses and linkage effects. The actual jaw grip force is usually lower because of friction and the mechanical advantage (or disadvantage) of the linkage.

#### Grip Force per Jaw

For a linkage with mechanical efficiency $\eta$ and mechanical advantage $MA$:

$$F_{grip} = \eta \cdot MA \cdot F_p$$

Long-stroke designs that use direct piston-to-jaw coupling have $MA \approx 1$ per jaw (or split across jaws), while wedge, lever, and toggle designs can have $MA > 1$ over part of the stroke.

#### Required Grip Force for Holding a Part

To hold a part of mass $m$ against gravity and acceleration with friction contact, the required total grip force $F_{req}$ across $n$ contact points (fingertips) is:

$$F_{req} = \frac{m \cdot (g + a) \cdot SF}{\mu \cdot n}$$

where:

- $g = 9.81\ \text{m/s}^2$ is gravitational acceleration,
- $a$ is the peak acceleration of the robot along the load direction,
- $\mu$ is the friction coefficient between fingertip and part,
- $n$ is the number of friction contacts,
- $SF$ is the safety factor (commonly 2 or higher for friction grips; the value depends on the application and vendor guidance).

For a **form-fit** grip (fingers shaped to the part), the safety factor can often be lower since retention does not rely only on friction; follow manufacturer recommendations.

**Example**

Handling a 4 kg cylindrical casting with $\mu = 0.3$, $n = 2$ fingertips, peak acceleration $a = 5\ \text{m/s}^2$, and $SF = 2$:

$$F_{req} = \frac{4 \cdot (9.81 + 5) \cdot 2}{0.3 \cdot 2} = \frac{118.5}{0.6} \approx 197\ \text{N}$$

**Output**

About 197 N of total grip force is needed at the fingertips under these assumptions. If the gripper is rated at 482 N piston force with an efficiency-adjusted grip force of roughly 350 N, it exceeds the requirement, provided the finger length and moment limits are also satisfied.

#### Effect of Finger Length on Grip Force

Many manufacturers specify grip force at a defined finger offset (the distance from the jaw reference surface to the grip point). As the offset increases, the effective force at the fingertip typically decreases. For pivoting designs the relation is approximately:

$$F_{tip} = F_{jaw} \cdot \frac{L_0}{L}$$

where $L_0$ is the rated lever arm and $L$ is the actual distance from the pivot to the grip point. This is a first-order approximation; consult the manufacturer's force-versus-offset diagrams.

---

### Moment and Load Capacity

Long stroke means the jaws extend far from the body, and the grip point can be far from the guide. This increases the moments the guides must resist.

The three principal moments are:

- **$M_x$:** Moment about the axis along the jaw travel direction (roll).
- **$M_y$:** Moment about the axis perpendicular to jaw travel and parallel to the mounting face (pitch).
- **$M_z$:** Moment about the axis perpendicular to the mounting face (yaw).

The load on the guides is often combined using an interaction check:

$$\frac{F}{F_{max}} + \frac{M_x}{M_{x,max}} + \frac{M_y}{M_{y,max}} + \frac{M_z}{M_{z,max}} \le 1$$

Here each $F_{max}$ and $M_{max}$ is the manufacturer's permissible value. Vendors may use slightly different combined-load formulas, so use the formula printed in the specific product catalog.

**Example**

Finger mass $m_f = 0.25\ \text{kg}$ each, center of mass at $L = 0.12\ \text{m}$ from the jaw guide, static:

$$M = m_f \cdot g \cdot L = 0.25 \cdot 9.81 \cdot 0.12 \approx 0.29\ \text{N·m}$$

For a robot acceleration of $a = 10\ \text{m/s}^2$ applied to the same mass (dynamic term):

$$M_{dyn} = m_f \cdot (g + a) \cdot L = 0.25 \cdot 19.81 \cdot 0.12 \approx 0.59\ \text{N·m}$$

**Output**

The moment on each jaw guide roughly doubles under dynamic loading. Add the part mass moment and the grip-force reaction moments before comparing to the catalog limits.

**Key Points**

- Keep fingers as short and light as possible; use aluminum, hollow, or ribbed designs.
- Position the part grip point as close to the guide as the application allows.
- Add finger mass and part mass to the moment calculation, not just the part.

---

### Air Consumption, Speed, and Cycle Time

Long stroke means more volume to fill per cycle.

#### Air Volume per Cycle

For a double-acting gripper with bore $D$, stroke $s$, and rod diameter $d$:

$$V_{cycle} = \frac{\pi D^2}{4} \cdot s + \frac{\pi \left(D^2 - d^2\right)}{4} \cdot s$$

To express consumption in free air (normal) liters, multiply by the pressure ratio:

$$V_{free} = V_{cycle} \cdot \frac{P_{gauge} + P_{atm}}{P_{atm}}$$

**Example**

$D = 32\ \text{mm}$, $d = 12\ \text{mm}$, stroke $s = 100\ \text{mm}$, $P = 0.6\ \text{MPa}$ gauge, $P_{atm} \approx 0.1\ \text{MPa}$:

$$V_{cycle} = 8.04 \times 10^{-4} \cdot 0.1 + \frac{\pi (0.032^2 - 0.012^2)}{4} \cdot 0.1$$



$$= 8.04 \times 10^{-5} + 6.91 \times 10^{-5} = 1.495 \times 10^{-4}\ \text{m}^3 = 0.1495\ \text{L}$$



$$V_{free} = 0.1495 \cdot \frac{0.7}{0.1} \approx 1.05\ \text{L (free air)}$$

**Output**

About 1.05 free-air liters per open-close cycle. At 30 cycles per minute the gripper consumes roughly 31 L/min of free air, excluding line losses and tubing volume.

#### Speed Control

- **Flow control valves (meter-out):** Regulate exhaust flow to control jaw speed smoothly and reduce shock at the end of stroke.
- **Quick exhaust valves:** Speed up the return stroke when needed.
- **End-of-stroke cushioning:** Adjustable pneumatic cushions or elastomer bumpers absorb impact energy. Long-stroke jaws carry more kinetic energy and benefit from cushioning.
- Cycle time increases with stroke, tubing length, and tubing diameter restrictions. Actual times vary by system and should be measured.

#### Kinetic Energy of Jaws at End of Stroke

$$E_k = \frac{1}{2} m_{eff} v^2$$

where $m_{eff}$ is the effective moving mass (jaws, fingers, and part if it moves with the jaws) and $v$ is the jaw velocity at impact. Keep $E_k$ below the manufacturer's maximum permitted impact energy, or reduce speed with flow controls.

---

### Design Considerations

#### Stroke Selection

Choose the stroke to cover the largest and smallest part dimensions plus clearances:

$$s_{req} = \frac{(W_{max} - W_{min})}{2} + 2 \cdot c$$

for a two-jaw gripper where each jaw moves half of the size difference, $W_{max}$ and $W_{min}$ are the largest and smallest part widths gripped, and $c$ is the per-side approach clearance. Add a margin for tolerance and finger wear.

**Example**

A line handles bottles from 60 mm to 110 mm in diameter with 5 mm clearance per side:

$$s_{req} = \frac{110 - 60}{2} + 2 \cdot 5 = 25 + 10 = 35\ \text{mm per jaw}$$

**Output**

A gripper offering at least 35 mm per-jaw stroke (70 mm total travel) is required. Choose the next larger catalog size (for example 40 mm per jaw).

#### Trade-off: Stroke Versus Force and Rigidity

Increasing stroke on the same body size reduces stiffness because the guide's unsupported length changes and moment lever arms grow. Two options:

1. Select a larger body with more guide span and bore.
2. Use two grippers or a modular gripper family that provides increased stroke with reinforced guides.

#### Fingers and Fingertips

- Use lightweight custom fingers; minimize overhang.
- Design **adjustable or multi-position fingers** to increase part range.
- Use **compliant or soft pads** (polyurethane, rubber) for delicate parts or to increase friction.
- Use **V-shaped or contoured tips** to self-center round parts.
- For wide-opening grippers, consider **stepped fingers** that grip small parts on one step and larger parts on another.

#### Part Detection and Position Sensing

Long-stroke grippers benefit from more than open/closed switches.

- **Magnetic reed or Hall-effect sensors** on the piston detect end positions.
- **Multi-position sensors** or **analog position sensors** report the actual jaw position, which lets the controller identify the part size gripped.
- **Part-presence detection** can be derived from the jaw position at closure; if the jaw reaches the fully closed position, no part was gripped.

```mermaid
flowchart LR
    A[Open command] --> B[Jaws travel to open position]
    B --> C[Robot approaches part]
    C --> D[Close command]
    D --> E{Jaw position at stall}
    E -- Fully closed --> F[No part: fault]
    E -- Within expected window --> G[Part gripped: proceed]
    E -- Outside window --> H[Wrong part size: reject]
    G --> I[Move and place]
    I --> J[Open command releases part]
```

#### Holding Force on Loss of Air

Loss of pressure can drop the part. Options:

- **Spring-assisted grip (single-acting with spring close):** Spring maintains grip force on pressure loss.
- **Mechanical locking or self-locking elements** (wedge, toggle over-center).
- **Pilot-operated check valves** that trap air in the cylinder chambers (leakage can reduce force over time).
- For large or heavy parts, specify a design with a documented fail-safe retention behavior, and verify by test.

---

### Example: Selecting a Wide-Opening Gripper

**Scenario**

A packaging cell picks cartons of two sizes, 80 mm wide and 200 mm wide, mass 3 kg maximum, with a peak robot acceleration of 8 m/s². Fingers are 100 mm long with a mass of 0.2 kg each. The gripper friction contact uses $\mu = 0.35$ with two contacts.

**Step 1: Stroke**

$$s_{req} = \frac{200 - 80}{2} + 2 \cdot 8 = 60 + 16 = 76\ \text{mm per jaw}$$

The gripper needs about 76 mm per jaw, or 152 mm total opening range; choose a catalog long-stroke model with at least this value.

**Step 2: Required grip force**

$$F_{req} = \frac{3 \cdot (9.81 + 8) \cdot 2}{0.35 \cdot 2} = \frac{106.9}{0.7} \approx 153\ \text{N}$$

**Step 3: Moment check**

Finger and part contribution, with the grip point 0.1 m from the guide:

$$M_{fingers} = 2 \cdot 0.2 \cdot (9.81 + 8) \cdot 0.1 \approx 0.71\ \text{N·m}$$



$$M_{part} = 3 \cdot (9.81 + 8) \cdot 0.1 \approx 5.34\ \text{N·m}$$

The part moment is shared between the two jaws and depends on the grip geometry, so a conservative check compares the total (about 6 N·m) against the catalog's permissible $M_x$, $M_y$, and $M_z$.

**Step 3 Output**

Select a gripper whose permissible moments and combined-load formula exceed these values with a margin.

**Step 4: Air and cycle time**

Consult the manufacturer's air consumption tables for the chosen size and stroke, or use the volume formula given earlier.

**Conclusion of Example**

A long-stroke parallel gripper with rack-and-pinion synchronization, at least 76 mm stroke per jaw, adjustable flow controls, and position sensing is a good candidate. The final choice must be confirmed against the specific product datasheet.

---

### Application Areas

| Application | Why Long Stroke or Wide Opening Helps |
| --- | --- |
| Bottle, can, and carton handling | Accommodates size changeovers without new fingers |
| Foundry and casting handling | Large jaw opening to reach over castings; robust guides |
| Automotive component loading | Handles multiple part variants on one line |
| Palletizing of bags and boxes | Wide opening captures varied box sizes |
| Machine tending of large blanks | Large jaw travel for bar stock, forgings, and disks |
| Tire and wheel handling | Wide-opening angular or long-stroke grippers wrap around large diameters |
| Tray and container handling | Reaches inside or around trays with clearance |

---

### Reliability, Maintenance, and Troubleshooting

#### Preventive Maintenance

- Keep guides and racks clean; use manufacturer-approved grease at recommended intervals.
- Check seals and piston condition; replace on a cycle or time basis.
- Inspect fingers and mounting hardware for loosening or fatigue cracks.
- Supply clean, dry, filtered, and (if the gripper requires) lubricated air per the datasheet.
- Verify sensor positions after any adjustment.

#### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Jaws do not reach full stroke | Low pressure, flow restriction, contamination | Check pressure, tubing size, filters |
| Uneven jaw travel | Worn rack or guide, lack of lubrication | Inspect and lubricate; replace worn parts |
| Part slips | Insufficient force, worn fingertips, oil on part | Increase pressure within limits, replace pads, redesign tip |
| Excessive play at fingertips | Worn guides, overloaded moment | Replace guides; shorten fingers; use larger gripper |
| Shock or noise at end of stroke | No cushioning, high speed | Adjust flow controls; add cushioning or dampers |
| Slow cycle | Long tubing, small fittings, large volume | Shorten tubing, use larger fittings, add quick exhaust |
| Intermittent position signal | Sensor drift or damage | Reposition or replace sensor |

---

### Safety Considerations

- Confirm behavior on air loss and power loss; use fail-safe designs for heavy or hazardous parts.
- Provide guarding against pinch points; long-stroke jaws create large crush zones.
- Verify that jaw force and speed comply with risk assessments, especially in collaborative applications where standards such as ISO 10218 and ISO/TS 15066 may apply; consult current editions.
- Apply lockout and pressure release before servicing.
- Do not exceed the permissible finger length, mass, or supply pressure specified by the manufacturer.

---

### Conceptual Diagram

The raw SVG below illustrates the difference between a parallel long-stroke gripper and an angular wide-opening gripper.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Long-Stroke vs Wide-Opening Gripper Concepts (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Long-Stroke vs Wide-Opening Gripper Concepts (svg_diagram)</text>

<g transform="translate(20,45)">
<text x="170" y="0" text-anchor="middle" font-weight="bold">Long-Stroke Parallel Gripper</text>
<rect x="20" y="15" width="300" height="50" fill="#cfd8dc" stroke="#37474f" />
<text x="170" y="45" text-anchor="middle">Body with guide and piston</text>
<rect x="20" y="65" width="30" height="130" fill="#90caf9" stroke="#37474f" />
<rect x="290" y="65" width="30" height="130" fill="#90caf9" stroke="#37474f" />
<text x="35" y="215" text-anchor="middle">Jaw</text>
<text x="305" y="215" text-anchor="middle">Jaw</text>
<line x1="60" y1="130" x2="20" y2="130" stroke="#c62828" stroke-width="2" />
<line x1="280" y1="130" x2="320" y2="130" stroke="#c62828" stroke-width="2" />
<text x="170" y="135" text-anchor="middle" fill="#c62828">Opening travel (long stroke)</text>
<text x="170" y="250" text-anchor="middle">Fingertips stay parallel</text>
</g>

<g transform="translate(400,45)">
<text x="170" y="0" text-anchor="middle" font-weight="bold">Angular Wide-Opening Gripper</text>
<rect x="115" y="15" width="110" height="60" fill="#cfd8dc" stroke="#37474f" />
<text x="170" y="50" text-anchor="middle">Body</text>
<circle cx="135" cy="75" r="6" fill="#37474f" />
<circle cx="205" cy="75" r="6" fill="#37474f" />
<line x1="135" y1="75" x2="40" y2="190" stroke="#2e7d32" stroke-width="10" />
<line x1="205" y1="75" x2="300" y2="190" stroke="#2e7d32" stroke-width="10" />
<path d="M 120 150 A 60 60 0 0 1 135 105" fill="none" stroke="#c62828" stroke-width="2" />
<text x="170" y="215" text-anchor="middle">Pivoting fingers swing wide</text>
<text x="170" y="250" text-anchor="middle">Fingertip path is an arc</text>
</g>
</svg>

---

### Practical Design Checklist

- Determine the largest and smallest part dimensions and the required per-jaw stroke, with clearance and tolerance margin.
- Calculate required grip force including gravity, acceleration, friction, and safety factor.
- Verify finger and part moments against the manufacturer's permissible values and combined-load formula.
- Choose an architecture (parallel, angular, rack-and-pinion, belt, or linkage) that matches the stiffness, centering, and compactness needs.
- Size air supply, tubing, valves, and flow controls for the required cycle time.
- Add position sensing that can detect part presence and, if useful, part size.
- Specify fail-safe behavior on loss of air or power.
- Select lightweight fingers with suitable tip material and geometry.
- Plan lubrication, inspection, and sensor verification intervals.
- Validate the design by testing with real parts and worst-case loads.

**Conclusion**

Long-stroke and wide-opening grippers extend the capability of pneumatic gripping by allowing one device to handle a wide range of part sizes or to open far enough to clear large parts and obstacles. The trade-offs are consistent across architectures: larger stroke usually means a larger body, greater air consumption, slower cycles, and lower rigidity or moment capacity for a given size. Successful selection combines stroke, force, moment, air consumption, sensing, and fail-safe requirements into one check against the manufacturer's data. All numerical examples in this document are illustrative; actual ratings and behavior vary by manufacturer and model and should be confirmed with current datasheets and validated by testing.

**Related Topics**

- Parallel versus angular versus three-finger gripper selection
- Gripper finger and fingertip design (materials, geometry, compliance)
- Pneumatic circuit design for grippers (valves, flow control, quick exhaust)
- Grip force calculation, friction models, and safety factors
- Position sensing and part-presence detection in grippers
- Fail-safe and spring-assisted gripper designs
- Moment load analysis and guide selection (ball, roller, cross-roller)
- Electric and servo grippers with adjustable stroke and force
- Adaptive and multi-position (three-position) grippers
- Gripper maintenance, lubrication, and lifecycle testing