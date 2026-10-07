## Coil and Heavy Sheet Handling


### Overview

Steel and aluminum coils and heavy sheet or plate are among the densest unit loads in manufacturing. They appear in coil service centers, stamping and press-line feeding, roll-forming, tube mills, shipyards, structural fabrication, and plate-cutting cells. Handling tooling for these loads must:

- Carry very high masses (from tens of kilograms for small sheet blanks to many tonnes for coils and plate) within rated capacity.
- Protect surface quality, because scratches, magnetic marking, and edge damage can scrap high-value material.
- Retain the load against acceleration, tilt, and shock, including when the load is suspended.
- Fit the access constraints of coil cars, racks, uncoilers, press feeds, cutting tables, and trucks.
- Manage stored-energy hazards: a loosely wound or unstrapped coil can spring open, and a sheet can swing or slide.

Because payloads are usually beyond the rating of articulated robot arms, most coil and plate handling uses overhead cranes, hoists, manipulators, gantries, fork or ram attachments, and heavy-duty automated feeders. Robot-mounted end-effectors are more common for blanks, small sheet, and light-gauge stacks. In every case the load path, rated capacity, and applicable lifting-equipment rules govern the design.

### Material Forms and Terminology

| Term | Meaning | Handling Relevance |
| --- | --- | --- |
| Coil | Continuous strip wound on itself, with or without a mandrel | Cylindrical, can roll, has a bore (eye) |
| Eye | Inner bore of the coil | Preferred load path for hooks, mandrels, and arms |
| Eye-to-sky | Coil axis vertical, eye facing up | Common for storage and truck transport; accessible from above |
| Eye-to-side (eye-horizontal) | Coil axis horizontal | Common on uncoilers and coil cars |
| Outer wrap/tail | Last turn of the strip | Must stay restrained, since it can unwind |
| Banding/strapping | Steel or polyester straps around the coil | Retains the wound shape; not a lifting point unless specified |
| Slit coil, master coil | Narrow coils cut from a wide master coil | Slit coils are narrower and more prone to telescoping |
| Sheet/blank | Flat cut material, individual or stacked | Needs support across area; can flex |
| Plate | Thick, stiff flat material | Rigid, heavy, often handled with clamps or magnets |
| Bundle/lift | Stacked sheets or plates on a pallet or skid | Handled as a unit or destacked sheet by sheet |

Actual mass, dimensions, and strength come from the mill tag, order data, or weighing. Values should not be assumed.

### Coil Handling Tooling

#### C-Hooks

A C-hook is a C-shaped frame hung from a crane. One arm is passed through the coil eye, and the coil bears on that arm.

- **Load path:** mechanical bearing on the lower arm inside the eye (form closure).
- **Variants:** fixed or adjustable arm length, with or without a pad or sleeve, and designs for eye-to-side or eye-to-sky lifting.
- **Advantages:** simple, robust, and widely used for transport between storage, trucks, and coil cars.
- **Limitations:** the arm contacts the eye surface, so inner wraps can be marked. A hook arm that is too small in cross-section can cause eye damage, and one that is too large cannot enter the eye. Centering the center of gravity is required for stable lift.
- **Typical use:** horizontal-axis coil lifts, where the coil hangs with its axis along the arm.

#### Coil Tongs

Scissor-type tongs have two arms whose tips engage the coil. Closing force or weight acts to tighten the engagement.

- **Inner-diameter tongs:** the tips go in the eye and expand outward against the inner surface.
- **Outer-diameter tongs:** the tips grip the outside of the coil.
- **Self-tightening principle:** the lifting force pulls the arms to close, so grip force rises with load.
- **Limitations:** the tong tips can mark the strip, and loosely wound coils can deform. Tong geometry must match the coil's diameter range.

#### Coil Lifting Beams and Spreader Beams

A spreader or lifting beam with one or two hooks, pads, or mandrels spreads the load and keeps lifting angles controlled.

- Helps with long coils and wide slit coils that need two points of engagement.
- Reduces side loading on the crane hook and slings.

#### Internal Mandrels and Expanding Arbors

Mandrels expand into the coil eye and hold the coil by friction and positive contact with the eye surface.

- **Uses:** loading coils onto uncoilers, press-feed lines, and coil cars.
- **Expansion types:** mechanical segments, wedge-actuated, hydraulic, or pneumatic.
- **Advantages:** controlled engagement, good centering, and suited to automated loading.
- **Limitations:** the coil must have a sound eye, and the mandrel's expansion range must fit the eye diameter. Overexpansion can distort inner wraps.

#### Coil Cars and Coil Lifters

Hydraulic coil cars with V-saddles, lift tables, and ram lifters bring a coil to the uncoiler mandrel.

- **V-saddle:** the coil rests in a V-shaped cradle, with the reaction load shared between the two faces.
- **Coil car:** moves the coil from a loading position to the uncoiler axis and lifts it to mandrel height.
- **Ram:** a push device that moves the coil from the car onto the mandrel.
- **Hold-down arms:** retain the coil during the transfer.

#### Magnetic Lifting for Coils

Permanent, electro-permanent, or electromagnetic lifters grip the outer surface of a steel coil.

- Only suitable for ferromagnetic materials. Aluminum, copper, and austenitic stainless steel are not lifted magnetically.
- Rated capacity depends on the air gap, surface curvature, surface condition (scale, oil, paint, rust), and material thickness. Capacity usually falls on curved surfaces, so ratings must be checked for the actual geometry.
- Magnetic lifting alone depends on a power or magnet state, so electromagnet systems need backup power or a battery to avoid release on power loss. Many jurisdictions and standards require specific safeguards for magnetic lifters.
- Residual magnetization can remain in the material and may matter for downstream welding or processing.

#### Coil Orientation Changers (Upenders and Tilters)

Coils are often delivered eye-to-sky and used eye-to-side, or the reverse. A tilter or upender rotates the coil through 90 degrees.

- The coil is held in a cradle or between plates during rotation.
- During the rotation, the gravity vector moves relative to the tool, so retention must work at all angles.
- Rotation torque depends on the coil's moment of inertia and center of gravity.

#### Coil Banding and Strap Management

- Straps are cut after the coil is seated on the uncoiler, and the coil tail is controlled by a hold-down or peel-off device to prevent a sudden spring-open.
- Strap cutters, mechanical hold-downs, and automated strap removal are used in automated lines. Springback energy is a significant hazard, so personnel are kept clear.

### Heavy Sheet and Plate Handling Tooling

#### Vacuum Lifters

Large vacuum pads or beams lift sheet and plate by pressure differential.

- **Advantages:** no marking of the surface (with proper pads), works on non-magnetic materials such as aluminum, stainless steel, glass, and stone.
- **Limitations:** needs a sealed surface. Oil, scale, perforations, and rough surfaces reduce capacity. Capacity is lower on thin, flexible sheets that bend and peel away.
- **Safety:** vacuum lifters are commonly fitted with a reserve tank, a vacuum gauge, an audible alarm, and a vacuum-loss warning. Rated capacity includes a safety factor, and the manufacturer's data governs.
- **Typical use:** loading and unloading laser, plasma, and punch machines, stacking, and sheet-metal fabrication.

#### Magnetic Lifters and Magnetic Sheet Separators

- **Permanent magnet lifters** use a mechanical on/off handle. They carry rated loads on a flat steel surface.
- **Electro-permanent magnets** switch on and off with a pulse and then hold without power. They are widely used on robot end-effectors and gantries for blanks and plate.
- **Electromagnets** need continuous power.
- **Sheet separators (fanners):** magnets or air jets fan the top sheets of a stack apart to prevent double picks. Oiled sheets stick together, so separation is harder.
- **Capacity:** depends on material thickness. A thin sheet saturates only part of the magnet's field and carries less than the thick-plate rating. Magnet rating charts give the capacity by thickness and air gap.

#### Mechanical Plate Clamps

Plate clamps grip the plate edge with a cam or a screw.

- **Locking cam clamps:** the lifting force tightens the cam on the plate edge. They are widely used for vertical plate lifts, for turning plates, and for steel construction.
- **Horizontal-lift clamps:** designed for flat lifting, usually in pairs or fours with a spreader beam.
- **Limitations:** the clamp's rated thickness and hardness range must match the plate. Clamps mark the edge and are not suited to hardened plate or finished surfaces unless rated for it.

#### Sheet Grippers and Mechanical Clamping Frames

- Fork-style or frame grippers lift sheet from underneath at several points.
- **Edge-gripping frames** engage the sheet perimeter.
- **Large-format sheet:** thin sheet flexes under its own weight. A frame with multiple support points limits deflection and prevents creasing.

#### Fork, Ram, and Pallet-Lift Attachments

- **Fork lifters:** carry sheet bundles on skids. A lift-truck attachment with a clamp or a hold-down arm handles lifts of sheets.
- **Plate handling cassettes and shuttle towers:** automated storage towers lift sheets from a stack onto a machine table.
- Sheet bundles are often supported on timber or on skids so forks can enter.

#### Hybrid Tools

Combined vacuum and magnetic frames, or magnet plus mechanical edge stops, serve mixed materials and reduce risk. A mechanical edge stop that prevents sliding adds retention independent of friction or suction.

### Selection Matrix

| Method | Material Suitability | Surface Marking | Typical Payload Range | Failure Mode to Design Against |
| --- | --- | --- | --- | --- |
| C-hook | Coils with open eye | Low to medium (inner wraps) | Very high | Off-center lift, eye damage |
| Coil tongs | Coils with accessible eye or OD | Medium | High to very high | Slip on loose wraps |
| Expanding mandrel | Coils with sound eye | Low | High to very high | Eye distortion, loose coil |
| Magnetic (coil) | Ferromagnetic only | Low to medium | Low to very high | Air-gap loss, power loss |
| Vacuum lifter | Sealed sheet and plate | Very low | Low to high | Leakage, loss of vacuum |
| Electro-permanent magnet | Ferromagnetic sheet and plate | Low | Low to high | Thin-sheet saturation, double pick |
| Locking plate clamp | Plate with accessible edge | Medium (edge marks) | Medium to very high | Slip on thin or hard plate |
| Fork or cassette | Bundles and skids | Low | Medium to very high | Load shift, tipping |

### Mechanical and Force Analysis

**Crane hook and sling angle.** For a load of weight $W$ carried by $n$ legs at angle $\theta$ from the vertical, the tension in each leg of a symmetric rig is:

$$T=\frac{W}{n\cos\theta}$$

Larger sling angles from the vertical raise leg tension steeply. In practice, rigs with an angle of 60 degrees or more from vertical are avoided, and a spreader beam reduces the angle.

**C-hook arm bending.** Modeling the arm as a cantilever of length $L$ carrying the coil's load as a force $F$ at a distance $x$ from the support, the bending moment at the support is:

$$M=F\,x$$

The bending stress at the root of a section with section modulus $Z$ is:

$$\sigma=\frac{M}{Z}$$

Compare $\sigma$ with the allowable stress for the arm material with the applicable design factor. A realistic load is not a point load, since the coil bears over a contact length, so the actual load distribution and the applicable lifting-tackle design code govern. The shape of the eye also limits the arm cross-section.

**Coil center-of-gravity and tilt.** If the center of gravity of the load is offset by $e$ from the lifting line, the offset produces a moment that makes the load tilt:

$$M=m\,g\,e$$

Hanging loads self-level until the center of gravity is below the lift point, so offset leads to tilt rather than overturning moment. Tilt can cause the load to slide off a C-hook arm or out of tongs.

**Self-tightening tongs.** For tong arms with a pivot geometry that converts lifting force $W$ into a grip normal force $N$ at each tip, a simplified relation is:

$$N=\frac{W}{2}\,k_g$$

where $k_g$ is a geometric gain from the arm lengths, which depends on the actual tong design. The friction needed to prevent slip is:

$$\mu\,N\ge\frac{S\,W}{2}$$

so the tong geometry and the contact friction coefficient together must satisfy $\mu\,k_g\ge S$. Oil and dust on the strip reduce $\mu$, so verify the design with realistic friction values.

**Expanding mandrel holding force.** For radial pressure $p$ on the eye surface, engagement length $\ell$, and eye radius $r$, the friction force available against axial slip is:

$$F_{axial}=\mu\,p\,(2\pi\,r\,\ell)$$

The radial pressure must not exceed the coil's inner-wrap crush limit. Loosely wound coils have a low limit.

**Magnetic lifter derating.** For a magnet with rated capacity $Q_r$ at full contact on thick, clean, flat steel, the practical capacity is lower:

$$Q_{eff}=Q_r\,k_t\,k_g\,k_s$$

where $k_t$ is the thickness factor, $k_g$ the air-gap factor, and $k_s$ the surface and material factor. The factors come from the magnet manufacturer's data. In practice the effective capacity can be a small fraction of the rated value. For a lift that must be safe, apply a design factor to $Q_{eff}$, not to $Q_r$.

**Vacuum lifter capacity.** For $n$ pads of effective area $A$ at differential pressure $\Delta P$, in a lift where the load is held by normal force:

$$F_{hold}=n\,\Delta P\,A$$

For example, 4 pads of 300 mm diameter at 60 kPa give $A\approx0.0707\,\text{m}^2$ and a hold force of about 17 kN, or about 1.7 tonnes-force before any safety factor. Leakage, surface contamination, and edge overlap reduce the real value. For a load that is tilted or turned to the vertical, the holding mechanism shifts toward friction in shear and the capacity falls by the friction coefficient and the load angle. Ratings supplied by the lifter manufacturer should be used.

**Plate-edge clamp (cam type).** The clamp holds by wedging action. The needed ratio of tangential to normal force can be described with the cam's friction angle $\phi$:

$$\mu\ge\tan\phi$$

where $\phi$ is the cam's wedge angle to the radial. The design must ensure self-locking under the actual friction range, including oil and mill scale. The manufacturer's specified thickness and hardness range apply.

**Sheet deflection under self-weight.** For a sheet or plate supported at its ends as a beam of span $L$, uniform load $w$ per unit length, modulus $E$, and area moment of inertia $I$:

$$\delta_{max}=\frac{5\,w\,L^{4}}{384\,E\,I}$$

Thin sheet with a small $I$ deflects substantially over a long span. Picking points are then spread or distributed so the sheet does not buckle or peel from a vacuum pad.

**V-saddle reaction.** For a coil of weight $W$ resting in a V-saddle whose faces make an angle $\theta$ with the vertical, the load per face is:

$$R=\frac{W}{2\cos\theta}$$

**Tipping of an eye-to-sky coil.** A coil of outer radius $R_o$ with the center of gravity at height $h_{cg}$ tips under lateral acceleration $a$ when:

$$a>g\,\frac{R_o}{h_{cg}}$$

**Moment of inertia for upending.** For a hollow-cylinder coil with outer radius $R_o$, inner radius $R_i$, mass $m$, and length $L$, the moment of inertia about a transverse axis through its center is:

$$I=\frac{m}{12}\left(3\left(R_o^{2}+R_i^{2}\right)+L^{2}\right)$$

The torque to accelerate the rotation is $T=I\,\alpha$, plus the gravity torque from any offset.

### Sensing and Verification

- **Coil position and eye detection:** laser scanners or 3D vision locate the coil, its axis, and the eye center for mandrel or hook insertion.
- **Diameter, width, and mass:** laser distance sensors, load cells, or crane scales verify the load against the mill tag.
- **Load-cell lift verification:** weighing at the hook confirms mass before travel and detects overload.
- **Vacuum monitoring:** pressure sensors, gauges, and alarm thresholds detect leakage. A vacuum-loss alarm is generally mandatory on lifters.
- **Magnet state monitoring:** feedback sensors confirm that the magnet is engaged and has contact before lifting.
- **Sheet presence and double-pick detection:** inductive or optical sensors, thickness gauges, and weight checks.
- **Slip and tilt detection:** inclinometers or load shift detection during travel.
- **Tag and traceability:** barcode or RFID reading at defined stations links the load to its lot and heat number.

### Handling Variability and Damage Prevention

- **Eye size variation:** adjustable hooks, arbors with a wide expansion range, and sleeves or adapters for different eye sizes.
- **Loose or telescoped coils:** gentle lift, mandrel or cradle support, and support rings to avoid collapse of the wraps.
- **Surface protection:** polymer or rubber sleeves on hook arms, soft pads on tongs, and non-marking vacuum pads.
- **Edge protection:** edge guards and corner protectors where slings or straps contact the coil edge.
- **Oiled and coated surfaces:** oil lowers friction and magnet or vacuum capacity, and coatings can be scratched by contact.
- **Thin versus thick material:** the same tool can carry very different loads depending on thickness (especially magnets), so capacity checks are per material and gauge.
- **Temperature:** hot material near annealing or cutting lines can degrade rubber pads and magnets. Rated temperature limits for magnets, seals, and pads apply.

### Integration with Cranes, Manipulators, and Robots

- **Overhead cranes and hoists:** the dominant means for heavy coils and plate. Tools are lifting accessories, subject to regional lifting-equipment rules, with rated capacity, marking, inspection, and proof-load testing.
- **Manipulators and balancers:** pneumatic or hydraulic load balancers let an operator guide a heavy sheet or blank by hand while the load weight is carried by the manipulator.
- **Gantry robots and heavy-payload robots:** can handle blanks, stacks of sheet, and some small coils within the rated payload and moment limits. Tools are mounted on a tool plate with attention to the center of gravity offset from the flange.
- **Press-line automation:** destackers, blank washers, and shuttles feed blanks to presses. Magnetic or vacuum tooling with a sheet separator and double-blank detector is standard.
- **Uncoiler and decoiler loading:** coil cars or robots position the coil on the mandrel. The coil bore must be aligned with the mandrel axis, with lead-in tapers and compliance supporting insertion.
- **Laser and plasma cutting cells:** automated loading and unloading uses vacuum or magnetic frames or fork shuttles, and sorting of cut parts uses lighter-duty tools.
- **AGVs and automated storage:** coil handling on AGVs uses cradles or V-saddles, and sheet storage uses towers with fork shuttles.

### Safety, Hygiene, and Standards

- **Fail-safe retention:** hooks and mechanical clamps are preferred for heavy suspended loads because they hold without power. Vacuum and electromagnet systems need a backup (reserve tank, battery, and alarms), and many are paired with a mechanical backup for the load.
- **Rated load and design factors:** lifting accessories carry a working load limit set by the manufacturer under applicable codes. Never exceed the rating or lift loads with an off-center center of gravity beyond the stated limits. Standards for below-the-hook lifting devices (for example ASME B30.20 and ASME BTH-1 in North America) and machinery rules (for example the EU Machinery Directive and EN standards) may apply, and the applicable version depends on the jurisdiction.
- **Stored energy:** coils can spring open when straps are cut. Procedures keep personnel away from the coil and use hold-downs or restraint. Plates and sheets can slide or tip when released.
- **Crush and pinch hazards:** tongs, clamps, and tilters have pinch zones, so guarding, exclusion zones, and controlled speeds apply.
- **Suspended loads:** no one stands under a suspended load. Cell design includes exclusion zones and interlocks.
- **Robot cell safety:** safety functions are commonly assessed under ISO 13849-1 and robot-cell requirements under ISO 10218.
- **Magnetic fields:** strong magnets can affect pacemakers and other medical devices, and they attract tools, so signage and procedures apply.
- **Sharp edges and burrs:** sheet and plate edges cut. Gloves and edge guards are standard.
- **Inspection and maintenance:** inspection of hook arms, pivots, cams, pads, seals, vacuum filters, and magnet faces at intervals set by the manufacturer and the applicable rules.

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>C-Hook Lifting an Eye-to-Side Coil (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">C-Hook Lifting an Eye-to-Side Coil (svg_diagram)</text>
<circle cx="320" cy="48" r="10" fill="none" stroke="#37474f" stroke-width="3" />
<text x="340" y="52" font-family="sans-serif" font-size="11" fill="#222">Crane hook</text>
<line x1="320" y1="58" x2="320" y2="90" stroke="#37474f" stroke-width="3" />
<rect x="300" y="90" width="40" height="20" fill="#b0bec5" stroke="#37474f" />
<rect x="310" y="110" width="20" height="150" fill="#90a4ae" stroke="#37474f" />
<text x="352" y="170" font-family="sans-serif" font-size="11" fill="#222">C-hook column</text>
<rect x="310" y="260" width="200" height="16" fill="#90a4ae" stroke="#37474f" />
<text x="520" y="272" font-family="sans-serif" font-size="11" fill="#222">Lower arm</text>
<rect x="310" y="132" width="200" height="16" fill="#90a4ae" stroke="#37474f" />
<circle cx="410" cy="204" r="112" fill="#e3f2fd" stroke="#1565c0" stroke-width="3" />
<circle cx="410" cy="204" r="58" fill="#ffffff" stroke="#e65100" stroke-width="3" />
<text x="410" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1565c0">Coil wraps</text>
<text x="410" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#e65100">Eye (bore)</text>
<rect x="380" y="256" width="60" height="6" fill="#bcaaa4" stroke="#4e342e" />
<text x="410" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#4e342e">Arm sleeve</text>
<line x1="410" y1="220" x2="410" y2="300" stroke="#c62828" stroke-width="2" marker-end="url(#ar)" />
<text x="420" y="312" font-family="sans-serif" font-size="11" fill="#c62828">Coil weight bears on arm inside eye</text>
<text x="320" y="344" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Simplified schematic, side view; not to scale; the full coil and arm are not shown to proportion</text>
</svg>

```mermaid
flowchart TD
    A["Load to handle"] --> B{"Coil or flat sheet/plate?"}
    B -- Coil --> C{"Eye accessible and sound?"}
    C -- Yes --> D{"Automated loading onto uncoiler?"}
    D -- Yes --> E["Expanding mandrel via coil car or manipulator"]
    D -- No --> F["C-hook, tongs, or lifting beam on crane"]
    C -- No --> G{"Ferromagnetic and clean surface?"}
    G -- Yes --> H["Magnetic lifter with backup and derating check"]
    G -- No --> I["Cradle, V-saddle, or strap-based rigging"]
    B -- "Sheet or plate" --> J{"Ferromagnetic?"}
    J -- Yes --> K{"Thin sheet or thick plate?"}
    K -- "Thin sheet" --> L["Electro-permanent magnet with separator and double-pick check"]
    K -- "Thick plate" --> M["Magnet, locking plate clamp, or vacuum lifter"]
    J -- No --> N{"Sealed, non-porous surface?"}
    N -- Yes --> O["Vacuum lifter with reserve tank and alarm"]
    N -- No --> P["Edge clamp, frame, or fork cassette"]
```

### Example

The following illustrative Python snippet sizes a vacuum lifter, applies a magnetic derating chain, and checks a simple tilt condition for a coil. All values are illustrative, and the controller sequence is pseudocode because crane, magnet, and lifter interfaces vary by vendor. This is a design-check sketch, not a substitute for the manufacturer's rating or a certified lift plan.

```python
import math

G = 9.81

def vacuum_hold_force(n_pads, pad_diameter_m, delta_p_pa):
    area = math.pi * (pad_diameter_m / 2) ** 2
    return n_pads * delta_p_pa * area

def magnet_effective_capacity(rated_kg, k_thickness, k_airgap, k_surface):
    return rated_kg * k_thickness * k_airgap * k_surface

def coil_tips(accel, outer_radius_m, cg_height_m):
    return accel > G * outer_radius_m / cg_height_m

# Vacuum lifter check for a sheet
sheet_mass = 800.0
f_hold = vacuum_hold_force(4, 0.30, 60e3)
sf_vac = f_hold / (sheet_mass * G)

# Magnet derating check for a thin ferromagnetic sheet
rated_kg = 1000.0
eff_kg = magnet_effective_capacity(rated_kg, 0.5, 0.8, 0.9)
sf_mag = eff_kg / sheet_mass

# Coil tipping check (eye-to-sky)
tips = coil_tips(accel=1.5, outer_radius_m=0.6, cg_height_m=0.5)

print(f"Vacuum hold force: {f_hold:.0f} N")
print(f"Vacuum margin (hold / weight): {sf_vac:.2f}")
print(f"Magnet effective capacity: {eff_kg:.0f} kg")
print(f"Magnet margin (effective / load): {sf_mag:.2f}")
print(f"Coil tips at 1.5 m/s^2: {tips}")

def lift_sheet(crane, lifter, sensors, expected_mass_kg):
    crane.lower_to(sensors.sheet_pose())
    lifter.engage()
    if not lifter.vacuum_ok(threshold_pa=50e3):
        lifter.release()
        raise RuntimeError("Insufficient vacuum")
    crane.lift_slowly(50)  # mm, test lift and hold
    measured = sensors.hook_load_kg()
    if measured > 1.1 * expected_mass_kg:
        crane.lower_and_release()
        raise RuntimeError("Overload or double sheet")
    crane.travel(max_accel=0.5)  # m/s^2, limit swing and slip
```

**Output**



```
Vacuum hold force: 16965 N
Vacuum margin (hold / weight): 2.16
Magnet effective capacity: 360 kg
Magnet margin (effective / load): 0.45
Coil tips at 1.5 m/s^2: False
```

The vacuum lifter has a margin above 2 before any leakage allowance, which may be adequate or not depending on the applicable design factor. The magnet, rated at 1000 kg, falls to an effective 360 kg for this thin sheet and air gap, giving a margin of 0.45, which means the lift is unsafe as configured. This shows why capacity must be derated for thickness, gap, and surface and checked against the manufacturer's charts. The tipping check is a static estimate for a rigid body and ignores swing and dynamics.

**Key Points**

- Coils are lifted through the eye (C-hooks, mandrels, tongs), on the outside (magnets, OD tongs), or in cradles and V-saddles, and the choice depends on eye condition, surface sensitivity, and orientation.
- Sheet and plate are handled by vacuum, magnetic, mechanical edge clamp, or fork methods, chosen by material (ferromagnetic or not), thickness, surface condition, and marking tolerance.
- Magnetic and vacuum capacities are much lower than their headline ratings under real conditions (thin material, air gap, curved or oily surfaces, leakage), so derating is essential.
- Mechanical engagement (hooks, locking clamps) holds without power, which makes it the preferred base for suspended heavy loads, with magnets and vacuum backed by reserve power and alarms.
- Orientation (eye-to-sky versus eye-to-side) changes the load path, so tools and upenders must retain the load through the move.
- Stored energy in banded or wound coils and the hazards of suspended loads shape procedures as much as tool capacity does.
- Sensing for eye position, mass, vacuum or magnet state, double picks, and slip is part of a reliable system.
- Most heavy coil and plate tools are lifting accessories governed by regional lifting-equipment rules, with rated capacity and inspection requirements.

**Conclusion**

Coil and heavy sheet handling is a load-path and safety problem first and a gripping problem second. The coil eye, the coil exterior, the sheet face, and the plate edge each offer a different way to carry load, and each carries different risks to the material surface and to people. Mechanical engagement gives the most dependable retention, while magnetic and vacuum methods give speed and surface protection when they are sized with realistic derating and given backup. Force analysis, orientation planning, sensing, and lifting-equipment compliance turn a tool concept into a reliable and safe system. Capacities, friction values, and design factors should be taken from manufacturer data, applicable standards, and testing, since they vary with material, surface, temperature, wear, and jurisdiction.

**Related Topics**

- Electro-Permanent Magnetic Grippers and Sheet Separators
- Large-Area Vacuum Lifters and Reserve Systems
- Uncoiler Mandrels and Coil Car Design
- Blank Destacking and Double-Blank Detection
- Below-the-Hook Lifting Device Standards
- Load Balancers and Intelligent Assist Manipulators
- Coil Upenders and Tilters
- Press-Line Automation and Blank Feeding Tooling