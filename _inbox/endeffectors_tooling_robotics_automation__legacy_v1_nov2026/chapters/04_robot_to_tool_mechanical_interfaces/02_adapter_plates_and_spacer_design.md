## Adapter Plates and Spacer Design

Adapter plates and spacers are the mechanical elements that sit between a robot's tool flange and the end-effector. An adapter plate converts one bolt pattern to another. A spacer changes standoff height, offset, or clearance. Both add mass, compliance, and tolerance stack-up, so they should be designed with the same rigor as the tool itself.

A common robot-side interface is the ISO 9409-1 mounting flange. It is a flat flange with a pitch circle of threaded holes, a centering feature (spigot or recess) for radial location, and a dowel pin hole for angular location. It is identified by a designation such as `ISO 9409-1-50-4-M6`, meaning a 50 mm pitch circle diameter (PCD), 4 holes, and M6 threads. Many adapter plates exist to bridge this pattern to a different tool pattern.

### Functions of Adapters and Spacers

| Function | Element | Typical reason |
| --- | --- | --- |
| Pattern conversion | Adapter plate | Robot and tool have different bolt circles, thread sizes, or pin layouts |
| Standoff / height change | Spacer, riser | Clear cables, fixtures, or the robot's wrist; set TCP height |
| Angular change | Wedge / angled adapter | Tool approach angle differs from the flange axis |
| Lateral offset | Offset (dog-leg) adapter | Reach into confined areas; move tool axis off the wrist axis |
| Electrical isolation | Insulating plate | Welding, sensor grounding, ESD control |
| Thermal isolation | Insulating spacer | Protect sensors or grippers from hot tools |
| Sensor mounting | Interposer plate | Add a force/torque sensor between robot and tool |
| Multi-tool mounting | Bracket / dual-tool plate | Two grippers or a gripper plus a camera on one flange |
| Service routing | Plate with through-bore or ports | Pass cables or air through the interface |

**Key Points**

- Every added interface adds compliance and a tolerance contribution. Minimize the number of stacked parts.
- The adapter's mass and center of gravity (CoG) must be added to the payload data used by the robot controller.
- The robot's rated payload is normally defined for a specific CoG location, so added standoff can reduce usable payload.
- Screw length must respect the robot flange's thread depth, which is robot-specific.
- Dowel pins locate. Bolt preload carries load by friction.

### Requirements Gathering

Collect these inputs before modeling:

1. **Robot flange:** designation, thread depth, centering feature gender, pin size and angular position, maximum screw length.
2. **Tool interface:** bolt pattern, thread or clearance holes, centering feature, pin.
3. **Loads:** tool mass, CoG, peak accelerations, process forces, and any collision or crash load case.
4. **Space envelope:** maximum plate diameter and thickness, hose and cable routing, adjacent robot link clearance.
5. **Accuracy needs:** repeatability of tool changes, TCP stability, angular tolerance.
6. **Environment:** temperature range, chemicals, washdown or cleanroom requirements, electrical needs.
7. **Collaborative requirements:** if used near people, edges, pinch points, and protrusions should be minimized per the application's risk assessment.

### Structure and Anatomy of an Adapter Stack

The schematic below shows a section through a robot flange, an adapter plate, and a tool plate. Robot-side screws pass through the adapter from the tool side into the robot's threaded holes, with their heads recessed in counterbores. Tool-side screws thread into the adapter.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 310" width="700" height="310" role="img" font-family="sans-serif" font-size="11">
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="13" fill="currentColor">Adapter Plate Stack Section (svg_diagram)</text>
<rect x="100" y="50" width="360" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="100" y="100" width="360" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="100" y="150" width="360" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="250" y="100" width="60" height="10" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="1" />
<rect x="187" y="90" width="6" height="20" fill="currentColor" fill-opacity="0.6" stroke="currentColor" stroke-width="1" />
<rect x="260" y="150" width="40" height="8" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="1" />
<rect x="367" y="142" width="6" height="16" fill="currentColor" fill-opacity="0.6" stroke="currentColor" stroke-width="1" />
<rect x="140" y="128" width="24" height="22" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<rect x="149" y="60" width="6" height="76" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<rect x="143" y="136" width="18" height="14" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<rect x="396" y="128" width="24" height="22" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<rect x="405" y="60" width="6" height="76" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<rect x="399" y="136" width="18" height="14" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<rect x="227" y="120" width="6" height="80" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<rect x="221" y="200" width="18" height="10" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<rect x="327" y="120" width="6" height="80" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<rect x="321" y="200" width="18" height="10" fill="currentColor" fill-opacity="0.45" stroke="currentColor" stroke-width="1" />
<text x="475" y="79" fill="currentColor">Robot tool flange</text>
<text x="475" y="129" fill="currentColor">Adapter plate</text>
<text x="475" y="179" fill="currentColor">Tool / sensor plate</text>
<text x="350" y="238" text-anchor="middle" fill="currentColor">Outer screws (x = 152, 408): robot-side screws, heads recessed in adapter counterbores (dashed)</text>
<text x="350" y="256" text-anchor="middle" fill="currentColor">Inner screws (x = 230, 330): tool-side screws threaded into the adapter</text>
<text x="350" y="274" text-anchor="middle" fill="currentColor">Shaded blocks at the interfaces: centering spigot/recess and dowel pins (schematic, not to scale)</text>
</svg>

### Design Workflow

```mermaid
flowchart TD
    A["Collect robot flange and tool<br/>interface drawings"] --> B["Define load cases:<br/>static, dynamic, collision"]
    B --> C["Choose element type:<br/>adapter / spacer / wedge / insulator"]
    C --> D["Lay out hole patterns,<br/>counterbores and pins"]
    D --> E{"Hole interference<br/>or thin walls?"}
    E -- Yes --> F["Rotate patterns, change PCD<br/>or increase thickness"]
    F --> D
    E -- No --> G["Bolted joint check:<br/>preload, slip, separation"]
    G --> H["Stiffness and mass check;<br/>optimize pockets"]
    H --> I["GD&T drawing, material<br/>and finish selection"]
    I --> J["Manufacture, CMM inspect,<br/>assemble with torque stripe"]
    J --> K["Update TCP, payload and CoG<br/>in the controller"]
```

```mermaid
flowchart TD
    Q1{"Bolt patterns<br/>identical?"} -- No --> P["Pattern adapter plate"]
    Q1 -- Yes --> Q2{"Need extra height,<br/>clearance or TCP shift?"}
    Q2 -- Yes --> S["Spacer or riser"]
    Q2 -- No --> Q3{"Need angle or<br/>lateral offset?"}
    Q3 -- Yes --> W["Wedge or offset adapter"]
    Q3 -- No --> Q4{"Need electrical or<br/>thermal isolation?"}
    Q4 -- Yes --> I["Insulating plate with<br/>metal-sleeved fasteners"]
    Q4 -- No --> D["Direct mount, no adapter"]
```

### Geometry and Feature Design

#### Hole Patterns

- **Robot-side holes** in the adapter are normally clearance holes with counterbores, because the robot flange carries the threads.
- **Tool-side holes** may be threaded holes in the adapter or clearance holes through it, depending on the tool.
- Keep the two patterns clear of each other. Counterbore pockets for robot-side screw heads must not break into tool-side tapped holes. Rotating one pattern relative to the other by an angular offset often resolves the conflict.
- Keep a minimum wall between neighboring holes and pockets of at least about 1.5 × the larger hole diameter as a starting guideline [Inference]. Check with FEA if the plate is thin or highly loaded.

#### Typical Counterbore Sizes (Socket Head Cap Screws)

| Screw | Through hole Ø (mm) | Counterbore Ø (mm) | Counterbore depth (mm) |
| --- | --- | --- | --- |
| M5 | 5.5 | 10 | 5.4 |
| M6 | 6.6 | 11 | 6.4 |
| M8 | 9.0 | 15 | 8.6 |
| M10 | 11.0 | 18 | 10.8 |

These values follow the commonly published ISO 4762 / DIN 974-1 counterbore tables for socket head cap screws. Verify against the current standard and your fastener supplier's head dimensions, especially if using low-head or hardened-washer variants.

#### Centering and Pin Features

- A centering spigot and recess provides radial location. A common machining practice is an H7 recess mated to a g6 or h6 spigot for a sliding fit, adjusted to the application [Inference]. Use the diameters and tolerances in the interface standard or robot manual where they exist.
- A single dowel pin fixes rotation. Using two fully fitted pins in addition to a spigot over-constrains the joint. When two pins are needed, make one a relieved ("diamond") pin.
- Ream pin holes to H7. A common practice is to press-fit the pin into one part and use a sliding fit in the mating part, so the pin stays with a known part during disassembly.
- In soft aluminum, repeated pin insertion wears the hole. Use hardened steel bushings or press-fit inserts for frequently swapped interfaces.

### Mechanical Analysis

#### Bolt Preload and Slip Capacity

Each interface (robot-to-adapter and adapter-to-tool) is a friction-grip bolted joint. Its estimated preload from tightening torque is:

$$F_i = \frac{T}{K\,d}$$

where $T$ is tightening torque, $d$ is the nominal bolt diameter, and $K \approx 0.2$ is a typical nut factor. $K$ varies with lubrication and surface finish.

Torsional slip capacity about the flange axis, from friction alone:

$$T_{slip} = \mu\, n\, F_i\, \frac{d_1}{2}$$

where $\mu$ is the friction coefficient, $n$ is the bolt count, and $d_1$ is the PCD. Use a conservative $\mu$ (for example 0.1 to 0.15 for clean dry steel/aluminum faces) and a safety factor of 2 or higher. Anodized or coated faces can change friction, so confirm by test where torque transfer matters [Inference].

#### Bolt Load from a Tilting Moment

For $n$ bolts evenly spaced on a circle of radius $r$ and a rigid joint rotating about a diameter, the peak bolt load increment from a moment $M$ is approximately:

$$F_{max} \approx \frac{2M}{n\,r}$$

For a 50 mm PCD pattern with 4 bolts ($r = 0.025$ m) and a moment of 20 N·m:

$$F_{max} \approx \frac{2 \times 20}{4 \times 0.025} = 400\ \text{N}$$

This is the load carried by the most loaded bolt before preload and joint stiffness effects are considered. Only a fraction of the external load reaches the bolt, because the joint's clamped members are stiff compared with the bolt. If the external load per bolt approaches the preload, the joint may open. This simplified model is for screening. Use a rigorous method such as VDI 2230 or FEA for critical joints.

#### Stiffness of Spacers

A tubular spacer behaves like a short hollow beam. Its second moment of area is:

$$I = \frac{\pi}{64}\left(D_o^4 - D_i^4\right)$$

and the angular deflection under a bending moment $M$ over spacer length $L$ is:

$$\theta = \frac{M\,L}{E\,I}$$

**Worked Example**

A spacer has $D_o = 63$ mm, $D_i = 45$ mm, $L = 30$ mm, and carries $M = 50$ N·m (50,000 N·mm).

$$I = \frac{\pi}{64}\left(63^4 - 45^4\right) \approx 5.72 \times 10^5\ \text{mm}^4$$

| Material | $E$ (N/mm², typical) | $\theta$ (rad) | Tip deflection at 300 mm lever (mm) | Mass (kg) |
| --- | --- | --- | --- | --- |
| Aluminum 6061 | 69,000 | $3.80 \times 10^{-5}$ | 0.0114 | 0.124 |
| Steel | 200,000 | $1.31 \times 10^{-5}$ | 0.0039 | 0.360 |

The annular cross-section area is about 1527 mm², giving a volume of about 45,800 mm³. This calculation covers only the spacer body. In practice, joint compliance at bolted interfaces, face flatness, and plate bending often add more deflection than the spacer body itself [Inference]. Values are indicative and depend on actual materials and geometry.

#### Added Mass and CoG

Combine the adapter and the tool into one mass and CoG for the controller's payload data:

$$z_{cg} = \frac{\sum m_i\, z_i}{\sum m_i}$$

For a 0.12 kg adapter with its CoG 15 mm from the robot flange and a 1.2 kg gripper with its CoG 90 mm from the robot flange:

$$z_{cg} = \frac{0.12 \times 15 + 1.2 \times 90}{0.12 + 1.2} \approx 83.2\ \text{mm}$$

Total mass is 1.32 kg. The resulting static moment at the flange is $1.32 \times 9.81 \times 0.0832 \approx 1.08$ N·m. Dynamic loads from acceleration multiply this value, so apply an appropriate dynamic factor.

#### Thermal Effects

Aluminum has a coefficient of thermal expansion near $23 \times 10^{-6}$ per K, roughly twice that of steel. A 100 mm aluminum plate growing through a 20 K temperature change expands by about $23.6 \times 10^{-6} \times 100 \times 20 \approx 0.047$ mm. When aluminum is bolted to steel, differential expansion changes bolt preload and can shift pin fits, so consider this for hot or cold environments.

### Materials and Finishes

| Material | Typical $E$ (GPa) | Density (g/cm³) | Notes |
| --- | --- | --- | --- |
| Aluminum 6061-T6 | ~69 | ~2.70 | Common general-purpose adapter material; light and easy to machine |
| Aluminum 7075-T6 | ~72 | ~2.81 | Higher strength; check corrosion and stress-corrosion behavior |
| Steel (e.g., 1045, 4140) | ~200 | ~7.85 | High stiffness and wear resistance; heavy |
| Stainless steel (304/316) | ~193 to 200 | ~8.0 | Washdown and food environments |
| Titanium Ti-6Al-4V | ~114 | ~4.43 | High strength-to-weight; costly |
| CFRP | Varies with layup | ~1.5 to 1.6 | Very light and stiff; needs metal inserts at bolts |
| PEEK / POM / G10 | Low | ~1.3 to 1.9 | Electrical and thermal isolation; creep under bolt load |

Values are typical and vary by alloy, temper, and supplier. Common finishes:

- **Hard anodize (Type III):** wear and corrosion protection for aluminum. It is electrically insulating, so mask grounding faces if a conductive path is required.
- **Black oxide or nitriding:** for steel parts, giving mild corrosion resistance or surface hardness.
- **Electroless nickel:** uniform coating that preserves dimensions closely.

For insulating plates, polymers creep under sustained bolt preload. Use metal sleeves or compression limiters in bolt holes and insulating washers under bolt heads, and check the creepage distance for the electrical application.

### Types of Spacer and Adapter Designs

#### Pattern Adapter Plates

A flat plate with one pattern on each face. Design priorities are minimal thickness, interleaved hole layouts, and a single datum set for both faces.

#### Spacers and Risers

- **Solid disc:** most rigid, heaviest.
- **Tube or ring:** lighter, leaves a central bore for cables.
- **Pocketed or ribbed:** lightest, but harder to machine to flatness.
- **Peel shims:** laminated sheets of thin stainless steel (typically 0.05 to 0.5 mm per layer) for fine TCP height or parallelism adjustment. Use sparingly, because stacked shims add compliance.

Prefer a single machined spacer to a stack of several parts, since every extra interface reduces stiffness and adds tolerance.

#### Angled and Offset Adapters

A wedge adapter changes the tool axis by an angle $\alpha$. The tool's CoG shifts laterally by roughly $L\sin\alpha$ for a CoG at distance $L$ from the wedge pivot, which increases the wrist moment. For both wedge and offset designs:

- Hold the angle with a tight angular tolerance (often better than ±0.05° for precision tasks [Inference]) and verify on a CMM.
- Keep the dowel pin and centering feature on the same datum reference as the angled face.
- Recompute TCP orientation and payload CoG in the controller.

#### Breakaway and Collision-Limited Adapters

Some designs include shear pins or a reduced section so the adapter fails or releases at a defined load before the tool or robot is damaged. This is not a substitute for a dedicated collision-protection device, and its release load should be verified by test.

### Fastener and Screw-Length Design

Screw length must balance engagement and bottoming:

$$L_s = (t_{plate} - h_{cb}) + L_{eng}$$

where $t_{plate}$ is the adapter thickness, $h_{cb}$ is the counterbore depth, and $L_{eng}$ is the engagement into the robot flange. Keep $L_{eng}$ below the robot's thread depth with clearance, so the screw never bottoms.

**Example (hypothetical thread depth)**

An adapter 15 mm thick with M6 counterbores (6.4 mm deep) leaves 8.6 mm of grip. If the robot flange's thread depth were 10 mm, an M6 × 16 screw gives an engagement of $16 - 8.6 = 7.4$ mm, leaving 2.6 mm of clearance. Robot thread depths are robot-specific, so take the real limit from the robot manufacturer's flange drawing.

Further practice:

- Use socket head cap screws, usually class 8.8 or 12.9, at the torque and grade the robot manufacturer specifies. Behavior and limits vary by robot.
- In aluminum threads, use thread inserts or a minimum engagement of about 2 × the thread diameter [Inference].
- Apply thread locking (medium-strength adhesive, wedge-locking washers) where vibration is significant.
- Apply a torque stripe after tightening so loosening is visible.
- Use hardened washers under screw heads bearing on soft aluminum if the counterbore design allows.

### GD&T and Manufacturing

A typical datum scheme for an adapter plate:

| Datum | Feature | Role |
| --- | --- | --- |
| A | Robot-side mounting face | Primary: sets perpendicularity and flatness |
| B | Centering bore or spigot | Secondary: sets position |
| C | Dowel pin hole | Tertiary: sets rotation |

Typical starting tolerances (application-dependent, adjust for accuracy requirements) [Inference]:

| Feature | Typical tolerance |
| --- | --- |
| Mounting face flatness | 0.02 to 0.05 mm |
| Tool-side face parallelism to Datum A | 0.02 to 0.05 mm |
| Hole pattern position relative to B and C | Ø0.05 to Ø0.1 mm |
| Centering fit | H7 / g6 or h6 |
| Dowel pin hole | H7, reamed |

Manufacturing guidance:

- Machine features that must be concentric in the same setup where possible. For double-sided parts, use a fixture that references the first side.
- Stress-relieve thick aluminum or steel plates before finishing to limit warp.
- Break edges. For collaborative applications, use generous radii (a minimum of about 1 to 2 mm is a common guideline) to reduce injury risk.
- Add engraved identification (part number, mass, torque value) for traceability.
- For prototype adapters, additive manufacturing can help, but printed threads, holes, and surfaces are less dimensionally reliable than machined features, so use metal inserts and machine critical faces [Inference].

### Worked Example: Pattern Adapter, 50 mm PCD to 31.5 mm PCD

Goal: mount a tool with a 31.5 mm PCD, 4 × M5 pattern onto a robot with a 50 mm PCD, 4 × M6 flange. The adapter has four M6 clearance holes with Ø11 counterbores on the 50 mm PCD (robot side) and four M5 tapped holes on the 31.5 mm PCD (tool side).

Both patterns lie within the same plate, so the risk is that the M6 counterbores collide with the M5 holes. The script below computes the minimum wall between the two sets of holes for different angular offsets of the M5 pattern.

```python
import math

def pattern(pcd, n, offset_deg):
    r = pcd / 2.0
    return [
        (r * math.cos(math.radians(offset_deg + k * 360.0 / n)),
         r * math.sin(math.radians(offset_deg + k * 360.0 / n)))
        for k in range(n)
    ]

def min_wall(pts_a, r_a, pts_b, r_b):
    return min(math.dist(a, b) - r_a - r_b for a in pts_a for b in pts_b)

m6_counterbores = pattern(50.0, 4, 45.0)   # Ø11 counterbore -> radius 5.5 mm
for offset in (45.0, 22.5, 0.0):
    m5_holes = pattern(31.5, 4, offset)    # M5 major radius ~2.5 mm
    wall = min_wall(m6_counterbores, 5.5, m5_holes, 2.5)
    print(f"M5 pattern offset {offset:4.1f} deg: min wall = {wall:.2f} mm")
```

**Output**

```plaintext
M5 pattern offset 45.0 deg: min wall = 1.25 mm
M5 pattern offset 22.5 deg: min wall = 4.06 mm
M5 pattern offset  0.0 deg: min wall = 9.78 mm
```

Aligning the two patterns at the same angles leaves only a 1.25 mm wall, which is too thin. Offsetting the M5 pattern by 45° interleaves the holes and gives about 9.8 mm of wall. The orientation of the tool relative to the robot is then fixed by the pin positions on each face, so confirm that the resulting tool orientation suits the application. Hole radii are simplified here, so use actual drill and counterbore sizes in the final check.

### Verification and Commissioning

1. **Design checks:** bolt preload and slip margin at both interfaces, tilting-moment screening, FEA of thin or offset designs, and a stiffness check against accuracy requirements.
2. **Inspection:** CMM check of hole positions, centering fit, flatness, and pin hole size and position.
3. **Assembly:** clean faces, seat the pin and centering feature, tighten screws in a cross pattern to the specified torque in two or three passes, and apply torque stripe.
4. **Controller update:** enter the combined mass, CoG, and inertia (if supported), and the TCP including any spacer thickness or offset.
5. **Validation:** perform payload identification if the robot supports it, run a repeatability or tool-change test, and check for loosening after an initial duty cycle.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Overlapping counterbores and tapped holes | Thin walls, cracking, thread pull-out | Interleave patterns; check minimum wall |
| Screw too long for the robot's thread depth | Screw bottoms out; no clamping force | Calculate $L_s$; use the manufacturer's maximum length |
| Over-constraining with multiple tight pins | Binding, stress, difficult assembly | Use one pin with the spigot, or a diamond pin |
| Forgetting adapter mass and CoG | Payload overload, poor trajectory accuracy | Update payload data in the controller |
| Stacking multiple thin plates | Low stiffness, tolerance accumulation | Use a single machined part |
| Anodized faces with unknown friction | Joint slip under torque | Rely on pins for location and test torque capacity |
| Polymer insulators without metal sleeves | Creep and loss of preload | Use sleeves and compression limiters |
| No TCP update after adding a spacer | Wrong tool position | Re-teach or recalculate TCP |

### Design Checklist

- Robot flange and tool interface drawings reviewed, with centering gender and pin sizes confirmed
- Load cases defined, including dynamic and collision loads
- Hole patterns interleaved with adequate wall thickness
- Counterbore sizes match the fastener heads
- Screw length checked against thread depth
- Torque, screw grade, and locking method specified
- Material, finish, and thermal behavior reviewed
- GD&T drawing with a clear datum scheme
- Mass, CoG, and TCP data prepared for the controller
- Edges and protrusions reviewed for collaborative use

**Conclusion**

Adapter plates and spacers are small parts with a large influence on a robot cell's accuracy, payload capacity, and reliability. Good designs use the fewest interfaces, interleave patterns cleanly, preserve a single locating strategy, and keep mass and offset low. They are verified by bolted-joint analysis, inspection, and updated controller data. The numerical values in this article are indicative, so use the robot, fastener, and material manufacturers' data for final design.

**Related Topics**

- ISO 9409-1 flange pattern details and pin positions
- Bolted joint analysis for tool flanges (VDI 2230)
- Tool changer master and tool plates
- Force/torque sensor mounting and payload compensation
- Collision protection and breakaway devices
- TCP calibration and payload identification
- Cable and air routing through robot-to-tool interfaces
- GD&T for robot end-effector components
- Lightweight design and topology optimization for end-effectors