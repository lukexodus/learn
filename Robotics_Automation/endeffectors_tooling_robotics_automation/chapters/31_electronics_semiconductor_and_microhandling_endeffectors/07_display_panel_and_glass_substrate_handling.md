## Display Panel and Glass Substrate Handling


### Overview and Scope

**Display panel and glass substrate handling** covers how large, thin, brittle sheets of glass (and the panels built on them) are picked, supported, transported, aligned, and released without breakage, contamination, electrostatic damage, or process-induced defects (such as visible "mura" non-uniformities). The sheets range from small mobile-display mother glass to Generation 10.5+ sheets of several square meters.

The handling end-effector must manage four conflicting demands:

- **Mechanical:** a sheet about 0.3-0.7 mm thick and several meters wide sags and flexes under its own weight.
- **Cleanliness:** particles and chemical residues on the surface cause pixel and thin-film defects.
- **Electrical:** contact separation generates static charge that can damage thin-film transistor (TFT) arrays.
- **Thermal and vacuum:** many process steps run hot, in vacuum, or in wet chemistry, which restricts the materials the end-effector can use.

Typical process stages where substrate handling occurs:

- TFT array fabrication: cleaning, deposition (CVD, PVD), photolithography, etch, strip, anneal
- Color-filter and OLED evaporation/encapsulation
- Cell assembly: alignment, sealant, liquid crystal fill or lamination
- Module assembly: polarizer attach, driver IC and flex-circuit bonding (ACF), backlight, cover glass lamination
- Flexible OLED: laser lift-off (LLO) from a carrier glass, ultra-thin glass (UTG) handling
- Emerging glass-core and panel-level packaging substrates

**Key Points**

- A flat glass sheet behaves as a **very flexible plate**. Sag scales with the fourth power of the unsupported span and inversely with the square of thickness, so support geometry dominates the design.
- Most large-substrate end-effectors are **multi-tine forks** that carry the glass by gravity and pad friction, not by suction or clamping.
- **Non-contact** methods (air flotation, Bernoulli, ultrasonic levitation) and **edge-contact** methods reduce surface contamination and contact marks, at the cost of positional control.
- Breakage almost always starts at **edge flaws** or contact points, so edge condition and contact geometry matter as much as the robot.
- ESD control, particle control, and thermal matching are design requirements for the end-effector, not afterthoughts.

---

### Substrate Characteristics

#### Generations and Sizes

Mother-glass dimensions are called "generations." Exact sizes differ by manufacturer and product line, so treat these as approximate.

| Generation | Approx. size (mm) | Typical use |
| --- | --- | --- |
| Gen 4.5 | 730 × 920 | Small panels, legacy lines |
| Gen 5 | 1100 × 1300 | Monitors, small TVs |
| Gen 6 | 1500 × 1850 | LTPS/OLED mobile, tablets |
| Gen 7 | ~1950 × 2250 | TV panels |
| Gen 8 / 8.5 | ~2200 × 2500 | TV and large monitor panels |
| Gen 10.5 / 11 | ~2940 × 3370 / ~3000 × 3320 | Large TV panels (65-75 in and above) |

#### Glass Properties

Display glass is typically an **alkali-free aluminoborosilicate** formulation, chosen so mobile ions do not poison the TFTs. Representative values (grade dependent):

| Property | Typical value |
| --- | --- |
| Density $\rho$ | ~2.38 g/cm³ |
| Young's modulus $E$ | ~74 GPa |
| Poisson's ratio $\nu$ | ~0.23 |
| CTE | ~3.2 ppm/K |
| Thickness | 0.3-0.7 mm (0.5 and 0.7 mm common) |
| Strain point | ~700 °C class |

Glass fails in tension from surface and edge flaws, so its strength is **statistical** (Weibull-like) rather than a single number. Allowable handling stress is set by the glass supplier and fab qualification data, and edge finish (cut, ground, polished) changes it substantially.

**Mass of a sheet** is $m = \rho\, t\, W\, L$. A 0.7 mm Gen 10.5 sheet weighs roughly 16-17 kg, and a 0.5 mm sheet roughly 12 kg.

---

### System Architecture

A typical large-substrate handling chain has these elements:

1. **Cassette or stocker:** stores sheets in slots, supported by edge pins, rods, or fork-slot supports.
2. **Atmospheric transfer robot:** a linear or articulated robot carrying a fork end-effector.
3. **Pre-aligner / orienter:** measures glass position and corrects offset.
4. **Load lock and vacuum transfer robot:** moves glass between atmosphere and process chambers.
5. **Process stage:** a heated chuck, electrostatic chuck, or lift-pin stage that receives the glass.
6. **Conveyors:** roller, air-flotation, or vertical-carrier transport between tools.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Glass Sag Between Fork Tines, Cross-Section (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="14" font-weight="bold">Glass Sag Between Fork Tines, Cross-Section (svg_diagram)</text>
<text x="400" y="38" text-anchor="middle" font-size="11" fill="#555">Deflection exaggerated for clarity</text>
<rect x="148" y="186" width="24" height="70" fill="#d9d9d9" stroke="#333" />
<rect x="348" y="186" width="24" height="70" fill="#d9d9d9" stroke="#333" />
<rect x="548" y="186" width="24" height="70" fill="#d9d9d9" stroke="#333" />
<rect x="145" y="256" width="430" height="16" fill="#bfbfbf" stroke="#333" />
<text x="360" y="268" text-anchor="middle" font-size="11">Fork spine (connects tines to robot wrist)</text>
<rect x="148" y="178" width="24" height="8" fill="#e8b4b4" stroke="#333" />
<rect x="348" y="178" width="24" height="8" fill="#e8b4b4" stroke="#333" />
<rect x="548" y="178" width="24" height="8" fill="#e8b4b4" stroke="#333" />
<path d="M40,192 Q100,176 160,178 Q260,214 360,178 Q460,214 560,178 Q620,176 680,192" fill="none" stroke="#1f5fa8" stroke-width="4" />
<text x="710" y="196" font-size="11" fill="#1f5fa8">Glass sheet</text>

<text x="110" y="150" text-anchor="middle" font-size="11">Overhang a</text>

<line x1="40" y1="160" x2="160" y2="160" stroke="#333" stroke-width="1.2" marker-start="url(#da)" marker-end="url(#da)" />

<text x="260" y="150" text-anchor="middle" font-size="11">Tine pitch p</text>

<line x1="160" y1="160" x2="360" y2="160" stroke="#333" stroke-width="1.2" marker-start="url(#da)" marker-end="url(#da)" />

<line x1="262" y1="180" x2="262" y2="196" stroke="#a00" stroke-width="1.5" marker-end="url(#da)" />
<text x="272" y="224" font-size="11" fill="#a00">Span sag</text>

<text x="160" y="300" text-anchor="middle" font-size="11">Friction pad</text>

<line x1="160" y1="290" x2="160" y2="188" stroke="#777" stroke-width="1" stroke-dasharray="4,3" />

<text x="400" y="320" text-anchor="middle" font-size="11" fill="#555">Sag grows with the fourth power of p, and falls with the square of glass thickness.</text>

</svg>

The flow of a sheet through a cluster-type tool:

```mermaid
flowchart TD
    A["Cassette in stocker"] --> B["Atmospheric robot picks sheet with fork"]
    B --> C["Pre-aligner measures edge position"]
    C --> D{"Offset within tolerance?"}
    D -- "No" --> E["Correct offset by fork placement or re-align"]
    E --> C
    D -- "Yes" --> F["Load lock pump-down"]
    F --> G["Vacuum robot transfers to process chamber"]
    G --> H["Lift pins receive glass, fork retracts"]
    H --> I["Pins lower glass onto chuck"]
    I --> J["Process step (deposition, etch, anneal)"]
    J --> K["Pins lift glass, fork extracts"]
    K --> L["Load lock vent and return to cassette"]
```

---

### End-Effector Types

#### Multi-Tine Fork

The fork is the standard carrier for large rigid glass. A spine attached to the robot wrist carries parallel tines that slide under the sheet in the cassette or onto a stage between lift pins.

Design considerations:

- **Tine count and pitch:** set by allowable sag and stress of the glass (see the mechanics section). Larger generations need more tines or a tighter pitch.
- **Tine cross-section:** thin enough to enter the cassette slot gap with clearance, but stiff enough to limit its own droop. Hollow or sandwich carbon-fiber (CFRP) tines give high specific stiffness.
- **Pre-camber:** tines can be built with a slight upward curvature so they are flat under the glass load.
- **Material by environment:**
  - Atmosphere, ambient temperature: CFRP, anodized aluminum, or coated composites.
  - Elevated temperature and vacuum: alumina or silicon-carbide ceramic, quartz, or stainless steel with ceramic pads.
- **Thermal match:** a long metal tine expands far more than glass, so pad contact must allow sliding or the fork must be designed to accommodate the differential growth.
- **Collision clearance:** tine thickness, droop, and fork positioning error must all fit inside the cassette slot pitch.

#### Contact Pad Materials

Pads on top of the tines carry the glass. The pad is the only contact surface, so it governs friction, particle generation, contamination, and electrostatic behavior.

| Pad material | Strengths | Limitations (typical) |
| --- | --- | --- |
| Fluoroelastomer (FKM, e.g., Viton) | High friction, good wear | Moderate temperature limit, can outgas |
| Perfluoroelastomer (FFKM) | Chemical and thermal resistance, low outgassing | High cost |
| PEEK (including ESD grades) | Clean, hard, stable, dissipative grades available | Lower friction, can mark thin films if hard contact is poor |
| Polyimide | High temperature capability | Hard, lower friction, brittle |
| Alumina or other ceramics | Very high temperature, low particle | Hard contact, lower friction, chipping risk |
| Silicone elastomers | Very high friction, soft | Siloxane transfer can contaminate surfaces; commonly excluded in display fabs |

Specifications vary by fab, and material choice needs qualification against the specific process film stack and chemistry. Friction coefficients depend strongly on humidity, contamination, surface roughness, and pad wear.

**Pad design practices:**

- Use **small contact areas with rounded or domed shapes** to reduce contact marks and particle transfer, but not so small that point loads cause glass damage.
- Specify a **dissipative resistance** (commonly in the range of about $10^6$-$10^9\ \Omega$) so charge can bleed through the pad and tine to ground.
- Track **pad wear and replacement interval**, because worn pads change friction and shed particles.

#### Edge Grippers and Clamps

Edge grippers contact only the perimeter of the sheet, leaving the face free.

- Used for vertical handling, carriers, and in-line transport.
- Limits: edge contact concentrates load on the edge, which is the weakest region of the glass. Contact force must be controlled, and edge chips are the main risk.
- Often combined with **edge stoppers** on a fork that prevent sheet slide during acceleration, with a clearance gap to avoid constant edge contact.

#### Vacuum Suction

- Vacuum cups or pad arrays hold the sheet from one face.
- Holding force is $F = \Delta p \cdot A_{\text{eff}}$. For a 30 mm cup with $\Delta p = 60\ \text{kPa}$, $A = \pi (0.015)^2 \approx 7.07\times10^{-4}\ \text{m}^2$, so $F \approx 42\ \text{N}$ per cup.
- Used for cell and module assembly, smaller panels, and flexible/laminated stacks, and for **transferring from the back (non-active) side**.
- Risks: local suction marks, particle suction, and bending stress around cup boundaries. Porous ceramic chucks distribute vacuum and reduce local deflection.
- Not usable inside high vacuum, so chamber robots rely on gravity, edges, or electrostatic force.

#### Non-Contact Handling

| Method | Principle | Typical use | Limitation |
| --- | --- | --- | --- |
| Air flotation | Pressurized air film (with optional vacuum preload) levitates glass above a plate | Coating, inspection, cleaning, transport | Low lateral stiffness, requires clean air, position control relies on edges/guides |
| Bernoulli gripper | High-velocity radial flow creates a low-pressure region that attracts the glass while keeping a gap | Picking thin sheets with no face contact | Glass flutter, small gap tolerance, lateral hold needs guides |
| Ultrasonic levitation | Squeeze-film from high-frequency vibration | Small or thin parts | Limited load capacity, acoustic noise |

Non-contact methods remove face contact and its marks, but lateral position control is weaker than contact methods. Many systems combine non-contact support with edge guides or pushers for position.

#### Electrostatic Chucks (ESC) and Lift Pins

- **ESC** holds glass on a process stage in vacuum (dry etch, PVD) using electrostatic force between the chuck electrodes and the dielectric glass. It provides good thermal contact for temperature control.
- **Lift pins** protrude through the stage to receive the glass from the fork, then lower it to the stage. A Gen 10.5 stage may use a large number of pins.
- Pin position, pin tip material, and pin timing affect **pin marks** (localized mura caused by thermal or electrostatic contact differences). Pin layouts are tuned to minimize both glass sag between pins and visible marks.

#### Roller and Conveyor Handling

- **Roller conveyors:** carry sheets through wet processes (cleaning, develop, etch, strip). Roller pitch must keep span sag small, roller surfaces must be clean and nonabrasive, and shaft alignment must be tight so sheets do not skew.
- **Air-flotation conveyors:** used where face contact is not allowed.
- **Vertical carriers:** large in-line PVD systems and some cleaning or coating processes carry the glass nearly vertical (tilted a few degrees) in a carrier, reducing the footprint and sag issues. Loading and unloading require tilt mechanisms.

---

### Mechanics of Glass Support

#### Sag Between Supports

When glass spans two parallel supports (fork tines), a plate bending **cylindrically** across the span behaves like a beam. Using the plate modulus $E' = E/(1-\nu^2)$ and gravity load per unit area $q = \rho g t$, the midspan sag for a simply supported span $L$ is:

$$\delta_{\text{span}} = \frac{5}{32}\,\frac{\rho\, g\, L^{4}}{E'\, t^{2}}$$

The maximum bending stress at midspan is:

$$\sigma_{\max} = \frac{3}{4}\,\frac{\rho\, g\, L^{2}}{t}$$

For an overhang of length $a$ beyond the last support (cantilever):

$$\delta_{\text{overhang}} = \frac{3}{2}\,\frac{\rho\, g\, a^{4}}{E'\, t^{2}}, \qquad \sigma_{\text{root}} = 3\,\frac{\rho\, g\, a^{2}}{t}$$

The sag is independent of how heavy the glass is per unit area in the sense that thickness cancels partly: the load grows as $t$ while stiffness grows as $t^3$, giving net $1/t^2$ dependence.

These are 1D approximations. A real sheet is a 2D plate with finite width, free edges, and multiple supports, so finite element analysis is used for final design. [Inference: accuracy of the beam model improves when the span is much smaller than the dimension along the tines.]

**Tine position for two supports.** For a uniform load on a beam of length $L$ with two symmetric supports, placing each support roughly $0.2L$ to $0.22L$ from the nearest end balances the end droop against the center sag. Real layouts use more tines for large sheets.

#### Fork Tine Deflection

A cantilever tine carrying distributed load $w$ (own weight plus its share of glass weight, in N/m) over length $L_f$ droops by:

$$\delta_f = \frac{w\, L_f^{4}}{8\, E_f I_f}$$

The first bending resonance of a uniform cantilever is:

$$f_1 = \frac{(1.875)^2}{2\pi}\sqrt{\frac{E_f I_f}{\mu\, L_f^{4}}}$$

where $\mu$ is the mass per unit length. A low $f_1$ means the fork tip rings after a stop, and the glass can walk on the pads. Reduce it with stiffer, lighter sections (CFRP box or sandwich), shorter reach, and acceleration profile shaping such as jerk limiting or input shaping at the resonance.

#### Cassette Slot Gap

The fork must fit between the glass in the slot above and the glass below. Required clearance must exceed the sum of:

- Fork thickness and its droop under load
- Glass sag in the cassette between its supports
- Cassette slot positional tolerance and robot teaching error
- Vertical position error during insertion

This is a stack-up, so the fork gets thinner and stiffer as the sheet grows.

---

### Friction, Acceleration, and Slip

A sheet sitting on friction pads stays put as long as the inertial force is below the friction limit. For a horizontal acceleration $a$:

$$m\,a \le \mu\, m\, g \;\Rightarrow\; a_{\max} = \frac{\mu\, g}{SF}$$

where $SF$ is a safety factor. With $\mu = 0.5$ and $SF = 2$, $a_{\max} \approx 2.45\ \text{m/s}^2$. Pad friction varies with humidity, contamination, and wear, so the safety factor should be generous.

Practical measures:

- Use S-curve (jerk-limited) trajectories.
- Add edge stoppers with clearance for abnormal events.
- Include a **slip check** after pickup or transfer using the pre-aligner or in-chamber sensing.
- Limit tilt and rotation rates during rotation of the arm.

---

### Thermal Considerations

Thermal expansion of the glass is $\Delta L = \alpha_g\, L\, \Delta T$. A 3.37 m edge heated by 100 K with $\alpha_g = 3.2\ \text{ppm/K}$ grows about 1.07 mm.

A long aluminum fork ($\alpha \approx 23\ \text{ppm/K}$) heated by the same amount grows about 7.8 mm, so the pad-to-glass contact must allow slip or the design must match materials.

Other thermal factors:

- **Thermal gradients** inside the glass cause stress. Heating or cooling too quickly, or contact with a hot tine, can crack the sheet. Gradual ramps and pre-heat positions are common.
- **Compaction and warp** at elevated temperature change the glass dimensions slightly, which matters for overlay between process layers.
- **Hot-fork materials** must retain stiffness and avoid outgassing in vacuum.

---

### Electrostatic Discharge and Charge Control

Contact and separation between glass and pads, rollers, or lift pins transfers charge. Glass is an excellent insulator, so charge on the surface stays and can reach high voltages. The voltage on a charged region is $V = Q/C$, where the capacitance of a glass-to-conductor gap is approximately $C = \varepsilon_0 \varepsilon_r A / d$. As glass is lifted away from a stage, $C$ falls rapidly and $V$ rises for the same charge.

Mitigation:

- Use **dissipative pad and tine materials** tied to ground.
- **Slow separation** during lift-off (pin speed profiles that limit peeling rate).
- **Ionizers** (corona or soft X-ray) at pre-alignment, cassettes, and conveyors.
- Control **humidity** where the process allows.
- Monitor surface potential with non-contact electrostatic voltmeters.
- Follow established ESD control programs (for example, ANSI/ESD S20.20 or IEC 61340-5-1 for general electronics practice), adapted to the fab's requirements.

ESD events can damage TFT gates, create latent defects, and attract particles to the surface.

---

### Particle and Contamination Control

- **Particle sources:** pad wear, cassette slot rubbing, roller wear, robot belts and seals, and glass edge chips (cullet).
- **Design rules:** minimize sliding contact, use hard-wearing low-shed materials, shield moving parts, and place particle sources below the glass level where possible. Downflow in the cleanroom helps carry particles away.
- **Cleanliness** around array and cell tools is commonly in the ISO Class 5-6 range, with variation by fab and process. [Inference: exact limits depend on the process node and product.]
- **Chemical contamination:** avoid silicone, plasticizer-rich polymers, and lubricants that can transfer to the glass surface and degrade film adhesion or liquid crystal alignment.
- **Edge chipping** creates glass fragments. Edge finishing, soft pad contact, and collision-free teaching reduce them.

---

### Alignment, Sensing, and Calibration

#### Position Measurement

- **Pre-aligners** measure the sheet's edges and corners with line-scan cameras or laser sensors, then compute $(\Delta x, \Delta y, \Delta\theta)$ and correct by repositioning.
- **Fork-mounted or chamber sensors** detect presence and mapping (is there glass in this slot?). Transmissive and reflective optical sensors both work on clear glass, with attention to the sensor wavelength, edge detection, and slot geometry.
- **In-chamber vision** can verify position on the stage before processing.

Typical placement accuracy needs depend on the process step. Many handling steps work in the ±0.1 to ±1 mm range, with lithography and bonding requiring much tighter final alignment done by the process tool's own alignment system rather than by the transport robot. [Inference: ranges vary by tool and process.]

#### Teaching and Calibration

- Robot arm teaching points for each cassette slot, stage, and load lock must be calibrated against **fork droop**, **thermal expansion**, and **slot position**.
- **Auto-teach** routines use sensors on the fork to find slot and stage coordinates.
- Re-teach after maintenance, thermal events, or collisions.

#### Breakage Detection

- Sensors can detect missing glass, broken glass, or abnormal tilt before and after a transfer.
- Interlocks stop motion and limit damage when an abnormal condition occurs.

---

### Application-Specific Handling

#### TFT Array and Color Filter Lines

Large mother glass moves by fork and roller conveyor through cleaning, coating, exposure, development, etching, and strip. Lift pins and air-flotation stages are used at coating and exposure.

#### OLED and Flexible Displays

- **Evaporation of OLED materials** uses fine metal masks (FMM) held against the glass. Substrate and mask alignment accuracy and mask sag management are critical, so the handling system tightly controls substrate position and chuck flatness.
- **Flexible OLED** is built on a polyimide layer on a rigid carrier glass. The carrier is handled like a rigid sheet, and after **laser lift-off** the thin flexible film is handled with vacuum chucks or non-contact methods, because it has no bending stiffness of its own.
- **Ultra-thin glass (UTG)** for foldable displays is only tens of micrometers thick, so it is handled in carriers or with tightly controlled soft contact and edge protection.

#### Cell and Module Assembly

- Panels are smaller, so vacuum chucks and soft-tipped grippers are common.
- Driver IC and flex-circuit bonding uses precise alignment with a support block under the bonded edge to avoid bending the glass.
- Polarizer lamination uses controlled roll or vacuum lamination to avoid bubbles, with careful panel support.

#### Glass Core and Panel-Level Packaging

Glass substrates for advanced packaging use panel formats in the order of 500-600 mm. They require the same sag, edge, and particle controls, plus tighter flatness and placement tolerances for fine-pitch redistribution layers. Panel carriers and edge-support frames are common.

---

### Implementation Examples

#### Sag and Stress Calculator (Python)

```python
import math

RHO = 2380.0      # kg/m^3, representative display glass
E = 73.6e9        # Pa, representative Young's modulus
NU = 0.23
G = 9.81
E_PLATE = E / (1.0 - NU**2)


def sag_simply_supported(L, t):
    """Midspan sag (m) of glass spanning two tines, cylindrical-bending beam model."""
    return (5.0 / 32.0) * RHO * G * L**4 / (E_PLATE * t**2)


def stress_simply_supported(L, t):
    """Peak bending stress (Pa) at midspan."""
    return 0.75 * RHO * G * L**2 / t


def sag_overhang(a, t):
    """Tip droop (m) of a free overhang of length a."""
    return 1.5 * RHO * G * a**4 / (E_PLATE * t**2)


def max_accel(mu, safety_factor=2.0):
    """Maximum horizontal acceleration (m/s^2) before pad slip."""
    return mu * G / safety_factor


if __name__ == "__main__":
    for t_mm in (0.5, 0.7):
        for L in (0.3, 0.5, 1.0):
            t = t_mm / 1000.0
            s = sag_simply_supported(L, t)
            sig = stress_simply_supported(L, t)
            print(f"t={t_mm:.1f} mm  L={L:.1f} m  sag={s*1e3:7.2f} mm  stress={sig/1e6:6.2f} MPa")
    for mu in (0.3, 0.5, 0.8):
        print(f"mu={mu:.1f}  a_max={max_accel(mu):.2f} m/s^2")
```

**Output**

```plaintext
t=0.5 mm  L=0.3 m  sag=   1.52 mm  stress=  3.15 MPa
t=0.5 mm  L=0.5 m  sag=  11.74 mm  stress=  8.76 MPa
t=0.5 mm  L=1.0 m  sag= 187.78 mm  stress= 35.02 MPa
t=0.7 mm  L=0.3 m  sag=   0.78 mm  stress=  2.25 MPa
t=0.7 mm  L=0.5 m  sag=   5.99 mm  stress=  6.25 MPa
t=0.7 mm  L=1.0 m  sag=  95.80 mm  stress= 25.02 MPa
mu=0.3  a_max=1.47 m/s^2
mu=0.5  a_max=2.45 m/s^2
mu=0.8  a_max=3.92 m/s^2
```

Values are rounded and depend on the assumed material constants. The jump from 0.5 m to 1.0 m spans (about 16x sag) illustrates the $L^4$ scaling, and why large sheets need many closely spaced supports.

#### Sheet Mass and Vacuum Cup Count (Python)

```python
import math

RHO = 2380.0
G = 9.81


def sheet_mass(width_m, length_m, t_m):
    return RHO * width_m * length_m * t_m


def cups_needed(mass_kg, cup_dia_m, delta_p_pa, safety_factor=3.0):
    """Number of identical vacuum cups to lift a sheet (ignores bending stress)."""
    area = math.pi * (cup_dia_m / 2.0) ** 2
    force_per_cup = delta_p_pa * area
    return math.ceil(safety_factor * mass_kg * G / force_per_cup)


if __name__ == "__main__":
    cases = {
        "Gen 6    0.5 mm": (1.50, 1.85, 0.0005),
        "Gen 8.5  0.7 mm": (2.20, 2.50, 0.0007),
        "Gen 10.5 0.5 mm": (2.94, 3.37, 0.0005),
        "Gen 10.5 0.7 mm": (2.94, 3.37, 0.0007),
    }
    for name, (w, l, t) in cases.items():
        m = sheet_mass(w, l, t)
        n = cups_needed(m, 0.03, 60e3)
        print(f"{name}: mass={m:5.2f} kg, cups(30 mm, 60 kPa, SF=3) >= {n}")
```

**Output**

```plaintext
Gen 6    0.5 mm: mass= 3.30 kg, cups(30 mm, 60 kPa, SF=3) >= 3
Gen 8.5  0.7 mm: mass= 9.16 kg, cups(30 mm, 60 kPa, SF=3) >= 7
Gen 10.5 0.5 mm: mass=11.79 kg, cups(30 mm, 60 kPa, SF=3) >= 9
Gen 10.5 0.7 mm: mass=16.51 kg, cups(30 mm, 60 kPa, SF=3) >= 12
```

The cup count is a lower bound from force only. The cup layout must also keep bending stress and sag within glass limits, so real tools use many more points or a distributed porous chuck.

---

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Typical countermeasures |
| --- | --- | --- |
| Sheet cracks during transfer | Edge flaw, collision, excess sag stress, thermal gradient | Edge inspection, increase tine count, re-teach, slow ramps |
| Edge chips and cullet | Contact with cassette, stopper, or gripper | Soft contact, clearance gaps, teaching verification |
| Sheet slides on fork | Low pad friction, contamination, worn pads, high acceleration | Clean or replace pads, jerk-limited profiles, edge stoppers |
| Particle defects on panels | Pad wear, slot rubbing, roller shedding, airflow | Material change, filter and flow review, shielding |
| Pin marks or contact mura | Pin material, timing, charge, temperature difference | Pin layout and tip redesign, slower contact, ionizers |
| ESD damage or latent defects | High charge from separation | Grounded dissipative paths, ionization, slower peel |
| Fork collides with cassette glass | Droop, teaching drift, slot stack-up | Pre-camber, auto-teach, mapping before insertion |
| Position error after transfer | Slip, fork vibration, thermal growth | Input shaping, stiffer fork, post-transfer alignment |
| Glass flutter on Bernoulli gripper | Gap too large or flow unstable | Adjust nozzle layout, add guides, reduce flow |
| Warp or overlay shift | Thermal history or stress release | Thermal management, process matching |

---

### Design and Selection Guide

| Requirement | Suggested approach |
| --- | --- |
| Large rigid mother glass, atmospheric | Multi-tine CFRP fork with dissipative pads and edge stoppers |
| Hot or vacuum process chamber | Ceramic or metal tines with ceramic pads, lift-pin transfer, ESC on stage |
| No face contact allowed | Air-flotation or Bernoulli support with edge guides |
| Flexible film or UTG | Carrier-based handling, porous vacuum chuck, soft edge protection |
| Wet process lines | Roller conveyors with controlled pitch and clean, nonabrasive rollers |
| Vertical in-line coating | Carrier with edge clamps and tilt/load station |
| Panel assembly and bonding | Vacuum chucks with back-up support under bonding zone |

**Design checklist:**

1. Compute sag and stress for the real tine pitch and overhang, then confirm with finite element analysis.
2. Verify slot-gap stack-up (fork thickness, droop, glass sag, teaching error).
3. Select pad material for friction, temperature, cleanliness, and ESD behavior, and set a replacement schedule.
4. Check thermal expansion mismatch between tine and glass over the operating range.
5. Define acceleration limits from friction with a safety factor, and add shaping at the fork resonance.
6. Provide grounding, ionization, and surface-potential monitoring.
7. Add mapping, edge detection, and breakage sensing with interlocks.
8. Qualify against defect data (particles, pin marks, mura), not only mechanical tests.

**Conclusion**

Handling display glass is a **support-geometry and contact-control problem** before it is a robot problem. Thin, wide, brittle sheets sag with the fourth power of the unsupported span, break from edge flaws, and pick up charge and particles wherever they touch. Successful designs size the tine pitch from a sag and stress analysis, choose pad materials for friction, cleanliness, and thermal behavior, control acceleration against slip limits, and manage ESD and particles as design requirements. The choice among forks, edge grippers, vacuum, and non-contact methods follows the process step, the glass thickness, and whether the sheet may be touched on its active face.

**Related Topics**

- Fork end-effector structural design and CFRP laminate optimization
- Large-glass vacuum transfer robots and linear-track systems
- Lift-pin stage design and pin-mark (mura) mitigation
- Electrostatic chuck physics for insulating substrates
- Air-flotation and Bernoulli gripper design
- ESD measurement and ionizer selection for insulating substrates
- Cleanroom particle control and cassette design for large glass
- Flexible OLED laser lift-off and carrier handling
- Ultra-thin glass (UTG) handling and edge strength engineering
- Glass-core substrates and panel-level packaging handling
- Finite element modeling of thin-plate contact and sag
- Vibration suppression and input shaping for long-reach end-effectors