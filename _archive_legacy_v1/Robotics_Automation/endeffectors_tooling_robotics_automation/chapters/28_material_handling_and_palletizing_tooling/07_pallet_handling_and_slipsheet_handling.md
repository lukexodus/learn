## Pallet Handling and Slip-Sheet Handling


### Overview

A pallet is a rigid platform that lets a unit load be lifted by forks. A slip sheet is a thin sheet of paperboard, fiberboard, or plastic that does the same job when the load is gripped by its edge (tab) instead of lifted from below. End-effectors and attachments for these two carriers fall into two groups:

- **Pallet handling tools** acquire, stack, dispense, inspect, or transport empty or loaded pallets.
- **Slip-sheet handling tools** place sheets between layers or beneath loads, or pull whole loads on and off sheets.

Each carrier exposes different features to the tool:

| Carrier | Gripping Interface | Load Path |
| --- | --- | --- |
| Pallet | Fork openings, deck-board edges, stringer or block faces | Bearing under the deck (form closure) or clamp friction on the stack |
| Slip sheet (interlayer) | Flat top face | Vacuum or needle retention of a very light sheet |
| Slip sheet (base, with tab) | Protruding tab at the sheet edge | Tab clamped by a jaw; the sheet tensile strength carries the pull |

### Pallet Fundamentals

#### Common Footprints and Types

ISO 6780 lists six common flat-pallet footprints: 1200×800 mm, 1200×1000 mm, 1219×1016 mm (48×40 in), 1140×1140 mm, 1100×1100 mm, and 1067×1067 mm. Regional pools such as EUR/EPAL (1200×800 mm) and the North American 48×40 in pallet dominate in practice.

| Pallet Type | Characteristics | Handling Relevance |
| --- | --- | --- |
| Wooden stringer | Deck boards on three or more stringers, often two-way entry | Fork openings on two sides only; nails and board damage common |
| Wooden block | Blocks at the corners and center, four-way entry | Forks can enter from all four sides |
| Plastic | Molded, uniform geometry, light | More repeatable dimensions; low friction, so clamp force must be higher |
| Metal | Steel or aluminum, heavy payload | Rigid and durable; heavy empty mass |
| Paper/fiberboard | Light, often single-trip | Low stiffness; unsuitable for point loads or aggressive clamping |

Typical empty mass ranges from a few kilograms for light plastic pallets to roughly 20–25 kg for a wooden EUR pallet. Moisture content, wear, and manufacturer variation change these values, so verify against the pallet specification.

#### Variability That Drives Tool Design

- **Fork opening height** is roughly 90–100 mm on many standard pallets. Verify per specification; broken or lifted boards reduce it.
- **Deck-board gaps and missing boards** affect vacuum use and fork-tine landing.
- **Protruding nails, splinters, and chipped blocks** hazard both tools and downstream loads.
- **Moisture, bow, and twist** shift pallet geometry. Gripper stroke and lead-in must tolerate that variation.
- **Mixed pallet pools** require recognition (vision or barcode) so the tool selects the right stroke and approach.

### Pallet Handling End-Effectors

#### Fork-Type Pallet Grippers

Two or more rigid tines enter the fork openings, and the pallet is lifted by bearing on the underside of the top deck.

- **Load path:** form closure, so no clamp force is needed to support the weight.
- **Tine geometry:** tapered and chamfered tips, with a slim cross-section to clear opening height.
- **Variants:** fixed tines for one pallet size, or servo-driven adjustable tines for mixed footprints.
- **Retention:** a hold-down clamp or a rear backstop contains the pallet against acceleration and tilt.
- **Typical use:** single empty pallets, pallet placement onto a palletizing station, and pallet transfer between conveyors.

#### Stack-Clamp Pallet Grippers

Opposing clamp arms with pads squeeze a stack of empty pallets from two sides. They are common in pallet dispensers and in automated pallet-stack conveying.

- **Load path:** friction on the pallet sides (see Mechanical and Force Analysis).
- **Pads:** polyurethane or textured elastomer. Wet or dusty wood lowers friction.
- **Variants:** some designs add a fork or hook under the bottom pallet to take the weight and use clamping only for alignment.
- **Stack size:** limited by clamp force, stack stability, and lean.

#### Hook and Lift-Under Tools

Hooks or lips engage the deck-board edge or the stringer or block faces from outside.

- Suited to pallets with open perimeter access.
- Edge geometry varies with pallet wear and board layout, so lead-in and compliance are needed.

#### Vacuum Tools

Vacuum is rarely used for pallets because deck-board gaps cause leakage and the surface is rough. It can work on plastic pallets with continuous decks or on dedicated sealing surfaces.

#### Pallet Dispensers and Magazines

A dispenser separates the bottom or top pallet of a stack and places it at the palletizing station.

- **Bottom-feed dispensers** lift the stack, hold the second pallet with retaining fingers, and lower the bottom pallet.
- **Top-feed dispensers** use a gripper to take the uppermost pallet from the stack.
- Stack height sensing and a pallet-presence check follow the placement.

#### Loaded-Pallet Transport

Loaded pallets are usually moved by powered trucks, autonomous mobile robots (AMRs), automated guided vehicles (AGVs), or gantry systems with fork carriages rather than by general-purpose articulated arms. A few high-payload articulated robots can handle loaded pallets within their rated payload and moment limits.

- Fork attachments are rated for a payload at a specified load center. Capacity falls as the center of gravity moves away from the fork heel.
- Driverless trucks are commonly assessed against ISO 3691-4 and the attachment rating plate.

### Slip-Sheet Fundamentals

#### Roles of a Slip Sheet

- **Interlayer sheet:** placed between layers of cases or bags on a pallet to improve stability, add friction, or protect product. Handled by robotic sheet placers.
- **Base (unit-load) sheet:** a larger sheet under the load, with one or more tabs. The unit load is pulled onto and off a platen by a push-pull attachment, so the pallet is not needed.
- **Top sheet:** protects or caps the load.

#### Materials

| Material | Typical Traits |
| --- | --- |
| Kraft/linerboard paperboard | Low cost, recyclable; tensile strength falls with humidity |
| Corrugated/fiberboard | Stiffer, thicker; useful for heavier loads |
| Plastic (e.g., HDPE) | Moisture-resistant, reusable, higher friction variability; can generate static |

Thickness is on the order of a millimeter (very approximately 0.5–1.5 mm), and tab width is commonly some tens of millimeters (for example 50–100 mm). These figures vary by supplier, load, and equipment, so treat them as indicative.

#### Slip Sheet vs Pallet (Unit-Load Carrier Comparison)

| Aspect | Pallet | Base Slip Sheet |
| --- | --- | --- |
| Thickness/cube loss | Roughly 140 mm deck height on common types | A millimeter or so |
| Empty return and storage | Bulky, needs stacking and recovery | Flat, compact |
| Handling equipment | Standard forks | Push-pull or specialized attachment |
| Racking | Direct | Generally needs a pallet, support platform, or specialized rack |
| Load stability | Rigid base | Depends on load wrapping, friction, and platen interface |
| Cost per trip | Higher (capital, repair, return) | Lower, often single-use |
| Contamination | Wood debris, nails | Paper dust, tab tear |

### Slip-Sheet Handling Systems

#### Robotic Interlayer Sheet Placers

A sheet placer takes a sheet from a magazine or stack and lays it over a pallet layer. The tool is often a separate vacuum frame or an integrated section of a layer or case gripper.

- **Vacuum frame:** an array of cups or a foam-sealed plate. Sheet porosity and edge leakage mean high-flow generators (blowers or high-flow ejectors) are often used instead of high-vacuum, low-flow ones.
- **Sheet flatness:** a large thin sheet bends and flutters. Cup placement and number are set by flatness and peel resistance, not just by holding force.
- **Needle or barbed grippers:** needles penetrate paperboard and give positive retention, but they mark the sheet and are unsuitable for plastic or pre-printed sheets.
- **Separation:** blow-off, edge air jets, or a fingered stack lift separate the top sheet. Static or humidity can cause double picks.
- **Release:** a release puff or pressure reversal prevents the sheet clinging to the cups. Sheet placement over a layer should be quick, because air under the sheet slows it.

#### Push-Pull Attachments

A push-pull attachment mounts to a lift truck, AGV, or gantry. It has a thin platen, a tab-gripping jaw, and a pusher plate.

1. The platen is driven under the leading edge of the load, usually by driving the truck forward.
2. The jaw clamps the tab against the platen or a clamp bar.
3. The jaw retracts, dragging the sheet and load onto the platen.
4. The load is transported with the platen supporting it.
5. At release, the pusher plate strokes forward and strips the load off the platen while the jaw releases.

Variables that decide success are the sheet-to-surface friction, the tab tensile strength, the platen thickness (a lead-in wedge helps it slide under the sheet), and the gripper jaw geometry.

#### Tab Design

- One-, two-, three-, and four-tab configurations are used. Tab count and location depend on how the load is approached.
- Tab strength must exceed the pull force with margin. Plastic sheets usually tolerate more tab stress than damp paperboard.
- Creased or torn tabs, curl, and misalignment are the main causes of acquisition failure.

### Mechanical and Force Analysis

**Fork tine deflection.** For a tine modeled as a cantilever of length $L$ with end load $F$, elastic modulus $E$, and second moment of area $I$:

$$\delta_{max}=\frac{F\,L^{3}}{3\,E\,I}$$

For a uniformly distributed load $w$ per unit length:

$$\delta_{max}=\frac{w\,L^{4}}{8\,E\,I}$$

Tine deflection reduces the clearance in the fork opening and can interfere with entry. Both formulas assume ideal cantilever behavior, so apply the actual support and load distribution of the tool.

**Stack-clamp force.** For $n$ pallets of mass $m_p$, two opposing pads, friction coefficient $\mu$, peak acceleration $a$, and safety factor $S$, the required normal force per pad is:

$$N=\frac{S\,n\,m_p\,(g+a)}{2\,\mu}$$

For example, 10 pallets at 22 kg, $S=2$, $a=3\,\text{m/s}^2$, and $\mu=0.4$ give about 7.0 kN per pad. Wet wood or dust can lower $\mu$ substantially, so a form-closure support under the bottom pallet is often preferred for tall stacks.

**Load-center moment and capacity derate.** For a fork tool carrying mass $m$ with center of gravity at distance $c$ from the fork heel:

$$M=m\,g\,c$$

If a rated capacity $Q_1$ applies at load center $c_1$, a moment-limited estimate at a larger load center $c_2$ is:

$$Q_2\approx Q_1\,\frac{c_1}{c_2}$$

The rating plate of the actual attachment governs, because structural and stability limits can differ from the moment-only estimate.

**Push-pull acquisition force.** For a unit load of mass $m$ pulled across a surface with sheet-to-surface friction coefficient $\mu_s$:

$$F_{pull}=\mu_s\,m\,g$$

**Jaw clamp force on the tab.** For $f$ friction faces of coefficient $\mu_j$, the total clamp force must satisfy:

$$N_{jaw}=\frac{S\,F_{pull}}{f\,\mu_j}$$

**Tab tensile limit.** For tab width $b$ and sheet tensile strength per unit width $T_w$:

$$F_{tab,max}=T_w\,b$$

The pull force must stay well below $F_{tab,max}$. Values for $\mu_s$, $\mu_j$, and $T_w$ vary with humidity, contamination, and surface condition, so measure them for the actual material.

**Tipping and sliding during acceleration.** A rigid load with base half-width $B$ and center-of-gravity height $h$ tips when:

$$a>g\,\frac{B}{h}$$

A load slides on its sheet when:

$$a>\mu_l\,g$$

where $\mu_l$ is the load-to-sheet friction coefficient. Stretch wrapping and strapping raise the effective stability margin. Tall or narrow loads on slip sheets need lower acceleration limits than loads on pallets.

**Vacuum sheet handling.** The holding force of $n$ cups of area $A$ at differential pressure $\Delta P$ is $n\,\Delta P\,A$ in the ideal case. For a very light sheet this is often far larger than the weight, so the cup count is usually set by sheet flatness and peel behavior, not by force. Leakage through porous paperboard lowers the effective differential pressure.

### Sensing and Verification

- **Pallet presence and pose:** photoelectric sensors, laser scanners, or 3D vision locate the pallet and detect fork openings.
- **Pallet condition:** vision or contact sensing flags broken boards, protruding nails, or missing blocks and diverts the pallet to repair or rejection.
- **Stack height:** photoelectric or ultrasonic sensors in dispensers.
- **Grip confirmation:** jaw position feedback or clamp-pressure monitoring.
- **Load verification:** load cells or wrist force-torque sensing confirm mass.
- **Sheet presence and double-pick detection:** photoelectric sensors, vacuum-level or flow monitoring, and sheet-count checks by mass or optical thickness.
- **Tab detection:** vision or laser line scanners locate the tab and measure its position and condition before acquisition.

### Safety, Hygiene, and Materials

- **Fail-safe retention:** fork tools use backstops and hold-down clamps, and clamp tools use spring-closed or self-locking mechanisms so the load remains retained if power or air is lost. Vacuum sheet tools are usually used with light sheets over the layer. Safety functions are commonly assessed under ISO 13849-1 and robot-cell safety under ISO 10218.
- **Personnel and mobile equipment:** driverless trucks and AMRs with fork or push-pull attachments are commonly assessed under ISO 3691-4.
- **Dust:** paper dust from slip sheets can foul vacuum filters, sensors, and moving parts. Filter and cleaning intervals should reflect the sheet material.
- **Wood debris:** splinters and nails can damage pads and tines, so inspect wear surfaces and pads.
- **Static:** plastic sheets can accumulate charge, so sheet placement and separation may need ionizers.
- **Food and pharmaceutical settings:** wooden pallets and paper dust are contamination concerns. Plastic pallets and washdown-rated hardware are more common there.

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" role="img">
<title>Push-Pull Slip-Sheet Attachment, Side View (svg_diagram)</title>
<rect x="0" y="0" width="600" height="340" fill="#ffffff" />
<text x="300" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">Push-Pull Slip-Sheet Attachment, Side View (svg_diagram)</text>
<rect x="20" y="120" width="24" height="150" fill="#b0bec5" stroke="#37474f" />
<text x="32" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Carriage</text>
<rect x="44" y="250" width="500" height="10" fill="#90a4ae" stroke="#37474f" />
<text x="420" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Platen</text>
<rect x="70" y="246" width="400" height="4" fill="#ffcc80" stroke="#e65100" />
<rect x="122" y="134" width="348" height="112" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="296" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1565c0">Unit load</text>
<rect x="44" y="236" width="22" height="10" fill="#78909c" stroke="#37474f" />
<rect x="66" y="236" width="36" height="10" fill="#78909c" stroke="#37474f" />
<text x="72" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Jaw</text>
<text x="86" y="214" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#e65100">Tab</text>
<rect x="44" y="146" width="64" height="8" fill="#bcaaa4" stroke="#4e342e" />
<rect x="108" y="140" width="12" height="96" fill="#bcaaa4" stroke="#4e342e" />
<text x="114" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Pusher plate</text>
<line x1="140" y1="105" x2="240" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="250" y="109" font-family="sans-serif" font-size="11" fill="#222">Push (release)</text>
<line x1="140" y1="290" x2="60" y2="290" stroke="#c62828" stroke-width="2" marker-end="url(#arrow)" />
<text x="150" y="294" font-family="sans-serif" font-size="11" fill="#c62828">Pull (acquire): jaw retracts and drags sheet and load onto platen</text>
<text x="300" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Orange = slip sheet and tab; blue = unit load; grey = carriage, platen, jaw (simplified schematic)</text>
</svg>

```mermaid
flowchart TD
    A["Handling task"] --> B{"What is handled?"}
    B -- "Empty pallets" --> C{"Single or stack?"}
    C -- "Single" --> D["Fork-type pallet gripper"]
    C -- "Stack" --> E{"Stack height and mass"}
    E -- "Moderate" --> F["Stack-clamp gripper"]
    E -- "Tall or heavy" --> G["Bottom support plus clamp for alignment"]
    B -- "Loaded pallet" --> H["Fork carriage on AGV, AMR, or gantry"]
    B -- "Interlayer slip sheet" --> I{"Sheet porous or marking allowed?"}
    I -- "Porous, marking not allowed" --> J["High-flow vacuum frame"]
    I -- "Marking allowed" --> K["Needle gripper or vacuum plus needles"]
    B -- "Base slip-sheet unit load" --> L["Push-pull attachment with tab jaw"]
```

### Example

The following illustrative Python snippet calculates the acquisition margins for a push-pull attachment pulling a loaded sheet. The values are illustrative and the pick sequence is pseudocode, because controller and attachment interfaces vary by vendor.

```python
G = 9.81

def pull_force(mass_kg, mu_sheet):
    return mu_sheet * mass_kg * G

def jaw_clamp_force(f_pull, mu_jaw, faces, safety_factor):
    return safety_factor * f_pull / (faces * mu_jaw)

def tab_capacity(tensile_n_per_mm, tab_width_mm):
    return tensile_n_per_mm * tab_width_mm

mass = 1000.0
f_pull = pull_force(mass, 0.4)
n_jaw = jaw_clamp_force(f_pull, 0.5, 2, 2.0)
f_tab = tab_capacity(30.0, 1000.0)

print(f"Pull force: {f_pull:.0f} N")
print(f"Required jaw clamp force: {n_jaw:.0f} N")
print(f"Tab capacity: {f_tab:.0f} N")
print(f"Tensile margin: {f_tab / f_pull:.1f}x")

def acquire_load(truck, jaw, platen, sensors):
    truck.align_to(sensors.tab_pose())
    platen.insert_under_sheet()
    jaw.clamp()
    if not jaw.clamp_confirmed():
        jaw.open()
        raise RuntimeError("Tab not clamped")
    jaw.retract(speed_limit=0.15)  # m/s, limit acceleration of load
    if sensors.load_mass_kg() > 1.1 * 1000.0:
        raise RuntimeError("Overweight load")
```

**Output**



```
Pull force: 3924 N
Required jaw clamp force: 7848 N
Tab capacity: 30000 N
Tensile margin: 7.6x
```

The tab has a comfortable tensile margin, but the margin can drop sharply with humidity, tab damage, or higher sheet friction, so a measured material value should replace the illustrative one.

**Key Points**

- Pallet tools rely mainly on form closure (forks and hooks) for single pallets and on friction clamps for stacks, which need far higher normal force.
- Fork openings, board damage, and mixed pallet pools drive the need for lead-in geometry, adjustable stroke, and vision-based pose detection.
- Slip sheets serve as interlayer, base, or top sheets. Interlayer sheets are handled by vacuum or needle tools, and base sheets by push-pull attachments that grip the tab.
- Porous, thin sheets make vacuum design a flow and flatness problem, not a holding-force problem.
- Tab tensile strength, sheet-to-surface friction, and jaw clamp force set the push-pull acquisition limits, and all three vary with humidity and contamination.
- Loads on slip sheets have lower tipping and sliding margins than loads on pallets, so acceleration limits matter.
- Sensing for pallet condition, double sheets, tab position, and load mass is part of a reliable design.

**Conclusion**

Pallet handling and slip-sheet handling share the goal of moving unit loads, but their tooling differs by carrier. Pallets expose openings and edges that suit fork and clamp tools, while slip sheets expose a thin tab or a flat face that suits jaws, vacuum, or needles. The choice follows from the carrier geometry, the required throughput, the handling environment, and how much space and cost the carrier may add to each load. Verify friction, tensile strength, and capacity values against supplier data and test results, since behavior varies with materials, humidity, and wear.

**Related Topics**

- Layer Grippers for Palletizing
- Vacuum Generators and High-Flow Cup Selection
- Fork Carriage and Load-Center Derating
- Pallet Pattern Planning and Interlayer Placement
- Pallet Dispensers and Stack Handling Mechanisms
- Vision Systems for Pallet and Tab Detection
- AGV and AMR Load-Handling Attachments
- Safety Standards for Driverless Industrial Trucks and Robot Cells