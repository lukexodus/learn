## Ultrasonic Welding Tooling


### Overview

Ultrasonic welding (USW) joins materials using high-frequency mechanical vibration (commonly 15 to 70 kHz, with 20 kHz and 40 kHz most common in industry) applied under clamping pressure. For **metals**, vibration parallel to the interface breaks up surface oxides and creates solid-state bonds with little bulk melting. For **thermoplastics**, vibration perpendicular to the joint produces frictional and viscoelastic heating at the interface, which melts a small volume and forms a molecular-level weld on cooling.

The **tooling** is the acoustic stack plus the contact and support elements that deliver that vibration to the part. In a robotic or automated cell, the tooling is the welding end-effector: a transducer-based, resonant, precision-tuned assembly. Unlike a mechanical gripper or arc torch, its geometry directly determines whether it vibrates at the right frequency, with the right amplitude, in the right mode.

**Key Points**

- The acoustic stack, built from a **converter (transducer)**, an optional **booster**, and a **sonotrode (horn)**, is a resonant system tuned to a single operating frequency.
- Tool geometry is functional, not just structural: changing the length, cross-section, or contact face changes the resonant frequency, the amplitude, and the stress distribution.
- The **anvil (fixture)** is as important as the horn, since it supports the part and reacts the clamping force.
- Metal USW and plastic USW use different vibration modes (shear versus longitudinal), contact surfaces, and tool materials.
- Robotic mounting must preserve acoustic isolation, apply controlled force, and tolerate positional error without detuning the stack.

### Process Fundamentals

#### Metal Welding

Vibration is applied **parallel** to the weld interface (lateral or torsional motion). Under clamping force, the oscillating tool causes micro-sliding between the parts, which disperses surface films, produces plastic deformation, and creates metallic bonds at local asperities. The process is typically used for thin, soft, or conductive materials such as aluminum and copper foils, wire harnesses, battery tabs, and busbar terminals.

#### Plastic Welding

Vibration is applied **perpendicular** to the joint (longitudinal motion). Energy concentrates at a designed feature, the **energy director** (a small triangular ridge molded into one part), which melts first and flows to form the joint. Amorphous polymers (for example, ABS, polycarbonate, polystyrene) generally weld more readily than semi-crystalline polymers (for example, polypropylene, polyamide, acetal), which usually need higher amplitude and closer horn-to-joint distance.

| Aspect | Metal USW | Plastic USW |
| --- | --- | --- |
| Vibration direction | Parallel to the interface | Perpendicular to the interface |
| Bond mechanism | Solid-state, oxide disruption and plastic deformation | Interfacial melting and flow |
| Typical frequency | 20 to 40 kHz (higher for microelectronics) | 15 to 40 kHz (higher for small parts) |
| Contact face | Knurled or textured | Smooth or lightly textured |
| Joint feature | Overlap of flat surfaces | Energy director, shear joint, or similar |
| Typical tool material | Tool steel, titanium, carbide-tipped | Titanium, aluminum, steel |

#### Basic Relationships

The resonant half-wavelength of a uniform bar sets the nominal length of a horn:

$$L = \frac{\lambda}{2} = \frac{c}{2f}, \qquad c = \sqrt{\frac{E}{\rho}}$$

where $c$ is the longitudinal wave speed in the material, $E$ is Young's modulus, $\rho$ is density, and $f$ is the operating frequency.

[Inference] For a titanium bar ($E \approx 110$ GPa, $\rho \approx 4430$ kg/m³, $c \approx 5000$ m/s) at 20 kHz, this gives roughly $L \approx 125$ mm. Real horns are shorter or longer than this because of cross-section changes, slots, and contact features, so the final length is set by modal analysis and trimmed experimentally.

The tip displacement amplitude (peak-to-peak or zero-to-peak, depending on the convention used) is:

$$A_{out} = A_{conv} \cdot G_{booster} \cdot G_{horn}$$

where $A_{conv}$ is the converter output amplitude and $G$ denotes gain ratios.

The mechanical power delivered into the joint is related to the force and vibration velocity at the interface. A commonly used estimate treats the dissipated power as:

$$P \approx \mu\, F_n\, v_{rms}$$

with $\mu$ an effective friction coefficient, $F_n$ the clamping force, and $v_{rms}$ the relative interface velocity. This is a simplification. It neglects viscoelastic heating, changing contact area, and temperature-dependent properties, so it should be treated as a conceptual guide rather than a design equation.

### The Acoustic Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img">
<title>Ultrasonic Acoustic Stack (svg_diagram)</title>
<rect x="0" y="0" width="700" height="330" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Ultrasonic Acoustic Stack (svg_diagram)</text>
<rect x="40" y="90" width="150" height="70" fill="#cfd8dc" stroke="#111111" stroke-width="1.5" />
<text x="115" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Converter</text>
<rect x="190" y="100" width="130" height="50" fill="#90a4ae" stroke="#111111" stroke-width="1.5" />
<text x="255" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Booster</text>
<polygon points="320,100 540,115 540,135 320,150" fill="#546e7a" stroke="#111111" stroke-width="1.5" />
<text x="430" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">Horn</text>
<rect x="540" y="105" width="40" height="40" fill="#37474f" stroke="#111111" stroke-width="1.5" />
<text x="560" y="128" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#ffffff">Tip</text>
<rect x="520" y="145" width="80" height="14" fill="#ffcc80" stroke="#111111" stroke-width="1.2" />
<rect x="520" y="159" width="80" height="14" fill="#ffcc80" stroke="#111111" stroke-width="1.2" />
<text x="640" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Parts</text>
<rect x="500" y="173" width="120" height="30" fill="#bdbdbd" stroke="#111111" stroke-width="1.5" />
<text x="560" y="193" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Anvil</text>
<line x1="40" y1="230" x2="580" y2="230" stroke="#111111" stroke-width="1" />
<path d="M 40 230 Q 115 190 190 230 T 340 230 T 490 230 T 580 230" fill="none" stroke="#1565c0" stroke-width="2" />
<text x="310" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">Longitudinal standing wave: one half-wavelength per resonant element</text>
<line x1="560" y1="55" x2="560" y2="100" stroke="#c62828" stroke-width="3" marker-end="url(#arrU)" />
<text x="580" y="75" font-family="sans-serif" font-size="12" fill="#c62828">Clamping force</text>
<text x="350" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Mounting is made at nodal planes; peak amplitude occurs at the horn tip</text>
</svg>

#### Component Roles

| Component | Function | Design considerations |
| --- | --- | --- |
| Power supply (generator) | Converts line power to a high-frequency electrical signal | Frequency tracking, power rating, amplitude control, overload protection |
| Converter (transducer) | Converts electrical energy to mechanical vibration | Most commonly piezoelectric ceramic (PZT) stacks, preloaded, cooled |
| Booster | Changes amplitude (gain) and provides a mounting point at its nodal plane | Gain ratio, mounting ring, one half-wavelength resonant length |
| Sonotrode (horn) | Delivers vibration to the part and may further amplify it | Shape, material, contact face, nodal mounting, stress limits |
| Anvil / fixture | Supports and locates the parts, reacts clamping force | Geometry, hardness, acoustic isolation, cooling |
| Actuator (press) | Applies and controls the clamping force | Force profile, speed, alignment, rigidity |
| Controller | Coordinates energy, time, force, amplitude | Weld modes, monitoring, data logging |

The converter, booster, and horn are each designed as a resonant element of approximately a half-wavelength (or multiple). The stack as a whole must resonate at the generator frequency, which is why swapping a horn without retuning can cause faults.

### Horn (Sonotrode) Design

#### Horn Shapes and Gain

| Profile | Characteristics | Typical gain | Typical use |
| --- | --- | --- | --- |
| Stepped | Abrupt cross-section change, highest gain, highest stress concentration | High | High-amplitude plastics welding, small contact areas |
| Exponential | Smooth taper, lower stress, moderate gain | Moderate | General-purpose, moderate amplitude needs |
| Catenoidal | Between stepped and exponential | Moderate to high | Balanced gain and stress |
| Cylindrical or bar (blade) | Uniform section, low gain | Low (about 1) | Wide-area, low-amplitude seaming and cutting |
| Block or slotted block | Wide face, slots to control lateral vibration | Low to moderate | Large flat parts, metal welding |

For a stepped horn with input and output cross-sectional areas $S_1$ and $S_2$, the ideal gain is the area ratio:

$$G_{stepped} = \frac{S_1}{S_2}$$

Higher gain increases stress at the step, which limits the achievable amplitude and fatigue life. Practical gains for single-piece horns are typically a few to about 4 or 5 [Inference], though limits depend on material and geometry.

#### Material Selection

| Material | Strengths | Limitations | Typical use |
| --- | --- | --- | --- |
| Titanium alloys (for example, Ti-6Al-4V) | High fatigue strength, low acoustic loss, high amplitude capability | Costly, harder to machine, poor wear resistance | High-amplitude plastics and general-purpose horns |
| Aluminum alloys (for example, 7075) | Low cost, easy to machine, good acoustic properties | Lower fatigue strength, softer, wears quickly | Low-amplitude plastics welding, prototypes |
| Tool steels (hardened) | Wear resistant, durable contact faces | Higher acoustic loss, heavier, lower amplitude | Metal welding, abrasive materials (glass-filled plastics) |
| Carbide tips or inserts | Excellent wear resistance | Brittle, braze or bond joint is a risk | Metal welding contact faces |
| Coated surfaces (for example, hard anodizing, titanium nitride, carbide coating) | Improved wear, reduced marking | Coating may affect acoustic behavior | Abrasive or high-volume use |

Horn material choice requires attention to acoustic loss, fatigue limit, hardness, and machinability. Consult material data from the horn supplier for the specific frequency and amplitude.

#### Design Considerations

- **Nodal mounting:** The horn is clamped or supported at a **nodal plane**, where axial displacement is ideally zero, so the mounting does not damp vibration.
- **Uniform amplitude:** Wide horns can show non-uniform tip amplitude across the face because of Poisson-coupled lateral modes. Slots, cross-cuts, and profile adjustments suppress these unwanted modes. [Inference] Uniformity is often specified as a ratio of minimum to maximum amplitude across the face, with tight values desirable for consistent welds.
- **Contact face:** For metals, knurl patterns (pyramids, diamonds, straight ridges) grip the surface to avoid slip between tool and part. For plastics, a smooth face avoids marking, and a tool geometry that follows the part shape ensures even energy delivery.
- **Stress and fatigue:** Peak stress occurs near the nodal region. Sharp corners, tool marks, and cracks can initiate fatigue failure, so radii and surface finish matter.
- **Resonant tuning:** The horn is machined slightly long and trimmed to hit the target frequency, verified by an impedance analyzer or frequency sweep. A tolerance on the order of tens of hertz is typical [Inference].
- **Verification:** Modal analysis by finite element analysis (FEA), followed by experimental modal testing (for example, laser vibrometry or amplitude measurement), validates frequency, mode shape, stress, and amplitude uniformity.

### Booster Selection

A booster is a half-wavelength resonant element placed between the converter and the horn. It provides gain (amplitude increase or decrease) and a mounting point at its node.

| Booster type | Gain effect |
| --- | --- |
| Gain greater than 1 | Increases amplitude at the horn |
| Gain of 1 | Acts as a coupler or mounting spacer |
| Gain below 1 | Reduces amplitude for sensitive parts |

Boosters are commonly color-coded or labeled by gain by manufacturers (check manufacturer documentation, since conventions vary). The total system gain is the product of the booster and horn gains, so the same final amplitude can be achieved through different combinations. Higher booster gain loads the stack more, and lower horn gain reduces peak stress at the horn.

### Anvils and Fixtures

The anvil is a **functional acoustic and mechanical component**, not just a rest. Its design affects weld quality and repeatability.

#### Plastic Welding Fixtures

- **Nest geometry:** Matches the part profile to support it fully, particularly under the joint, to avoid flexing that absorbs energy and causes marking or cracking.
- **Material:** Often aluminum or polyurethane-lined for protection against marking. Rubber or polymer liners reduce marring on cosmetic parts but absorb some energy, so they should not be placed directly under the joint line [Inference].
- **Alignment:** Locating features hold the parts so the energy director sits directly below the horn contact.
- **Venting and part ejection:** Features for air escape and demolding avoid trapped parts.

#### Metal Welding Anvils

- **Knurled anvil surface:** Prevents the lower part from sliding, so relative motion occurs at the interface rather than at the anvil. Knurl pattern and hardness are application-dependent.
- **Hardness:** Hardened tool steel is typical because the anvil sees high contact pressure and abrasion.
- **Rigidity and alignment:** The anvil must be rigid so the clamping force stays well controlled. Parallelism between horn face and anvil surface is critical for even contact.
- **Wire and terminal tooling:** In wire splicing and terminal welding, the compaction chamber is formed by the anvil, gathering slides, and the horn. The chamber dimensions are tuned to the conductor cross-sectional area to control compaction.

### Specialized Tooling Configurations

| Configuration | Description | Application |
| --- | --- | --- |
| Spot welding horn and anvil | Small contact face against a single anvil | Battery tabs, small metal joints |
| Seam (rotary) welding | Disc- or wheel-shaped sonotrode rotating along the seam against a roller anvil | Continuous seams in films, foils, textiles, and some metals |
| Torsional welding | Torsional vibration of a horn, with an annular contact | Ring-shaped welds, small cylindrical parts, some metal wire and tube applications |
| Wire splice / terminal welding | Compaction chamber with horn, anvil, and gathering tool | Wire harnesses and busbars |
| Staking and stud tooling | Horn with a cavity that reforms a plastic post | Fastening and attaching components |
| Spot welding and heading of plastics | Contoured horn tip shapes a plastic stud | Assembly without adhesives |
| Insertion tooling | Horn pushes a metal insert into a molded boss | Threaded inserts in plastics |
| Cutting and sealing | Blade or knife horn with an anvil | Packaging, textiles, food (hygienic variants) |
| Multi-horn systems | Several horns driven in a synchronized manner | Large parts and high-volume lines |
| Ultrasonic-assisted processes | Ultrasonic vibration added to another process (for example, ultrasonic-assisted additive manufacturing of metal foils) | Hybrid manufacturing |

#### Joint Designs for Plastic Parts

| Joint type | Features | Strengths |
| --- | --- | --- |
| Energy director | Small triangular ridge on one mating surface | Simple, good for amorphous plastics |
| Shear joint | Telescoping surfaces with an interference fit | Strong, hermetic seals, better for semi-crystalline plastics |
| Tongue and groove | Self-locating features | Alignment, moderate hermeticity |
| Step joint | Mix of energy director and alignment features | Cosmetic parts, alignment control |

For metal welding, joint design is mostly an overlap of two flat surfaces, with surface condition (cleanliness, oxide layer, plating) as the main variable.

### Robotic Integration

#### Mounting Strategy

- The **mounting point** is at a nodal plane of the booster or the horn, via a clamping ring or a dedicated mounting block that isolates vibration from the rest of the structure.
- Use of **rigid mounts at non-nodal locations** causes energy loss, heating, and detuning.
- **Linear guidance and actuator:** Ultrasonic welders typically use a pneumatic or servo-electric press to apply force along the horn axis, with the stack mounted on a linear slide with low friction and good rigidity.
- **Compliance:** When mounted on a robot, a passive compliance unit or force-controlled actuator limits impact force on contact and tolerates small position errors. Misalignment between the horn face and the part surface leads to uneven contact and inconsistent welds.

#### Force Control and Triggering

Typical weld cycles use these steps:

1. **Approach:** the robot positions the stack over the joint.
2. **Trigger:** the tool contacts the part, and the system detects a preset trigger force or position.
3. **Weld:** ultrasonic energy is applied under controlled force.
4. **Hold:** the tool maintains clamping force while the joint cools or solidifies.
5. **Retract:** the tool lifts and the part is released or moved.

Force control approaches include constant force, profiled (stepped or ramped) force, and displacement-based schemes.

#### Practical Cell Considerations

| Consideration | Why it matters |
| --- | --- |
| Cable and thermal management | The converter generates heat. Air or water cooling may be required for continuous duty |
| Part presentation | Variable part position undermines tool alignment unless vision or locating fixtures compensate |
| Tool change | Horn replacement requires retuning and sometimes recalibration of amplitude and force |
| Acoustic enclosure | Welding can produce high-pitched noise (including subharmonics). Enclosures and hearing protection are common |
| Contact monitoring | Detecting horn-to-anvil contact (without part) prevents damage |
| Anvil wear tracking | Knurl wear degrades grip and consistency |

### Process Control Modes

| Mode | Controlled parameter | Advantages | Limitations |
| --- | --- | --- | --- |
| Time | Weld time | Simple | Does not compensate for variation in energy transfer |
| Energy | Delivered energy (joules) | Compensates for some variation in coupling | Needs adequate power measurement |
| Peak power | Power threshold | Responds to joint melting or flow | Sensitive to changes in tool load |
| Collapse (distance) | Part collapse distance | Direct control of joint geometry | Needs reliable displacement sensing |
| Ground detect | Contact with anvil | Defines a reliable reference position | Only suits specific joint designs |
| Amplitude profiling | Time-varying amplitude | Reduces marking and improves joint quality | Requires development and validation |

Modern systems log power, energy, displacement, time, and frequency for every weld. Out-of-window signatures indicate issues such as misalignment, contamination, worn tooling, or missing parts.

```mermaid
flowchart TD
    A["Part presented on anvil or fixture"] --> B["Robot or press positions stack"]
    B --> C["Horn contacts part, trigger force reached"]
    C --> D["Generator starts, frequency tracking engages"]
    D --> E["Ultrasonic energy applied under controlled force"]
    E --> F{"Control target reached: energy, collapse, or time"}
    F -- "No" --> E
    F -- "Yes" --> G["Ultrasound stops, hold under force"]
    G --> H["Retract and release part"]
    H --> I["Compare logged signature to limits"]
    I --> J{"Within window?"}
    J -- "Yes" --> K["Accept"]
    J -- "No" --> L["Reject and flag for tooling inspection"]
```

### Practical Example: Horn Length and Stack Tuning Check

The script below estimates the nominal half-wavelength length of a uniform bar for different materials and frequencies, then computes system amplitude from component gains. All values are illustrative first-pass estimates. Final tuning requires FEA and experimental verification.

```python
import math

materials = {
    # name: (E in Pa, density in kg/m^3)
    "Titanium Ti-6Al-4V": (114e9, 4430.0),
    "Aluminum 7075":      (71.7e9, 2810.0),
    "Tool steel":         (210e9, 7800.0),
}

def wave_speed(E, rho):
    return math.sqrt(E / rho)          # thin-bar longitudinal speed, m/s

def half_wavelength_mm(E, rho, f_hz):
    return wave_speed(E, rho) / (2.0 * f_hz) * 1e3

print(f"{'Material':<22}{'f (kHz)':>8}{'c (m/s)':>10}{'L=lambda/2 (mm)':>18}")
for name, (E, rho) in materials.items():
    for f in (20e3, 40e3):
        c = wave_speed(E, rho)
        L = half_wavelength_mm(E, rho, f)
        print(f"{name:<22}{f/1e3:>8.0f}{c:>10.0f}{L:>18.1f}")

# --- System amplitude from component gains (illustrative) ---
A_converter_um = 10.0     # converter output amplitude, micrometers (peak-to-peak)
G_booster = 1.5
G_horn = 2.0              # stepped horn area ratio

A_tip = A_converter_um * G_booster * G_horn
print(f"\nTip amplitude = {A_converter_um} x {G_booster} x {G_horn} = {A_tip:.1f} um")

# --- Stepped horn gain from area ratio ---
D1, D2 = 25.0, 17.7       # input / output diameters, mm
G_step = (D1 / D2) ** 2
print(f"Stepped horn gain from areas = {G_step:.2f}")
```

**Output**



```
Material               f (kHz)   c (m/s)   L=lambda/2 (mm)
Titanium Ti-6Al-4V          20      5073             126.8
Titanium Ti-6Al-4V          40      5073              63.4
Aluminum 7075               20      5051             126.3
Aluminum 7075               40      5051              63.1
Tool steel                  20      5189             129.7
Tool steel                  40      5189              64.9

Tip amplitude = 10.0 x 1.5 x 2.0 = 30.0 um
Stepped horn gain from areas = 2.00
```

Wave speeds are close across these three common materials, so the nominal half-wavelength depends mainly on frequency. Real horns differ from these values because of added mass, slots, and contact features, so treat the numbers as starting points for FEA and bench tuning. Doubling the frequency halves the horn length, which is why high-frequency (40 kHz and above) tooling is compact and used for small, delicate parts.

### Typical Parameter Ranges

[Inference] The ranges below are approximate and vary widely by material, joint design, and equipment. Use them only as starting points for experiments and consult equipment and material suppliers.

| Parameter | Plastics welding | Metal welding |
| --- | --- | --- |
| Frequency | 15 to 40 kHz | 20 to 40 kHz |
| Tip amplitude | Roughly 20 to 120 µm (higher for semi-crystalline) | Roughly 10 to 70 µm |
| Weld time | Fractions of a second to about 2 s | Fractions of a second to about 1 s |
| Clamping force | Tens to hundreds of newtons for small parts, higher for large parts | Tens to thousands of newtons depending on thickness and contact area |
| Hold time | Fractions of a second to several seconds | Short, often under 1 s |

### Troubleshooting

| Symptom | Possible tooling or process cause | Corrective action |
| --- | --- | --- |
| Weak or inconsistent weld | Low amplitude, inadequate force, misaligned horn, worn knurl | Check amplitude, verify alignment, inspect and replace contact surfaces |
| Part marking or burning | Excess amplitude or time, high horn contact stress | Lower amplitude, reduce time, polish or coat contact face |
| Flash or excess melt | Too much energy or poor joint design | Reduce energy, review energy director size |
| Horn cracking or failure | Fatigue at stress concentration, tuning drift, surface damage | Inspect for cracks, avoid sharp radii, retune, replace |
| Frequency drift or generator faults | Loose mounting, worn booster interface, thermal change | Torque mounting hardware, clean mating faces, check cooling |
| Horn heating | Poor mounting, loose coupling, excessive duty cycle | Verify nodal mounting, check torque, add cooling |
| Metal sticking to horn | Insufficient knurl, contamination, excessive energy | Clean tool, adjust knurl, tune parameters |
| Tool slip on part (metal) | Worn knurl, low force, anvil wear | Replace tooling, review clamping force |
| Part cracking (plastics) | Unsupported part, excessive amplitude | Improve nest support, reduce amplitude |
| Inconsistent welds across a wide horn | Non-uniform amplitude across the tool face | Modal analysis, redesign slots, replace horn |

### Maintenance and Safety

- **Tool inspection:** check horns and boosters for cracks, wear, and fretting at mating faces. Cracks in resonant tooling can propagate rapidly under cyclic stress.
- **Mating surface care:** stud and interface surfaces between converter, booster, and horn must be clean, flat, and torqued to specification. A thin film of suitable lubricant or dedicated coupling agent is often recommended by manufacturers, but follow vendor guidance.
- **Anvil maintenance:** clean and replace worn knurls or liners at set intervals.
- **Cooling:** monitor converter and generator temperature.
- **Hearing protection:** the high-pitched sound can be harmful, and subharmonic noise may occur at audible frequencies. Enclosures and hearing protection are common safeguards.
- **Pinch and crush hazards:** the press applies significant force. Use two-hand controls, light curtains, or guarding in accordance with applicable machine safety standards.
- **Tool storage and handling:** avoid dropping tooling or striking the contact surface, since small nicks change the resonance and create stress risers.

### Design Checklist

1. Define the material, thickness, joint geometry, and weld strength or sealing requirements.
2. Choose the frequency based on part size and process (lower for larger parts and greater energy, higher for small or delicate parts).
3. Select the stack: converter power rating, booster gain, and horn profile to hit the required tip amplitude.
4. Pick horn material and contact face (knurled for metals, smooth or matched contour for plastics).
5. Verify the horn design by FEA and experimental modal analysis for frequency, amplitude uniformity, and peak stress.
6. Design the anvil or nest for full support, correct alignment, hardness, and wear resistance.
7. Define the mounting at nodal planes, with isolation, rigidity, and cooling.
8. Select the actuator and force control strategy, including trigger force and profile.
9. Choose the control mode (time, energy, collapse, or hybrid) and set monitoring limits.
10. Validate with destructive testing, such as peel, shear, or leak testing, and statistical sampling across production conditions.

**Conclusion**

Ultrasonic welding tooling is a resonant, precision-tuned system in which every element (converter, booster, horn, anvil, and mounting) affects the delivered vibration and the repeatability of the weld. Horn geometry and material set frequency, amplitude, and fatigue life. The anvil and fixture determine how effectively energy reaches the joint. Metal and plastic welding require different vibration modes, contact surfaces, and joint designs. In robotic cells, success depends on nodal mounting, controlled force application, compliance, and process monitoring that detects drift and wear. Analytical estimates, such as half-wavelength sizing and gain products, are useful starting points, but final tooling must be validated by FEA, experimental tuning, and weld testing, and behavior may vary with equipment, materials, and operating conditions.

**Related Topics**

- Piezoelectric transducer design and impedance matching
- Finite element modal analysis of resonant horns
- Ultrasonic metal welding for battery tabs and busbars
- Joint design for ultrasonic plastic welding (energy directors, shear joints)
- Rotary and torsional ultrasonic welding systems
- Force control and compliance devices for contact-rich welding
- Process monitoring and weld quality prediction from power and displacement signatures
- Ultrasonic wire bonding and microelectronics tooling
- Ultrasonic additive manufacturing tooling
- Acoustic noise and operator safety in ultrasonic cells