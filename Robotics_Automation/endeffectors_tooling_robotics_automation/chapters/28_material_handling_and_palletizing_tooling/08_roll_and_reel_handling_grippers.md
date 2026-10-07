## Roll and Reel Handling Grippers


### Overview

Rolls and reels are wound or spooled unit loads of continuous material: paper, film, foil, nonwoven, textile, steel coil, wire, cable, tape, and label stock. They are heavy relative to their volume, they are cylindrical, so they roll, and their surfaces are often delicate. Roll and reel handling grippers must:

- Acquire the roll without damaging the outer wraps, edges, or core.
- Retain it against acceleration, tilt, and shock, including when the axis orientation changes between horizontal and vertical.
- Fit the access constraints of stands, racks, unwinds, and pallets.
- Release it with controlled placement on a core chuck, shaft, cradle, or pallet.

The gripping method follows from one question: which surface of the roll can safely carry load? The options are the core bore, the core ends, the outer surface, or the roll's base.

### Roll Geometry and Terminology

| Term | Meaning | Handling Relevance |
| --- | --- | --- |
| Core | Hollow tube (paperboard, plastic, or steel) on which the web is wound | Strongest structural feature of most rolls; preferred load path for internal grippers |
| Core inner diameter | Bore of the core (common sizes include 76 mm (3 in), 152 mm (6 in), and 254 mm (10 in)) | Sets the size of expanding mandrels and shafts |
| Outside diameter | Diameter of the wound roll | Sets the reach, cradle, and clamp-arm stroke |
| Face width | Axial length of the roll | Sets the gripper width and number of contact points |
| Wound-in tension | Radial stiffness of the wound layers | Soft rolls deform under clamp force; hard rolls tolerate more |
| Telescoping | Axial shifting of layers in a wound roll | Damage mode caused by shock or edge loads |
| Roll "blocking" | Adhesion between wraps | Can raise the needed lift or release force for film and label stock |

Roll mass depends strongly on material and size: from a few kilograms for narrow label or film rolls to several tonnes for paper rolls and steel coils. Data sheets and roll tags provide the actual mass, and values should not be assumed.

### Roll Orientation and Access

Rolls are stored and moved in three common orientations:

- **Eye-to-sky (vertical axis):** the roll stands on its end. This is common for paper rolls in warehouses and for steel coils. The core bore faces upward and is accessible from the top.
- **Eye-to-side (horizontal axis):** the roll lies on its curved surface, resting on a cradle or saddle. This is common at unwinds and in racks.
- **Tilted or transitional:** a tool that rotates a roll from vertical to horizontal (an upender) changes the load direction on the gripper during the move.

A gripper often has to support both orientations, so the retention design must work as the gravity vector rotates relative to the tool.

### Gripping Strategies

#### Internal Core Grippers (Expanding Mandrels and Core Plugs)

A mandrel is inserted into the core bore and expanded against the inner wall.

- **Load path:** radial friction (and in some designs, positive engagement) between the mandrel and the core inner surface.
- **Expansion mechanisms:** pneumatic bladders, expanding segments (lugs or leaves) driven by a wedge or cam, mechanical chucks, and hydraulic expansion.
- **Advantages:** does not touch the outer surface, so delicate film and paper are protected; compact side access; works for narrow stacks of rolls in a rack.
- **Limitations:** the core must be structurally sound. Crushed, split, or very thin-walled cores limit force. Core inner diameter variation requires an adjustable or multi-size mandrel.
- **Uses:** rolls on stands and unwinds, vertical roll stacks, and film or paper loading.

#### Core-Engaging Fork or Cone Tools

Tapered cones or plugs seat in the core ends and carry the roll between two supports, similar to a lathe center.

- Axial clamp force holds the roll. The cone taper centers the roll automatically.
- Good for precise roll axis alignment on a shaft-less unwind.
- Needs access to both ends of the roll.

#### Outer-Diameter (OD) Clamp Grippers

Opposing arms or pads wrap the cylindrical surface of the roll.

- **Load path:** friction from clamping the outer surface, often supplemented by arm geometry that cradles the lower half (a form-closed saddle).
- **Arm types:** parallel-closing arms, V-shaped or curved arms, and rotating clamp heads.
- **Pad materials:** polyurethane, rubber, or textile-covered pads. Pads should be soft and wide to spread contact pressure.
- **Limitations:** clamping can deform soft or loosely wound rolls, mark the outer wrap, and crush the core. Clamp force must stay within the roll's crush limit.
- **Uses:** rolls in transit, packaged and wrapped rolls, tissue and paper rolls with robust outer wraps, and pipes or poles that behave like rolls.

#### Cradle, Saddle, and V-Block Support

The roll rests in a shaped cradle with a retaining arm or strap.

- **Load path:** form closure under gravity. The cradle takes the weight, and a retention element prevents roll-off during acceleration.
- **Advantages:** very low surface pressure and no clamp force on the roll.
- **Limitations:** the cradle must match the roll's diameter range, and the roll must be on a surface that can be approached from below or beside.
- **Uses:** heavy paper rolls, textile beams, and wire reels on racks.

#### Vacuum Gripping

Vacuum cups or a vacuum pad grip the outer surface or the flat end face.

- **End-face vacuum:** the flat end of an eye-to-sky roll can be lifted with a vacuum pad if the surface is sealed. Porous end faces (paper edges, exposed wraps) leak badly.
- **Side vacuum:** a contoured pad matched to the roll curvature. Capacity depends on how well the pad seals on a curved, sometimes porous, surface.
- **Typical use:** wrapped, packaged, or sealed rolls and film rolls with a continuous surface.

#### Spindle, Shaft, and Chuck-Based Tools

Rolls on a shaft or spool (wire, cable, tape, textile) are handled by gripping the shaft or flanges.

- **Shaft gripper:** jaws clamp the shaft ends.
- **Flange gripper:** fingers hook behind the reel flange.
- **Reel carriers:** forks engage the flange edges or shaft bore.
- **Uses:** cable and wire reels, bobbins, and textile beams.

#### Needle and Barbed Grippers

Fine needles engage the outer wraps or the core.

- Suitable only where marking is acceptable (some wrapping-paper wraps, unprinted packaging).
- Not used on delicate film, foil, or pre-printed rolls.

#### Coil-Specific Tools: C-Hook and Tong

For steel coils, which are typically handled vertically (eye-to-sky) or horizontally:

- **C-hook:** a C-shaped frame with a lower arm that passes through the coil bore, and the coil bears on the arm.
- **Coil tongs:** scissor-like arms engage the coil inner diameter or outer diameter.
- **Magnetic lifters:** can lift a steel coil by its outer surface, subject to magnet rating for the air gap, surface condition, and coil mass.
- These tools are usually crane- or hoist-mounted rather than robot-mounted, because of the payloads. Rated load, lifting-tackle standards, and a certified safety factor apply.

### Selection Matrix

| Method | Load Path | Surface Damage Risk | Core Dependence | Typical Payload Range | Access Needed |
| --- | --- | --- | --- | --- | --- |
| Expanding mandrel | Core friction | Very low (outer surface untouched) | High | Low to very high | Core bore |
| Core cone/plug (both ends) | Axial clamp | Very low | High | Low to high | Both ends |
| OD clamp | Outer friction + geometry | Medium to high | Medium | Low to high | Sides |
| Cradle/saddle | Form closure | Low | Low | Low to very high | Underside |
| Vacuum | Pressure differential | Low | None | Low | Surface (end or side) |
| Shaft/flange tool | Mechanical engagement | None to the roll body | Low | Medium to high | Shaft or flange |
| Coil C-hook/tong | Mechanical engagement | Low to medium | Low | Very high | Coil bore or OD |

### Mechanical and Force Analysis

**Mandrel holding force.** For a mandrel of radius $r$ (core inner radius), length of engagement $\ell$, radial pressure $p$ on the core bore, and friction coefficient $\mu$, the friction force resisting axial slip is:

$$F_{axial}=\mu\,p\,(2\pi\,r\,\ell)$$

The friction torque resisting rotation is:

$$T=\mu\,p\,(2\pi\,r\,\ell)\,r$$

For a roll of mass $m$ held with its axis horizontal, the core also carries a bending load, and the mandrel must resist a moment from the offset roll center of gravity if the mandrel is short relative to the roll width. Core crush strength limits the usable $p$. Expansion pressure should stay below the core's rated radial crush strength, which varies with core material, wall thickness, and moisture.

**OD friction clamp.** For two opposing pads, friction coefficient $\mu$, roll mass $m$, peak acceleration $a$, and safety factor $S$, the required normal force per pad when the roll is clamped on a horizontal axis and carried by friction alone is:

$$N=\frac{S\,m\,(g+a)}{2\,\mu}$$

For example, a 200 kg roll with $\mu=0.5$, $S=2$, and $a=3\,\text{m/s}^2$ needs about 5.1 kN per pad. A clamp that wraps below the roll centerline adds form closure, reducing the friction needed. High clamp force can exceed the roll crush limit, so the V-shaped or cradle arm geometry is often preferred to increase the supported fraction of the weight.

**Contact pressure on the outer wrap.** For a pad with contact area $A_c$:

$$P_c=\frac{N}{A_c}$$

The pressure must stay below the roll's compressive limit for the roll material and wound-in tension. Soft rolls (low wound-in tension) need larger pad areas and lower clamp force.

**Cradle (V-block) load distribution.** For a cylinder of weight $W$ resting in a V-block with half-angle $\theta$ between each face and the vertical axis, the reaction on each face is:

$$R=\frac{W}{2\cos\theta}$$

A narrower V (smaller $\theta$) places more reaction load on each face but centers the roll more positively. A wider V reduces face loads and lowers centering.

**Vacuum on a curved surface.** The ideal holding force of $n$ cups of area $A$ at differential pressure $\Delta P$ is $n\,\Delta P\,A$ in the normal direction. When the roll is held vertical-axis from a side face, the capacity is limited by friction in shear:

$$F_{shear}=n\,\mu\,\Delta P\,A$$

Leakage through porous wraps and poor sealing on a curved surface reduce capacity substantially, so contoured pads or sealing skirts are used and the result should be tested.

**Tipping and rolling during transport.** A roll resting on a cradle with its axis horizontal can roll if lateral acceleration exceeds what the cradle geometry and retention arm resist. The roll-off acceleration depends on cradle geometry, retention position, and friction, and should be determined by calculation for the specific tool and verified by test. An eye-to-sky roll of height $h$ and base radius $R_b$ tips when:

$$a>g\,\frac{R_b}{h_{cg}}$$

where $h_{cg}$ is the height of the center of gravity above the base. Tall, narrow rolls on a vertical axis tip more easily than wide ones.

**Unbalanced inertia during orientation change.** When a gripper rotates a roll about a transverse axis, the required torque includes the roll's moment of inertia about that axis. For a solid cylinder of mass $m$, radius $R$, and length $L$, rotating about a transverse axis through its center:

$$I=\frac{m}{12}\left(3R^{2}+L^{2}\right)$$

A hollow-core roll has a lower moment of inertia than a solid cylinder of the same outside size, so this formula is a conservative upper-bound estimate for a roll with a small core. Rolls with heavy cores or unusual density distributions require actual values.

### Sensing and Verification

- **Roll presence and pose:** photoelectric sensors, laser line scanners, or 3D vision locate the roll and measure its diameter and axis position.
- **Core position and bore detection:** vision or tactile sensing finds the bore center for mandrel insertion. Core damage (crushed or split ends) should be flagged before insertion.
- **Diameter and width measurement:** laser or ultrasonic sensors set the gripper stroke or cradle position.
- **Grip confirmation:** pressure monitoring of a bladder mandrel, position feedback of expanding segments, or motor current for electric clamps.
- **Mass verification:** load cells or wrist force-torque sensing confirm mass against the roll tag value and detect double picks or the wrong roll.
- **Roll identification:** barcode or RFID labels read at a defined orientation. Roll tags usually carry grade, mass, and lot data.
- **Slip detection:** monitoring of load signals during lift to detect roll shifting inside the grip.
- **Vacuum monitoring:** pressure or flow switches for vacuum pads.

### Handling Variability and Damage Prevention

- **Core size variation:** adjustable-diameter mandrels or multi-size adapters. A quick-change tool plate swaps mandrels by core size.
- **Out-of-round or telescoped rolls:** compliant mounts and wide-stroke arms accommodate shape error.
- **Soft rolls:** large soft pads, low clamp force, and core or cradle gripping instead of OD clamping.
- **Edge protection:** pads and arms should avoid roll edges, since edge damage affects the usable web.
- **Contamination and dust:** paper dust can reduce friction and foul sensors and vacuum filters.
- **Static:** film and nonwoven rolls can carry static charge that attracts dust and can affect handling. Ionizers may be required.
- **Motion profiles:** roll handling often needs gentle acceleration and jerk limits to prevent telescoping and wrap shift. Limits depend on material, wound tension, and roll size.

### Integration with Robots and Handling Equipment

- **Robot payload and moment:** the roll mass plus the gripper mass and the offset center of gravity must stay within the robot's rated payload and moment limits. The center of gravity of a long roll can sit far from the flange.
- **Gantry and cobot-scale tools:** small narrow rolls (label, tape, film) suit collaborative or small industrial robots. Large paper rolls and coils generally call for gantries, roll-handling manipulators, cranes, or fork attachments.
- **Roll clamps on lift trucks:** fork-mounted clamps with rotating heads are widely used for paper-roll warehousing. They are rated per attachment and load center, and the rating plate governs.
- **Unwind and reel stand loading:** a robot or manipulator positions the roll onto a shaft or between chucks. Alignment tolerance is tight because the shaft must enter the core, and lead-in tapers and compliance help.
- **Palletizing and packaging of rolls:** rolls are palletized in layers with a roll-specific pattern. Wrapped rolls may be stacked eye-to-sky, and stretch wrap and pad layers add stability.

### Safety, Hygiene, and Materials

- **Fail-safe retention:** mandrels and clamps should hold if power or air is lost. Spring-set or mechanically locked mandrels, self-locking clamp mechanisms, and check valves in pneumatic circuits are common. Vacuum tools alone are generally not adequate for heavy suspended rolls without a mechanical backup. Safety functions are commonly assessed under ISO 13849-1 and robot-cell safety under ISO 10218.
- **Suspended and overhead loads:** lifting attachments are subject to lifting-equipment regulations and standards that vary by region, and rated capacity, proof testing, and inspection intervals apply.
- **Crush and pinch hazards:** large clamp arms and rotating heads create pinch zones. Guarding and safe speed or force limits are typically required.
- **Rolling load hazard:** a released or dropped roll can roll a long distance, so chocks and floor design matter.
- **Food, pharmaceutical, and cleanroom settings:** washdown-rated and low-particle designs, plus smooth, crevice-free materials.
- **Pad and mandrel wear:** friction elements wear and should be inspected, since friction loss directly reduces holding capacity.

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Expanding Mandrel Core Gripper, Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">Expanding Mandrel Core Gripper, Cross-Section (svg_diagram)</text>
<rect x="40" y="130" width="60" height="80" fill="#cfd8dc" stroke="#37474f" />
<text x="70" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Tool plate</text>
<rect x="100" y="160" width="330" height="20" fill="#90a4ae" stroke="#37474f" />
<text x="270" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Mandrel body</text>
<rect x="190" y="146" width="40" height="14" fill="#78909c" stroke="#37474f" />
<rect x="190" y="180" width="40" height="14" fill="#78909c" stroke="#37474f" />
<rect x="300" y="146" width="40" height="14" fill="#78909c" stroke="#37474f" />
<rect x="300" y="180" width="40" height="14" fill="#78909c" stroke="#37474f" />
<text x="270" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Expanding segments</text>
<rect x="170" y="110" width="190" height="36" fill="#ffe0b2" stroke="#e65100" />
<rect x="170" y="194" width="190" height="36" fill="#ffe0b2" stroke="#e65100" />
<text x="265" y="248" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#e65100">Core wall</text>
<rect x="150" y="74" width="230" height="36" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<rect x="150" y="230" width="230" height="36" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="265" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">Roll wraps</text>
<text x="265" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">Roll wraps</text>
<line x1="210" y1="168" x2="210" y2="122" stroke="#c62828" stroke-width="2" marker-end="url(#arw)" />
<line x1="210" y1="172" x2="210" y2="218" stroke="#c62828" stroke-width="2" marker-end="url(#arw)" />
<text x="220" y="294" font-family="sans-serif" font-size="11" fill="#c62828">Radial expansion presses the segments against the core bore</text>
<text x="320" y="324" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Simplified schematic; not to scale</text>
</svg>

```mermaid
flowchart TD
    A["Roll or reel to handle"] --> B{"Sound core available and bore accessible?"}
    B -- Yes --> C{"Outer surface delicate?"}
    C -- Yes --> D["Expanding mandrel or core cone"]
    C -- No --> E["Mandrel or OD clamp, chosen by access"]
    B -- No --> F{"Reel on shaft or with flanges?"}
    F -- Yes --> G["Shaft or flange gripper"]
    F -- No --> H{"Heavy roll or steel coil?"}
    H -- Yes --> I["Cradle, C-hook, tong, or magnetic lifter on crane or manipulator"]
    H -- No --> J{"Sealed continuous surface and light load?"}
    J -- Yes --> K["Contoured vacuum pad with mechanical backup"]
    J -- No --> L["Wide soft OD clamp with limited force"]
```

### Example

The following illustrative Python snippet sizes an OD clamp and a mandrel for a roll, compares their margins, and outlines a pick sequence. Values are illustrative, and the sequence is pseudocode because controller and tool interfaces vary by vendor.

```python
import math

G = 9.81

def od_clamp_force(mass_kg, accel, mu, safety_factor, pads=2):
    return safety_factor * mass_kg * (G + accel) / (pads * mu)

def mandrel_axial_capacity(radial_pressure_pa, core_radius_m, engage_len_m, mu):
    area = 2 * math.pi * core_radius_m * engage_len_m
    return mu * radial_pressure_pa * area

mass = 200.0
accel = 3.0
n_pad = od_clamp_force(mass, accel, mu=0.5, safety_factor=2.0)

core_r = 0.0762   # 152 mm bore, radius in m
engage = 0.15     # m
p_radial = 300e3  # Pa
f_axial = mandrel_axial_capacity(p_radial, core_r, engage, mu=0.4)
weight = mass * G

print(f"OD clamp normal force per pad: {n_pad:.0f} N")
print(f"Mandrel axial friction capacity: {f_axial:.0f} N")
print(f"Roll weight: {weight:.0f} N")
print(f"Mandrel capacity / weight: {f_axial / weight:.1f}x")

def pick_roll(robot, tool, sensors, expected_mass_kg):
    pose = sensors.core_bore_pose()
    robot.move_to(pose.approach)
    robot.insert_along_axis(pose, speed=0.05)  # m/s, compliant insertion
    tool.expand(pressure_limit_pa=300e3)
    if not tool.pressure_stable():
        tool.release()
        raise RuntimeError("Mandrel not seated")
    robot.lift_slowly(10)  # mm, test lift
    measured = sensors.wrist_mass_kg()
    if abs(measured - expected_mass_kg) > 0.1 * expected_mass_kg:
        robot.lower_and_release()
        raise RuntimeError("Mass mismatch: wrong roll or slip")
    robot.move_with_profile(max_accel=accel, max_jerk=10.0)
```

**Output**



```
OD clamp normal force per pad: 5116 N
Mandrel axial friction capacity: 8150 N
Roll weight: 1962 N
Mandrel capacity / weight: 4.2x
```

The mandrel holds the roll without touching the outer surface. The check compares only axial friction capacity against weight for a vertical-axis lift, so a horizontal-axis hold must also be checked for the bending moment on the core, and the 300 kPa radial pressure must be confirmed against the core's rated crush strength.

**Key Points**

- The gripping interface is chosen by which roll surface can safely bear load: core bore, core ends, outer surface, base, or shaft and flanges.
- Expanding mandrels protect delicate outer surfaces but depend on a sound core and a known bore diameter.
- OD clamps need much higher normal force than the weight alone suggests, and they risk crushing soft rolls or marking wraps. Cradle-style arms add form closure and reduce the force required.
- Vacuum is limited on curved or porous surfaces, and heavy suspended rolls need a mechanical backup.
- Roll orientation (eye-to-sky versus eye-to-side) changes the load direction, so retention must work through the whole move.
- Tipping, rolling, telescoping, and wrap shift limit motion profiles as much as grip capacity does.
- Steel coils and large paper rolls usually require crane, manipulator, or fork-attachment tooling rated for the load.
- Sensing for core position, diameter, mass, and slip is part of a reliable design.

**Conclusion**

Roll and reel handling grippers are selected around the roll's structure and sensitivity. The core is the strongest feature of most rolls and usually the best load path, which is why expanding mandrels and core cones are widely used for delicate or high-value material. When the core is unavailable or the roll is too heavy, cradles, outer-diameter clamps, shaft or flange tools, and coil-specific hooks take over. Force analysis, orientation planning, and sensing turn the choice into a reliable system. Verify friction coefficients, core crush limits, and rated capacities against material data and testing, since they vary with roll material, humidity, wear, and contamination.

**Related Topics**

- Expanding Mandrel and Air Shaft Design
- Roll Clamp Attachments for Lift Trucks
- Coil Handling Tools: C-Hooks, Tongs, and Magnetic Lifters
- Unwind and Reel Stand Loading Automation
- Curved-Surface Vacuum Pad Selection
- Roll Upenders and Orientation-Change Mechanisms
- Wire and Cable Reel Handling
- Safety and Lifting-Attachment Standards for Heavy Loads