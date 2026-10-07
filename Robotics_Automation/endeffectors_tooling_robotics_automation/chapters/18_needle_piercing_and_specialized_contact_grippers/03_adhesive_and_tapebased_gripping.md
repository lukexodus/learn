## Adhesive and Tape-Based Gripping


### Overview

Adhesive and tape-based gripping holds a workpiece by means of a sticky or bonding interface between the gripper contact surface and the object. Instead of clamping, vacuum, or magnetic force, the gripper relies on molecular and surface forces (van der Waals interactions, viscoelastic wetting, and chemical or mechanical interlocking) to generate holding force. Release is achieved by peeling, shearing, mechanically stripping, changing temperature or light exposure, or removing the adhesive layer entirely.

This gripper family covers several distinct technologies:

1. **Pressure-sensitive adhesive (PSA) pads and tape grippers**: a tacky surface holds the part, and force is removed by peeling.
2. **Advancing tape and roll-fed grippers**: a fresh adhesive tape surface is indexed into the contact position each cycle, so contamination does not accumulate.
3. **Dry adhesives (gecko-inspired microstructures)**: fibrillar surfaces that adhere by van der Waals forces with no residue, often with directional (controllable) adhesion.
4. **Switchable adhesives**: adhesion that is turned on or off by heat, UV light, magnetic field, or mechanical actuation.
5. **Gel and elastomer grippers**: soft, tacky materials such as silicone gels or polyurethane that conform to the surface.
6. **Structural or process adhesives**: cyanoacrylate, UV-curable, or hot-melt bonds used for temporary fixturing.

**Key Points**

- Holding force scales with real contact area, so surface conformity and cleanliness matter more than applied pinch force.
- Adhesion is strongly direction dependent: peeling requires far less force than pure shear or normal pull, which designers exploit for easy release.
- The method suits fragile, thin, flat, smooth, porous, or irregular parts that are hard to hold with vacuum or fingers.
- Main drawbacks are contamination, wear of the adhesive surface, limited cycle life, and sensitivity to temperature, humidity, and surface energy.
- Adhesion behavior varies with material pairing, surface finish, dwell time, and environment, so validate every design experimentally.

### Physical Principles

#### Work of Adhesion and Surface Energy

The thermodynamic work of adhesion between two surfaces is given by the Dupré equation:

$$W_{adh} = \gamma_1 + \gamma_2 - \gamma_{12}$$

where $\gamma_1$ and $\gamma_2$ are the surface energies of the two materials and $\gamma_{12}$ is the interfacial energy. High-surface-energy substrates (clean metals, glass) generally bond better than low-surface-energy plastics such as PTFE, polyethylene, and polypropylene.

#### Wetting and Contact Mechanics

A soft adhesive must flow into the surface roughness of the object to build real contact area. The Dahlquist criterion is a widely cited rule of thumb: a material behaves as a pressure-sensitive adhesive when its elastic (plateau) modulus at the bonding frequency is below roughly 0.1 MPa, making it soft enough to wet the surface.

For a smooth elastic sphere contacting a flat surface, the Johnson-Kendall-Roberts (JKR) theory gives the pull-off force:

$$F_{pull} = \frac{3}{2} \pi R \, W_{adh}$$

where $R$ is the effective radius of curvature. The result is independent of the elastic modulus, but it shows that adhesion force grows with contact radius of curvature and work of adhesion.

#### Nominal Holding Capacity

For a flat pad, a practical design estimate is

$$F_{hold} = \sigma_{adh} \, A_{contact} \, \eta$$

where $\sigma_{adh}$ is the measured adhesion stress for the load direction (normal, shear, or peel), $A_{contact}$ is the nominal pad area, and $\eta$ is an effectiveness factor (0 to 1) that accounts for roughness, misalignment, and contamination. The safety factor is

$$SF = \frac{F_{hold}}{m(g + a)}$$

where $m$ is part mass, $g$ is gravitational acceleration, and $a$ is the peak transport acceleration. Because suspended parts are often loaded in shear, use the shear adhesion stress when the pad is vertical to gravity.

#### Peel Mechanics

Peeling is the dominant failure and release mode for tape. The Kendall peel equation relates the steady-state peel force per unit width to the peel angle $\theta$:

$$\left(\frac{F}{b}\right)^2 \frac{1}{2 E h} + \frac{F}{b}(1 - \cos\theta) - W = 0$$

where $b$ is tape width, $E$ is the backing modulus, $h$ is the backing thickness, and $W$ is the adhesion energy (per unit area). For an inextensible backing, this simplifies to

$$\frac{F}{b} = \frac{W}{1 - \cos\theta}$$

At $\theta = 90^\circ$ the peel force per width equals $W$, and at $\theta = 180^\circ$ it equals $W/2$. At $\theta \to 0^\circ$ the peel becomes pure shear and the force rises sharply. This explains why a strong shear hold can be released by a small peeling motion.

#### Rate and Temperature Dependence

Adhesive polymers are viscoelastic, so measured strength depends on loading rate and temperature. Peel force generally rises with peel rate up to a peak, then may fall. Near the glass transition temperature adhesion changes rapidly. [Inference: the specific rate and temperature sensitivity depends on the polymer formulation, so obtain manufacturer data for the intended operating range.]

### Adhesive Gripper Architectures

#### Pressure-Sensitive Adhesive Pad

A tacky pad (acrylic, silicone, or rubber-based PSA) is mounted on a rigid or compliant carrier. The gripper presses on the part, holds by adhesion, and releases by peeling the pad or the part off at an angle, or by pushing the part off with a stripper.

- Advantages: simple, low cost, no power needed to hold.
- Limitations: adhesive wears, collects dust, and loses tack over cycles.

#### Roll-Fed Tape Gripper

A supply reel indexes fresh tape over a contact head, a take-up reel collects used tape, and a stamp or roller presses the tape onto the part. Pick-up uses adhesion, and the tape is advanced to present a clean surface for the next cycle.

- Advantages: constant fresh surface, consistent force, suited to high-cleanliness needs.
- Limitations: consumable tape cost and waste, more mechanical complexity, and possible tape tracking errors.

#### Gecko-Inspired Dry Adhesive

Arrays of micro or nanoscale fibrils (mushroom-tip, wedge-shaped, or angled stalks) conform to surface roughness and adhere via van der Waals forces. Directional designs produce strong adhesion when loaded in one direction and easy release when the load is reversed or the stalk is unloaded. This is often called controllable or "on/off" adhesion.

- Advantages: residue-free, reusable, works in vacuum, and suited to smooth surfaces such as glass, wafers, and solar panels.
- Limitations: needs very clean, smooth surfaces, rough or dusty surfaces weaken adhesion, and fabrication is costly.

#### Switchable Adhesive Grippers

Adhesion is modulated by an external trigger.

- **Thermal**: shape-memory polymers or thermally responsive adhesives soften on heating for conformal contact, then stiffen on cooling for higher holding force, and reverse for release.
- **UV or light**: photo-responsive adhesive layers lose tack after exposure to a given wavelength.
- **Mechanical**: stalk buckling, pneumatic membrane inflation, or backing deformation changes contact area to switch adhesion on or off.
- **Magnetic**: magnetically actuated micro-structures or fluids modulate adhesion.

#### Gel and Elastomer Pads

Soft silicone gel or polyurethane pads use inherent tackiness and low modulus for gentle, repeatable pick-up. They are widely used for handling small electronic components, display glass, and optical elements.

### Interface Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 330" width="560" height="330" font-family="sans-serif" font-size="12">
<title>Roll-Fed Tape Gripper (svg_diagram)</title>
<rect x="0" y="0" width="560" height="330" fill="#ffffff" />
<text x="280" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111">Roll-Fed Tape Gripper (svg_diagram)</text>
<rect x="150" y="40" width="200" height="30" fill="#9aa0a6" stroke="#333" />
<text x="250" y="60" text-anchor="middle" fill="#111">Robot flange / housing</text>
<circle cx="180" cy="110" r="26" fill="#f4d58d" stroke="#333" />
<circle cx="180" cy="110" r="6" fill="#333" />
<text x="180" y="152" text-anchor="middle" fill="#111">Supply reel</text>
<circle cx="320" cy="110" r="26" fill="#cfd8dc" stroke="#333" />
<circle cx="320" cy="110" r="6" fill="#333" />
<text x="320" y="152" text-anchor="middle" fill="#111">Take-up reel</text>
<path d="M 180 136 L 180 190 L 320 190 L 320 136" fill="none" stroke="#e65100" stroke-width="3" />
<rect x="225" y="170" width="50" height="16" fill="#8d6e63" stroke="#333" />
<text x="250" y="182" text-anchor="middle" fill="#fff" font-size="10">Stamp</text>
<line x1="250" y1="70" x2="250" y2="170" stroke="#333" stroke-width="2" />
<rect x="150" y="200" width="200" height="14" fill="#e65100" opacity="0.35" stroke="#e65100" />
<rect x="130" y="214" width="240" height="46" fill="#b0bec5" stroke="#333" />
<text x="250" y="242" text-anchor="middle" fill="#111">Workpiece</text>
<line x1="405" y1="207" x2="360" y2="207" stroke="#1565c0" stroke-width="2" marker-end="url(#arr2)" />
<text x="410" y="204" fill="#1565c0">Adhesive</text>
<text x="410" y="220" fill="#1565c0">contact zone</text>
<line x1="360" y1="110" x2="420" y2="110" stroke="#555" />
<text x="425" y="114" fill="#111">Tape indexes</text>
<text x="425" y="130" fill="#111">each cycle</text>
<text x="250" y="300" text-anchor="middle" fill="#111">Fresh adhesive tape is advanced under the stamp before each pick.</text>
</svg>

### Pick-and-Release Cycle

```mermaid
flowchart TD
    A["Approach part"] --> B["Align pad or tape over part"]
    B --> C["Press with controlled force and dwell"]
    C --> D{"Contact / force confirmed?"}
    D -- "No" --> C
    D -- "Yes" --> E["Lift and transport"]
    E --> F["Position at place location"]
    F --> G["Release action: peel, strip, heat, UV, or unload"]
    G --> H{"Part released?"}
    H -- "No" --> G
    H -- "Yes" --> I["Retract"]
    I --> J["Advance tape or refresh pad"]
    J --> A
```

### Release Strategies

Release is the central design challenge of adhesive grippers, because holding is passive but letting go needs an active mechanism.

| Strategy | Mechanism | Typical Use |
| --- | --- | --- |
| Peel-off | Tilt or roll the pad so the peel angle rises and force falls | Tape and gel pads, thin films |
| Stripper plate | Rigid plate pushes the part off while the pad retracts | Small components, pick-and-place |
| Tape advance | Roll new tape while the old section stays on the part or is cut | Roll-fed systems |
| Shear-to-normal switching | Directional dry adhesive loses grip when load direction reverses | Gecko-inspired grippers |
| Thermal release | Heating reduces adhesive strength | Thermal release tapes, shape-memory polymers |
| UV release | UV exposure reduces tack | UV-release dicing and handling tapes |
| Pneumatic membrane | Inflating a backing membrane peels the contact patch | Soft pick-up heads |
| Vibration or ultrasonic | Interfacial vibration breaks adhesion | Micro-scale handling |

### Design Considerations

#### Adhesive Selection

- **Acrylic PSA**: good aging resistance and clarity, moderate to high tack, broad temperature range.
- **Silicone PSA and gels**: excellent for low-surface-energy substrates, wide temperature range, gentle release, and lower residue.
- **Natural or synthetic rubber PSA**: high initial tack and low cost, but poorer aging and solvent resistance.
- **Polyurethane and thermoplastic elastomer gels**: durable, repeatable, and adjustable in hardness.
- **Thermal and UV release tapes**: high holding force during process, then near-zero-force release on trigger.

#### Surface Compatibility

- Check the surface energy of the workpiece. Low-energy plastics may need silicone-based adhesives or surface treatment.
- Oils, release agents, and dust sharply reduce adhesion. Include a cleaning step or use fresh-tape designs in dirty environments.
- Rough, porous, or textured surfaces reduce real contact area, so use softer or thicker adhesives, or higher preload.

#### Preload and Dwell

Adhesion generally increases with contact pressure and dwell time as the adhesive wets the surface. Control both the approach force and the hold time. Excess preload can squeeze out adhesive or damage delicate parts, while too little leaves voids.

#### Mechanical Layout

- Use compliant backings to ensure conformal contact across small tilt errors.
- Keep the loading direction in shear where possible, and reserve peel loading for release.
- Add edge guards or lip stops to prevent accidental peeling under acceleration.
- Use guide features or vision alignment so the part contacts the pad centrally and evenly.

#### Contamination and Cycle Life

Adhesive pads lose tack as they pick up particles. Mitigate through periodic cleaning (tack rollers or lint-free wipes), scheduled pad replacement, roll-fed fresh surfaces, or sealed enclosures. [Inference: cycle life varies from hundreds to hundreds of thousands of cycles depending on adhesive type, environment, and part cleanliness, so measure it for the actual application.]

#### Residue and Cleanliness Requirements

In electronics, medical, and optical handling, adhesive residue and outgassing are critical. Prefer silicone gels, gecko-type dry adhesives, or low-outgassing formulations, and check applicable cleanliness specifications.

#### Electrostatic Discharge (ESD)

Peeling adhesive tape generates static charge (triboelectric effect), which can damage sensitive electronics. Use ESD-safe (dissipative) tapes and pads, ionizers, and controlled peel speeds where relevant.

### Control and Sensing

Adhesive grippers are passive in holding, but sensing improves reliability:

- **Force or load-cell feedback** confirms preload during pressing and detects part presence through pull-off resistance.
- **Vision** verifies alignment before contact and checks part placement after release.
- **Optical or capacitive sensors** detect part attachment on the pad.
- **Tape-tension and end-of-roll sensors** manage roll-fed feed and warn before the tape is exhausted.
- **Temperature sensors** are needed for thermal-release or shape-memory adhesive designs.

```python
import time

class TapeGripper:
    def __init__(self, z_axis, force_sensor, tape_motor, stripper):
        self.z = z_axis
        self.force = force_sensor
        self.tape = tape_motor
        self.stripper = stripper

    def pick(self, preload_n=3.0, dwell_s=0.4, pull_check_n=0.5):
        self.z.move_until_force(preload_n)      # controlled press
        time.sleep(dwell_s)                      # wetting time
        self.z.retract(2.0)                      # small lift (mm)
        # Confirm attachment: part remains bonded if pull-off load is sensed
        return self.force.read_pull() >= pull_check_n

    def place(self):
        self.z.move_to_place_height()
        self.stripper.extend()                   # mechanical release aid
        self.z.retract(5.0)
        self.stripper.retract()
        self.tape.advance(mm=15)                 # present fresh adhesive
```

Good practice:

- Log preload, dwell, and pick success per cycle to detect degrading adhesive.
- Set an advance-tape interval based on measured tack loss, not only on cycle count.
- Add a fault path for failed pick, dropped part, and end-of-tape.

### Worked Design Example

**Example**

A 2 g glass cover slip must be lifted using a 10 mm by 10 mm silicone gel pad. Assumptions: measured shear adhesion stress of 5 kPa, effectiveness factor $\eta = 0.6$, peak acceleration 5 m/s², and the pad is loaded in shear when the part hangs beneath it.

```python
m = 0.002                 # kg
g, a = 9.81, 5.0          # m/s^2
A = 0.010 * 0.010         # m^2
sigma_shear = 5e3         # Pa
eta = 0.6

F_hold = sigma_shear * A * eta
F_load = m * (g + a)
SF = F_hold / F_load

print(f"A       = {A:.2e} m^2")
print(f"F_hold  = {F_hold:.3f} N")
print(f"F_load  = {F_load:.4f} N")
print(f"SF      = {SF:.1f}")
```

**Output**



```
A       = 1.00e-04 m^2
F_hold  = 0.300 N
F_load  = 0.0296 N
SF      = 10.1
```

The safety factor is about 10, which is comfortable for a lightweight part. Release then depends on peel: a 90° peel force per width of, for example, 0.2 N/cm across a 1 cm edge would require about 0.2 N, so a stripper plate or tilting motion is preferable to a straight pull. Values here are illustrative, and real adhesion data must come from testing.

### Applications

- **Electronics and semiconductor handling**: wafers, die, and display glass moved with PSA gel pads, thermal-release tape, or gecko-inspired dry adhesive, often in cleanroom or vacuum settings where suction fails.
- **Micro and MEMS assembly**: elastomer stamp pick-up (transfer printing) places microscale devices by varying adhesion through peel speed, which changes the work of adhesion.
- **Textile and flexible sheet handling**: tacky surfaces pick single plies of fabric, film, or prepreg without needles.
- **Packaging and label handling**: tape or adhesive pads for lightweight packages, pouches, and flat items.
- **Space and vacuum robotics**: gecko-type adhesives grasp smooth panels or debris where vacuum grippers fail. Research and demonstration systems have used this approach.
- **Delicate food and biological items**: gel pads for gentle contact-based lifting of thin or soft objects, subject to food-contact material compliance.
- **Temporary fixturing**: cyanoacrylate, UV-curable, or hot-melt bonds hold parts during machining or measurement, then are released by solvent, heat, or light.

### Comparison with Other Gripping Methods

| Property | Adhesive / Tape | Vacuum | Mechanical Fingers | Electroadhesion |
| --- | --- | --- | --- | --- |
| Holding power needed | None (passive) | Continuous vacuum | Actuation force | Continuous voltage |
| Porous parts | Good | Poor | Good | Variable |
| Very small or thin parts | Excellent | Fair | Poor to fair | Fair |
| Works in vacuum | Yes | No | Yes | Yes |
| Contamination or residue risk | Moderate to high | Low | Low | Low |
| Cycle life | Limited (consumable) | Long | Long | Long |
| Release complexity | High | Low | Low | Low |

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Weak or inconsistent pick | Dust, oil, worn tack, insufficient preload or dwell | Clean or replace pad, advance fresh tape, tune preload and dwell |
| Part will not release | Adhesion too high, wrong release direction | Use peel or stripper release, lower-tack adhesive, switchable adhesive |
| Part shifts or peels in transit | Peel-direction loading, high acceleration | Load in shear, add edge guards, limit acceleration |
| Adhesive residue on part | Aged or incompatible adhesive, high temperature | Use silicone gel or dry adhesive, verify temperature limits |
| Static discharge damage | Triboelectric charging on peel | ESD-safe materials, ionization, slower peel |
| Tape tracking or jam | Misaligned reels, incorrect tension | Guide rollers, tension control, end-of-roll sensing |
| Tack loss over time | Aging, UV, plasticizer migration | Storage control, shelf-life tracking, scheduled replacement |
| Damage to fragile part | Excessive preload or peel force | Force-limited approach, low-tack gel, gentle peel |

### Testing and Validation

- Measure normal pull-off, shear, and peel strength using a load frame or force gauge (standards such as ASTM D3330 for peel adhesion and ASTM D3654 for shear holding power of PSA tapes are commonly referenced).
- Sweep preload, dwell time, temperature, humidity, and peel rate, because adhesion is viscoelastic.
- Cycle-test to end of life while logging pick success, holding force, and residue.
- Test on the actual worst-case part surfaces, including contaminated or coated samples.
- Verify cleanliness, outgassing, and ESD performance where the application requires it.

### Safety and Handling Notes

- Confirm adhesive and solvent chemistry against workplace safety requirements. Cyanoacrylate and solvent-based adhesives can present skin, eye, and inhalation hazards, so follow the supplier's safety data sheet.
- UV-release and UV-curing systems require eye and skin protection from UV exposure.
- Thermal-release designs involve heated surfaces, so guard against burns.
- Peeled tape can build static charge, which can be a hazard near sensitive electronics or flammable atmospheres.

**Conclusion**

Adhesive and tape-based gripping offers a compact, low-power way to handle parts that are difficult for vacuum or mechanical grippers, including thin, smooth, porous, delicate, or microscale objects. Performance is governed by surface energy, real contact area, viscoelastic behavior, and the direction of loading. Reliable designs pair a well-chosen adhesive with controlled preload and dwell, a deliberate release mechanism (peel, stripper, or switchable adhesion), and a plan for contamination, wear, and consumable replacement.

**Related Topics**

- Gecko-inspired and bio-inspired dry adhesive microstructures
- Viscoelasticity and Dahlquist criterion for pressure-sensitive adhesives
- Peel, shear, and tack testing standards for adhesive tapes
- Transfer printing and elastomer stamp micro-assembly
- Thermal-release and UV-release tapes for semiconductor handling
- Shape-memory polymer and switchable adhesive grippers
- Electrostatic discharge control in adhesive handling
- Electroadhesion and electrostatic gripping
- Contamination control and cleanroom gripper design
- Roll-fed tape mechanisms and tension control