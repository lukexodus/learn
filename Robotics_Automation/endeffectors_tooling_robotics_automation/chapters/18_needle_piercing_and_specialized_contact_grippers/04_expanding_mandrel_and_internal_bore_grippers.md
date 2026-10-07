## Expanding Mandrel and Internal Bore Grippers


### Overview

Expanding mandrel and internal bore grippers hold a workpiece from the inside. A gripper body is inserted into a bore, hollow shaft, tube, core, or cylindrical cavity, and then expands radially so that its outer surface presses against the inner wall. Holding force comes from friction between the expanded gripping surface and the bore wall, and in some designs from a mechanical form fit against a shoulder, groove, or lip.

Internal gripping is chosen when the outer surface of the part must remain free (for machining, painting, inspection, or coating), when external access is blocked, or when the part is thin-walled, hollow, or cylindrical and an outside clamp would deform or mark it.

The family includes several distinct technologies:

1. **Segmented expanding collet or jaw grippers**: rigid fingers or segments spread outward by a wedge, cone, or cam (the same principle as an internal-diameter chuck).
2. **Tapered (conical) expanding mandrels**: a split sleeve is driven up a taper so it expands uniformly.
3. **Elastomeric (bladder or bellows) grippers**: an elastomer sleeve expands under compressed air, hydraulic pressure, or axial compression.
4. **Hydraulic expansion mandrels**: a thin metal sleeve expands under oil pressure, giving very high concentricity.
5. **Inflatable bladder grippers**: a soft, compliant bladder inflates inside the bore and conforms to irregular internal geometry.
6. **Collapsible spring or wire-cage grippers**: a lattice or spring structure is compressed, inserted, and released to press outward.
7. **Air shafts and differential shafts** for roll and core handling: expanding lugs, strips, or bladders grip the inside of paper, film, or textile cores.

**Key Points**

- Holding capacity depends on radial contact pressure, friction coefficient, and contact area, not on the diameter alone.
- The gripper must fit the bore with small insertion clearance, then expand to full contact, so the usable bore tolerance range is a primary specification.
- Rigid mandrels give accuracy and high torque capacity, while elastomeric and bladder designs give compliance and tolerate wider diameter variation.
- Wall-thickness, bore-wall material, and surface finish limit the safe radial pressure before the part deforms or is damaged.
- Load direction matters: torque, axial force, and bending moment are each resisted differently, and validation should be done experimentally for the actual bore condition.

### Operating Principle

The gripper is inserted with clearance, actuated to expand, and then loaded. The expansion mechanism converts an actuation input (axial stroke, pressure, or rotation) into radial displacement and contact pressure.

```mermaid
flowchart TD
    A["Align gripper axis with bore axis"] --> B["Insert gripper to depth stop"]
    B --> C["Actuate expansion (axial stroke, pressure, or rotation)"]
    C --> D["Radial contact pressure develops"]
    D --> E{"Grip confirmed? (pressure, stroke, or force check)"}
    E -- "No" --> C
    E -- "Yes" --> F["Lift, rotate, or transport"]
    F --> G["Place or machine part"]
    G --> H["Release: retract expansion actuator"]
    H --> I["Radial clearance restored"]
    I --> J["Withdraw gripper from bore"]
```

### Mechanics of Internal Gripping

#### Contact Pressure and Friction

Assume a uniform contact pressure $p$ between the gripper and the bore wall of diameter $D$ over an engaged length $L$. The contact area is

$$A = \pi D L$$

and the radial force distributed around the circumference is $p A$. Friction limits the transmitted loads.

The axial holding force (resisting pull-out or push-in) is

$$F_{ax} = \mu \, p \, \pi D L$$

The transmissible torque about the bore axis is

$$T = \mu \, p \, \pi D L \cdot \frac{D}{2} = \frac{\mu \, p \, \pi D^2 L}{2}$$

where $\mu$ is the effective friction coefficient between the gripper surface and the bore wall. A design safety factor is

$$SF = \frac{F_{hold}}{F_{load}}$$

Because friction is uncertain (oil, coolant, oxide, or surface finish can change it substantially), design with a conservative $\mu$ and verify by test. [Inference: typical dry steel-on-steel values near 0.1 to 0.2 for lubricated surfaces and 0.15 to 0.4 for dry or knurled surfaces are starting estimates only, since real values vary widely with surface condition.]

#### Combined Loading

When axial force $F$ and torque $T$ act together, the friction limit is shared. A common conservative check treats the combined tangential demand as a vector sum:

$$\sqrt{\left(\frac{F}{F_{ax,max}}\right)^2 + \left(\frac{T}{T_{max}}\right)^2} \leq \frac{1}{SF}$$

Overhung loads and bending moments (for example, a long part gripped by a short mandrel) concentrate contact pressure at the bore mouth, so keep the engaged length long relative to the overhang, and treat the bending case separately.

#### Wedge and Taper Mechanics

For a tapered expanding mandrel with a half-angle $\alpha$ (the wedge angle measured from the mandrel axis), an axial actuator force $F_a$ produces a radial force approximately

$$F_r \approx \frac{F_a}{\tan(\alpha + \varphi)}$$

where $\varphi = \arctan(\mu_w)$ is the friction angle at the wedge interface with wedge friction coefficient $\mu_w$. Smaller taper angles give larger force multiplication (mechanical advantage) but longer stroke per unit of radial expansion. A shallow angle may become self-locking if $\alpha < \varphi$, which keeps the gripper expanded after actuator force is removed but can make release harder and may need a positive retraction force or a pull-back mechanism.

The radial expansion produced by an axial stroke $s$ on a taper is

$$\Delta r \approx s \tan\alpha$$

#### Elastomeric and Pressurized Expansion

For a thin-walled cylindrical bladder or sleeve at internal gauge pressure $P$, the contact pressure against a rigid bore is approximately equal to the pressure transmitted through the membrane (less any membrane stiffness losses). The contact pressure is then

$$p \approx P - p_{membrane}$$

where $p_{membrane}$ is the pressure needed to stretch the sleeve against its own stiffness. For a hydraulic expansion mandrel, the gripping pressure is limited by the sleeve yield and the bore wall, and can reach hundreds of bar in machining chucks. [Inference: usable pressure and diameter range depend on the sleeve design and material, so use the manufacturer's rated values.]

For an axially compressed rubber sleeve (a "compression" expanding gripper), an axial compression $\delta$ of a sleeve of length $L_s$ makes the sleeve bulge radially. With an incompressible-rubber approximation, volume conservation gives

$$\Delta r \approx \frac{r \, \delta}{2 L_s}$$

for small strains. This shows that rubber sleeves expand by a small fraction of their diameter, so they suit tight bore tolerances rather than large diameter range.

#### Bore Wall Stress Check

The gripper must not overstress or permanently deform the workpiece. For a thick-walled cylinder with bore radius $a$, outer radius $b$, and internal pressure $p$, the maximum hoop stress at the bore surface (Lamé equation) is

$$\sigma_{\theta,max} = p \, \frac{b^2 + a^2}{b^2 - a^2}$$

For thin-walled tubes, this reduces approximately to

$$\sigma_\theta \approx \frac{p \, a}{t}$$

where $t$ is wall thickness. Compare $\sigma_\theta$ with the yield strength of the workpiece divided by an appropriate safety factor. Thin-walled parts (tubes, sleeves, plastic cores) can ovalize or buckle well below yield, so also evaluate roundness distortion after clamping if the application is precision machining.

### Gripper Architectures

#### Segmented Collet and Jaw Grippers

Three or more radially moving jaws or a slotted (split) collet spread against the bore. A draw bar, piston, or cam ring supplies the expansion force.

- Advantages: high force and torque, positive location, robust, repeatable.
- Limitations: contact is concentrated at the jaw segments, which can mark soft material or cause slight out-of-round distortion. The usable diameter range is small unless jaws are changeable.

#### Tapered Expanding Mandrel

A hardened tapered core drives a slotted sleeve outward as it is drawn axially. The sleeve contacts the bore over a large, nearly continuous area.

- Advantages: excellent concentricity, high torque capacity, strong force multiplication.
- Limitations: needs axial stroke, can self-lock, and is sensitive to taper wear and contamination.

#### Hydraulic Expansion Mandrel

A thin-walled sleeve is separated from the body by a sealed fluid chamber. Tightening a piston or screw pressurizes the fluid, expanding the sleeve uniformly around the full circumference.

- Advantages: very high concentricity (often used for finishing and inspection), uniform contact pressure, vibration damping.
- Limitations: narrow expansion range, leakage risk, temperature sensitivity of the fluid.

#### Elastomeric Sleeve and Bellows Grippers

A rubber or polyurethane sleeve expands under axial compression or fluid pressure.

- Advantages: gentle, conforming contact, sealing capability, tolerant of minor bore imperfections.
- Limitations: lower force, creep and wear of the elastomer, temperature and chemical limits.

#### Inflatable Bladder Grippers

A soft bladder (silicone, rubber, or fabric-reinforced) is inserted collapsed and inflated with air or fluid. The bladder conforms to irregular bores and tapered or stepped cavities.

- Advantages: handles diameter variation and non-round bores, very gentle, lightweight, low cost.
- Limitations: pressure supply needed to hold, possible slip under high torque, puncture risk, and lower positioning accuracy.

#### Collapsible Cage and Spring Grippers

Braided wire tubes, spring coils, or lattice structures are compressed axially or radially, inserted, and released to expand. Some braided designs tighten as an axial pull increases, similar to a finger-trap or Chinese finger-cuff mechanism.

- Advantages: passive, self-tightening under load, simple.
- Limitations: force is limited by geometry, and release requires reversing the load.

#### Air Shafts and Differential Shafts

Widely used in web-handling and core-handling machines, these shafts carry expanding lugs, bladders, or friction strips that grip the inside of a cardboard, plastic, or metal core. Actuation is by compressed air or by differential rotation.

- Advantages: quick core changeover, uniform hold, minimal core damage.
- Limitations: limited to cores with suitable inner-diameter range and wall strength.

### Comparison of Expansion Methods

| Method | Typical Actuation | Concentricity | Force / Torque | Bore Tolerance Range | Gentleness |
| --- | --- | --- | --- | --- | --- |
| Segmented collet or jaw | Pneumatic, hydraulic, or mechanical draw bar | Good | High | Narrow (changeable jaws extend range) | Low to moderate |
| Tapered expanding mandrel | Axial draw or cam | Excellent | Very high | Narrow | Moderate |
| Hydraulic expansion mandrel | Piston or screw pressurizing fluid | Excellent | High | Very narrow | High |
| Elastomeric sleeve | Axial compression or pressure | Moderate | Low to moderate | Moderate | High |
| Inflatable bladder | Compressed air or fluid | Low to moderate | Low | Wide | Very high |
| Cage or spring | Passive or axial pull | Low | Low | Moderate | High |
| Air shaft (lugs or strips) | Compressed air | Moderate | Moderate | Moderate | Moderate to high |

### Interface Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 360" width="580" height="360" font-family="sans-serif" font-size="12">
<title>Tapered Expanding Mandrel Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="580" height="360" fill="#ffffff" />
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111">Tapered Expanding Mandrel Cross-Section (svg_diagram)</text>
<rect x="60" y="60" width="300" height="30" fill="#cfd8dc" stroke="#333" />
<rect x="60" y="230" width="300" height="30" fill="#cfd8dc" stroke="#333" />
<text x="210" y="80" text-anchor="middle" fill="#111">Workpiece wall (upper)</text>
<text x="210" y="250" text-anchor="middle" fill="#111">Workpiece wall (lower)</text>
<polygon points="70,90 350,90 350,100 70,110" fill="#f4d58d" stroke="#333" />
<polygon points="70,200 350,200 350,230 70,230" fill="#f4d58d" stroke="#333" opacity="0" />
<polygon points="70,230 350,230 350,220 70,200" fill="#f4d58d" stroke="#333" />
<polygon points="70,110 350,100 350,220 70,200" fill="#9aa0a6" stroke="#333" />
<text x="210" y="165" text-anchor="middle" fill="#111">Tapered core (draw bar)</text>
<line x1="350" y1="160" x2="470" y2="160" stroke="#333" stroke-width="4" />
<line x1="465" y1="160" x2="415" y2="160" stroke="#1565c0" stroke-width="2" marker-end="url(#arr4)" />
<text x="475" y="155" fill="#1565c0">Axial draw force F_a</text>
<line x1="210" y1="100" x2="210" y2="92" stroke="#c62828" stroke-width="2" marker-end="url(#arr3)" />
<line x1="210" y1="220" x2="210" y2="228" stroke="#c62828" stroke-width="2" marker-end="url(#arr3)" />
<text x="220" y="112" fill="#c62828">Radial pressure p</text>
<text x="220" y="215" fill="#c62828">Radial pressure p</text>
<text x="60" y="52" fill="#555">Split sleeve segments (gold) expand as the core is drawn</text>
<text x="290" y="310" text-anchor="middle" fill="#111">Smaller taper half-angle = higher force multiplication, longer stroke.</text>
<text x="290" y="330" text-anchor="middle" fill="#111">Shallow taper may self-lock and need a positive release stroke.</text>
</svg>

### Design Considerations

#### Bore Specification and Tolerance

- Define the nominal bore diameter, tolerance band, and surface finish. The gripper's insertion clearance plus expansion range must cover the full tolerance band with margin.
- Rigid mandrels typically work over a narrow range (fractions of a millimeter to a few millimeters depending on design), while bladders and elastomers cover wider ranges. Consult the manufacturer's range for a given size.
- Check bore taper, out-of-roundness, and burrs at the mouth, which can prevent insertion or concentrate stress.

#### Engagement Length and Location

- Longer engagement improves torque capacity and reduces bending-induced edge loading.
- Grip in the stiffest region of the part. Avoid gripping over thin sections, keyways, cross-holes, or grooves unless intended.
- Use a depth stop or shoulder so that insertion depth is repeatable.

#### Surface and Friction Enhancement

- Knurling, hard coatings (tungsten carbide or diamond grit), and textured elastomers raise effective friction, but can mark the bore.
- Soft or polished parts may require polyurethane or brass/aluminum contact pads to avoid galling.
- Oil, coolant, and chips reduce friction, so provide wiper features, purge air, or a cleaning step.

#### Materials

- Rigid jaws and mandrels are commonly hardened steel or stainless steel. Sleeve materials for hydraulic mandrels are thin spring steel or stainless.
- Elastomer sleeves use nitrile, polyurethane, silicone, or EPDM, chosen for chemical, temperature, and wear resistance.
- Use compatible materials to avoid contamination or reaction with food, medical, or cleanroom parts.

#### Actuation and Force Limits

- Pneumatic actuation is fast and clean, but limited in force and can lose grip on air loss. Consider spring-loaded or self-locking designs for fail-safe holding.
- Hydraulic and mechanical draw bar actuation provide higher force and stiffness.
- Use force limiting, a pressure regulator, or a torque-limited screw to avoid overloading thin-walled parts.

#### Fail-Safe Behavior

Decide what should happen on loss of power or pressure. Spring-applied, air-released designs hold the part when supply is lost, while air-applied designs release it. The choice depends on whether dropping the part or holding it is the safer failure. Add pressure monitoring and a mechanical lock where dropped-part risk is serious.

#### Alignment and Compliance

- Provide lead-in chamfers on both gripper and bore to tolerate misalignment during insertion.
- Add radial or angular compliance (floating mount, remote center compliance) to prevent jamming, particularly for tight clearances.
- Consider a vision or touch probe to find the bore position when the part location is uncertain.

#### Thermal Effects

Differential expansion between gripper and workpiece changes fit and clamp force. Aluminum, steel, and plastics expand at different rates, so check the fit across the operating temperature range. [Inference: heat generated during machining may loosen or tighten an internal grip, so verify by test.]

### Control and Sensing

- **Pressure sensors** on pneumatic or hydraulic lines confirm expansion pressure.
- **Position or stroke sensors** (magnetic reed switches, LVDTs, or proximity sensors) detect that the wedge or piston has reached the expanded position.
- **Part-present sensors** check insertion depth before actuation, which prevents expansion in free air and possible sleeve damage.
- **Force or torque sensors** verify grip integrity and detect slip.
- **Leak or pressure-decay monitoring** detects bladder or seal failure.

```python
import time

class BoreGripper:
    def __init__(self, z_axis, valve, pressure_sensor, depth_sensor):
        self.z = z_axis
        self.valve = valve
        self.p = pressure_sensor
        self.depth = depth_sensor

    def grip(self, target_bar=4.0, min_bar=3.5, timeout_s=2.0):
        self.z.move_until(self.depth.at_stop)      # insert to depth stop
        if not self.depth.at_stop():
            return False                            # never expand in free air
        self.valve.apply(target_bar)                # expand gripper
        t0 = time.time()
        while time.time() - t0 < timeout_s:
            if self.p.read() >= min_bar:
                return True                         # grip confirmed
            time.sleep(0.01)
        self.valve.release()
        return False

    def release(self, timeout_s=2.0):
        self.valve.release()                        # vent expansion pressure
        t0 = time.time()
        while time.time() - t0 < timeout_s:
            if self.p.read() <= 0.2:
                self.z.retract(20.0)                # withdraw only after depressurized
                return True
            time.sleep(0.01)
        return False
```

Good practice:

- Never withdraw the gripper before verifying that expansion pressure has dropped.
- Interlock expansion with the part-present or depth signal.
- Log pressure, actuation time, and grip-success rate per cycle to detect leakage or wear.

### Worked Design Example

**Example**

A thin-walled steel sleeve with a 40 mm bore must be held by an expanding gripper for a transfer move. The gripper contacts a 30 mm engaged length. Assumptions: effective friction coefficient $\mu = 0.15$ (conservative), contact pressure $p = 0.6$ MPa, part mass 1.5 kg, peak acceleration 8 m/s², and vertical lifting with the bore axis vertical (axial load equals weight plus acceleration).

```python
import math

D = 0.040            # bore diameter, m
L = 0.030            # engaged length, m
mu = 0.15
p = 0.6e6            # contact pressure, Pa

m = 1.5              # kg
g, a = 9.81, 8.0     # m/s^2

A = math.pi * D * L
F_ax = mu * p * A
T = mu * p * math.pi * D**2 * L / 2
F_load = m * (g + a)
SF = F_ax / F_load

print(f"A       = {A:.3e} m^2")
print(f"F_ax    = {F_ax:.1f} N")
print(f"T_max   = {T:.2f} N*m")
print(f"F_load  = {F_load:.2f} N")
print(f"SF      = {SF:.2f}")
```

**Output**



```
A       = 3.770e-03 m^2
F_ax    = 339.3 N
T_max   = 6.79 N*m
F_load  = 26.72 N
SF      = 12.70
```

The axial safety factor is high. If the process also applies a torque (for example, during a screw-driving step), check that value against $T_{max}$ of about 6.8 N·m, using the combined-load inequality when both act together. Next, verify the bore wall: for a thin tube with mean wall thickness $t = 1.5$ mm and bore radius $a = 20$ mm, the hoop stress is approximately $\sigma_\theta \approx p a / t = 0.6 \times 20 / 1.5 = 8$ MPa, which is far below the yield strength of typical steel. Values are illustrative, and friction and pressure should be validated by measurement.

### Applications

- **Machining and inspection fixtures**: expanding and hydraulic mandrels hold bored parts (gears, bushings, flanges, sleeves) so the outside can be turned, ground, or measured with high concentricity.
- **Robotic handling of tubes, cores, and rings**: internal grippers pick bearing races, piston sleeves, brake drums, pipe segments, and hollow shafts without touching the outer surface.
- **Web and roll handling**: air shafts and core grippers lift and load paper, film, foil, and textile rolls.
- **Bottle, container, and preform handling**: internal-neck or internal-mouth grippers pick and orient containers and preforms in packaging and blow-molding lines.
- **Composite and filament winding**: mandrels hold and rotate tubular layups.
- **Automotive and aerospace assembly**: internal grippers place liners, sleeves, bushings, and fuel-line components.
- **Inspection and pipe robotics**: bladder or expanding-cage devices anchor in a pipe interior for in-pipe inspection or repair.
- **Soft robotics**: inflatable and origami-type expanding grippers grasp objects from within openings or hollow features.

### Comparison with Other Gripping Methods

| Property | Expanding / Internal Bore | External Parallel Gripper | Vacuum | Magnetic |
| --- | --- | --- | --- | --- |
| Leaves outer surface free | Yes | No | Partly | Partly |
| Requires a bore or cavity | Yes | No | No | No |
| Concentricity of held part | Excellent (rigid types) | Fair | Poor | Poor |
| Suits thin-walled tubes | Good with care | Risk of crushing | Fair | N/A for non-ferrous |
| Torque transmission | High | Moderate | Low | Moderate |
| Sensitivity to bore contamination | High | Low | Moderate | Low |

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Slip under load | Low friction, oil or coolant film, insufficient pressure, worn contact surface | Increase pressure within limits, add texture or coating, clean bore, increase engagement length |
| Part deformation or ovalization | Excessive radial pressure on thin wall | Limit pressure, use larger contact area, choose bladder or hydraulic type, verify distortion |
| Bore scoring or galling | Hard jaws on soft material, debris | Use softer contact pads, deburr and clean, polish contact surfaces |
| Difficulty inserting | Misalignment, undersized clearance, burrs | Lead-in chamfers, compliance, vision alignment, inspect bore |
| Difficulty releasing | Self-locking taper, sleeve sticking, contamination | Positive retraction, adequate taper angle, cleaning, lubrication where permitted |
| Loss of grip on power failure | Air-applied design without lock | Spring-applied design, mechanical lock, pressure monitoring |
| Bladder or seal leakage | Wear, puncture, aging | Scheduled replacement, leak monitoring, protective sleeve |
| Eccentric hold or runout | Worn taper, dirt under sleeve, uneven expansion | Maintenance, precision mandrel, verify runout during commissioning |
| Overload of actuator | Excess draw force on taper | Force limiter, torque-limited screw, regulated pressure |

### Testing and Validation

- Measure pull-out force and slip torque with a load cell or torque wrench across the full bore tolerance range and worst-case surface conditions (dry, oily, and contaminated).
- Verify runout and concentricity of the held part with a dial indicator or probe after clamping, especially for precision machining.
- Check the workpiece for permanent deformation, roundness change, and marking after repeated cycles.
- Cycle-test to end of life while logging pressure, actuation time, grip success, and wear.
- Test at operating temperature extremes and with the actual coolants, oils, or cleaning agents in use.

### Safety Notes

- Pressurized systems can release stored energy suddenly on a seal or bladder failure. Use rated components, relief devices, and guarding.
- Loss of holding force can drop heavy parts, so include fail-safe designs and mechanical locks where hazards exist.
- Rotating mandrels present entanglement hazards and require guarding and interlocks.
- Follow applicable robot-safety, pressure-equipment, and machine-safety standards, since requirements differ by jurisdiction and facility.

**Conclusion**

Expanding mandrel and internal bore grippers provide a reliable way to hold hollow, tubular, or bored parts from the inside while leaving the exterior accessible. Holding capacity is set by radial contact pressure, friction, and engagement length, while the expansion method determines accuracy, force, tolerance range, and gentleness. Robust designs pair the right expansion mechanism with a verified bore specification, controlled and monitored actuation, protection against overloading thin walls, and a deliberate fail-safe and release strategy.

**Related Topics**

- Hydraulic expansion mandrel design and sleeve mechanics
- Wedge, cam, and taper mechanics for force multiplication
- Lamé equations and thin-wall stress in clamped tubes
- Inflatable and soft-actuator internal grippers
- Air shafts and web-handling core chucks
- Friction, coatings, and surface treatments for gripper contact pads
- Fail-safe pneumatic and spring-applied gripper design
- Compliance devices and remote center compliance for insertion
- In-pipe robots and internal anchoring mechanisms
- Workholding fixtures and precision arbors for machining