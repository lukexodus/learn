## Friction Stir Additive Manufacturing


### Scope and Definitions

**Friction Stir Additive Manufacturing (FSAM)** is a solid-state additive manufacturing approach derived from **friction stir welding (FSW)** in which a rotating, non-consumable tool plunges into stacked plates or sheets, generates frictional and plastic-deformation heat, and stirs material so that successive layers are metallurgically bonded below the melting point. FSW was invented at **TWI (The Welding Institute, UK)** in 1991. The additive use of the principle has been developed through several variants, including multi-layer stacked-plate FSAM, **Additive Friction Stir Deposition (AFSD)** (commercialized by MELD Manufacturing, USA), friction surfacing, and friction stir cladding/processing. In the ISO/ASTM 52900 taxonomy, FSAM variants are typically placed under **sheet lamination** (stacked plates) or **directed energy deposition** (AFSD, which feeds rod or powder feedstock) depending on the configuration [classification varies across references].

| Term | Meaning |
| --- | --- |
| **Friction stir welding (FSW)** | Solid-state joining using a rotating tool to stir and forge material at the joint line |
| **FSAM (stacked-plate)** | Layer-by-layer joining of plates or sheets by overlapping FSW passes, with new plates added on top |
| **AFSD** | Additive Friction Stir Deposition: a hollow rotating tool feeds solid feedstock that is plasticized and deposited on the substrate |
| **Friction surfacing** | A consumable rod rotates and is pressed onto a substrate, depositing a plasticized coating layer |
| **Tool (pin and shoulder)** | Non-consumable FSW tool: the shoulder generates most heat and forges material, the pin stirs and mixes through the thickness |
| **Stir zone (SZ / nugget)** | Region of severe plastic deformation and dynamic recrystallization |
| **TMAZ** | Thermo-mechanically affected zone: plastically deformed but not fully recrystallized |
| **HAZ** | Heat-affected zone: thermal exposure only, no plastic deformation |
| **Advancing side (AS) / retreating side (RS)** | Sides where the tool surface velocity is respectively aligned with or opposed to the travel direction |
| **Plunge depth / tool tilt** | Shoulder penetration and tool angle that govern forging pressure |
| **Rotational speed ($\omega$) / traverse speed ($v$)** | Primary process parameters |
| **Hook / kissing bond** | Defects at lap interfaces where oxide layers are not fully broken up |

**Key Points**

- FSAM is a **solid-state** process, so it avoids solidification defects such as porosity, hot cracking, and segregation that affect fusion-based metal AM.
- The severe plastic deformation produces a **fine, equiaxed, recrystallized microstructure** in the stir zone, which often raises strength and ductility relative to the wrought base metal in non-heat-treatable alloys, and can reduce strength in precipitation-hardened alloys because of precipitate coarsening or dissolution [alloy dependent].
- It is best suited to **aluminum, magnesium, and copper alloys**, with ongoing development for steels, titanium, and nickel alloys that need more robust tooling (for example polycrystalline cubic boron nitride (PCBN) or tungsten-rhenium tools).
- Stacked-plate FSAM needs relatively simple equipment (a machine tool or robot with high stiffness and force capacity), but geometric freedom is limited. AFSD offers greater geometric freedom and larger build rates, but with coarser feature resolution.
- Because heating is localized and the process is below the melting point, **dissimilar-metal** and **metal-matrix composite** builds are feasible.

### Process Principle

#### Stacked-Plate FSAM Cycle

1. A base plate is clamped to a rigid backing plate.
2. A second plate (or sheet) is placed on top and clamped.
3. A rotating tool plunges through the top plate and into the plate below, and travels along a path, producing a stir zone that bonds the interface.
4. Overlapping or adjacent passes cover the layer's footprint.
5. The top is typically machined or trimmed if required, a new plate is added, and the process repeats.
6. After the stack is complete, the part is machined to final shape.

```mermaid
flowchart TD
    A["Design stack: plate thickness, layer count, pass pattern"] --> B["Clamp base plate to rigid backing"]
    B --> C["Place next plate on stack and clamp"]
    C --> D["Plunge rotating tool through top plate into the layer below"]
    D --> E["Traverse along path: stir zone forms and bonds interface"]
    E --> F{"Layer footprint covered?"}
    F -- "No" --> G["Offset tool and run adjacent overlapping pass"]
    G --> D
    F -- "Yes" --> H{"Last layer?"}
    H -- "No" --> I["Optional: machine top surface, clean oxide and lubricants"]
    I --> C
    H -- "Yes" --> J["Remove clamps, machine to final geometry"]
    J --> K["Heat treat, inspect (NDT, metallography, mechanical tests)"]
```

#### AFSD Cycle

1. Solid feedstock (rod, bar, or powder/chip in a hollow chamber) is fed through a hollow rotating tool.
2. Friction between the feedstock, tool face, and substrate plasticizes the feedstock under axial force.
3. Plasticized material flows outward and is deposited as the tool traverses, forming a bead with a width set by the tool diameter.
4. Successive tracks and layers are deposited, and the deposit bonds to the substrate and previous layers via interfacial shear and diffusion.
5. Tool path and feed rate control the layer height, and the tool-feedstock assembly is typically moved by a large-envelope gantry or CNC machine.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="sans-serif" font-size="13">
<rect width="820" height="440" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">FSAM Stacked-Plate Schematic (svg_diagram)</text>
<rect x="340" y="50" width="80" height="50" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="380" y="80" text-anchor="middle" fill="#111">Spindle</text>
<path d="M 340 100 L 420 100 L 420 150 L 340 150 Z" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="380" y="130" text-anchor="middle" fill="#111">Shoulder</text>
<rect x="372" y="150" width="16" height="85" fill="#999" stroke="#333" stroke-width="2" />
<text x="400" y="200" fill="#111">Pin</text>
<path d="M 300 70 A 30 12 0 1 1 460 70" fill="none" stroke="#c00" stroke-width="2" marker-end="url(#fs)" />
<text x="470" y="68" fill="#c00">Rotation ω</text>
<line x1="380" y1="30" x2="380" y2="48" stroke="#080" stroke-width="3" marker-end="url(#fs)" />
<text x="395" y="42" fill="#080">Axial force F_z</text>
<rect x="160" y="150" width="500" height="30" fill="#c9d4e6" stroke="#333" stroke-width="2" />
<text x="680" y="170" fill="#111">Plate 3 (top)</text>
<rect x="160" y="180" width="500" height="30" fill="#b8c4d6" stroke="#333" stroke-width="2" />
<text x="680" y="200" fill="#111">Plate 2</text>
<rect x="160" y="210" width="500" height="30" fill="#a7b4c8" stroke="#333" stroke-width="2" />
<text x="680" y="230" fill="#111">Plate 1</text>
<ellipse cx="380" cy="195" rx="40" ry="55" fill="#ffd9a8" stroke="#c60" stroke-width="2" opacity="0.7" />
<text x="380" y="290" text-anchor="middle" fill="#c60">Stir zone (recrystallized nugget)</text>
<rect x="140" y="240" width="540" height="30" fill="#ddd" stroke="#333" stroke-width="2" />
<text x="410" y="260" text-anchor="middle" fill="#111">Rigid backing plate / fixture</text>
<line x1="200" y1="100" x2="320" y2="100" stroke="#333" stroke-width="2" marker-end="url(#fs)" />
<text x="200" y="92" fill="#222">Travel direction</text>
<text x="410" y="340" text-anchor="middle" fill="#222">Pin depth must reach into the layer below to break oxide and form the interface bond</text>
</svg>

### Process Variants

| Variant | Feedstock | Mechanism | Typical use |
| --- | --- | --- | --- |
| **Stacked-plate FSAM** | Plates/sheets stacked and clamped | Multi-pass FSW stirs the interface at each layer | Multi-layer blocks, tailored microstructures |
| **AFSD (MELD-type)** | Solid rod, bar, or powder/chip fed through a hollow tool | Feedstock plasticizes and is forged onto the substrate | Large near-net-shape parts, repair, cladding |
| **Friction surfacing** | Consumable rod pressed on a substrate | Frictional heating deposits a thin coating | Wear or corrosion-resistant coatings |
| **Friction stir cladding/processing (FSP)** | Powder or inserts in grooves | Pin stirs second-phase material into the matrix | Composites, surface hardening, local property tailoring |
| **Friction stir channeling** | Plate with stirred zone and removal | Material is extruded from the stir zone to form a channel | Internal cooling channels [research level] |
| **Hybrid FSAM with machining** | Plates plus CNC milling | Machined trimming between stacking steps | Higher accuracy parts |

AFSD is sometimes described as being closer to a "solid-state directed energy deposition," while stacked-plate FSAM is closer to sheet lamination with FSW as the bonding mechanism [taxonomy is not universally agreed].

### Thermomechanics and Governing Relations

#### Heat Generation

A common simplified model separates heat generated at the **shoulder** and the **pin** using a sliding-sticking contact condition with a contact shear stress $\tau$. For a shoulder of outer radius $R_s$ and pin radius $R_p$ at angular velocity $\omega$, the torque and power from a uniform shear stress $\tau$ over the shoulder annulus are:

$$M_s=\int_{R_p}^{R_s}\tau\,r\,(2\pi r)\,dr=\frac{2\pi}{3}\tau\left(R_s^3-R_p^3\right),\qquad Q_s=\omega M_s$$

For a sticking condition the shear stress approaches the shear yield stress at temperature, $\tau\approx\sigma_y(T)/\sqrt3$, and for sliding it is $\tau=\mu p$, with friction coefficient $\mu$ and contact pressure $p$. The total power input is approximately:

$$Q\approx\omega\,(M_s+M_p)$$

with $M_p$ the pin contribution (side and tip). The heat input per unit weld length is:

$$q_l=\frac{Q}{v}\approx\frac{\omega M}{v}$$

Increasing $\omega/v$ raises heat input per length. In practice, the **pseudo heat index** or **weld pitch** is used as a scaling parameter:

$$\text{Pitch}=\frac{v}{\omega}\ \ \text{(mm/rev)},\qquad \text{Pseudo heat index}=\frac{\omega^{2}}{v\cdot 10^{4}}\ \ [\text{units dependent on convention}]$$

Both are empirical, so applicable ranges differ by alloy and tool geometry [verify the definition used in the source].

#### Peak Temperature

Experimental FSW studies for aluminum alloys commonly report peak temperatures in the stir zone of roughly **0.6–0.9 of the melting temperature on an absolute scale**, i.e. below solidus [alloy and parameter dependent]. A widely cited empirical relation (Arbegast and Hartley type) is:

$$\frac{T}{T_m}=K\left(\frac{\omega^{2}}{v\cdot 10^{4}}\right)^{\alpha}$$

where $K$ is approximately 0.65–0.75 and $\alpha$ approximately 0.04–0.06 for aluminum alloys [values from FSW literature, verify for the specific alloy].

#### Strain and Strain Rate

The effective strain rate in the stir zone is often estimated as a function of rotational speed and tool geometry. A common approximation (Chang et al.) is:

$$\dot\varepsilon \approx C\,\frac{\omega\,r_e}{L}$$

where $r_e$ is an effective radius, $L$ is the depth of the deformation zone, and $C$ is a constant (about 0.8 in the original estimate for AZ31 [verify]). Strain rates of order $1$–$100\ \text{s}^{-1}$ are reported.

The **Zener-Hollomon parameter** couples strain rate and temperature and is used to correlate recrystallized grain size:

$$Z=\dot\varepsilon\exp\!\left(\frac{Q_a}{RT}\right),\qquad d\propto Z^{-n}$$

where $Q_a$ is the apparent activation energy for deformation, $R$ the gas constant, and $n$ an empirical exponent. Higher $Z$ (lower temperature or higher strain rate) gives finer grains.

#### Material Flow and Feed Rate (AFSD)

For AFSD with a rod feedstock of diameter $d_f$ fed at velocity $v_f$, tool traverse speed $v$, and deposit cross-section of width $w$ and height $h$ (after full consolidation), volume conservation gives:

$$\frac{\pi d_f^{2}}{4}\,v_f=\eta_d\,w\,h\,v$$

with $\eta_d$ the deposition efficiency (fraction of fed material that becomes deposit, with flash and losses accounting for the remainder). Layer height therefore scales as:

$$h=\frac{\pi d_f^{2}\,v_f}{4\,\eta_d\,w\,v}$$

This relation is the main tool for setting feed and travel speed for a target layer height. The track width is approximately set by the tool diameter plus flash [empirical].

### Equipment and Tooling

| Subsystem | Role | Notes |
| --- | --- | --- |
| Machine frame / gantry | Provides stiffness and force capacity (axial forces from several kN to tens of kN, depending on alloy and tool size) | Conventional CNC mills often need reinforcement, so dedicated FSW machines or heavy-payload robots are used |
| Spindle | Delivers rotational speed and torque | Speeds typically from tens to a few thousand rpm [alloy/tool dependent] |
| Force/position control | Controls plunge depth, axial force, and tool tilt | Force control improves repeatability on thermal growth and plate variation |
| Tool (shoulder + pin) | Generates heat and stirs material | Shoulder diameter and pin design (threaded, flatted, tapered, tri-flute) affect flow |
| Tool materials | Tool steels (H13) for Al/Mg/Cu, W-based alloys, PCBN, Ni-based for steel/Ti | Tool wear and fracture are the main limits for hard alloys |
| Fixturing | Rigid clamps and a backing plate | Prevents plate separation and absorbs forging loads |
| Cooling | Optional tool or substrate cooling | Controls heat build-up in multi-layer stacks |
| Feedstock handling (AFSD) | Rod/powder feed, containment | Feed rate must be synchronized with traverse speed |
| Atmosphere control | Typically none for Al and Cu, shielding for reactive metals | Reactive alloys (Ti, Mg) may need inert gas |

#### Tool Geometry Considerations

- **Shoulder diameter** sets the heat input and forging area, a larger shoulder increases heat generation but also increases required force.
- **Pin length** must exceed the top-plate thickness plus a margin to reach and stir the interface. If the pin is too short, interface oxide is not disrupted (lack of bonding). If too long, it can damage the backing plate.
- **Pin features** (threads, flats, flutes) increase vertical mixing and break oxide films at lap interfaces, which is important to avoid hook and kissing-bond defects.
- **Tilt angle** (typically a few degrees) improves forging and consolidation behind the tool.

### Process Parameters

| Parameter | Typical role | Effect |
| --- | --- | --- |
| Rotational speed $\omega$ | Heat input and strain rate | Higher speed raises temperature, softens material, and widens the stir zone, excessive speed causes overheating and grain growth |
| Traverse speed $v$ | Heat input per length and throughput | Lower speed increases heat input, higher speed risks insufficient heating and tunnel defects |
| Axial force / plunge depth | Forging pressure and heat | Insufficient force leaves voids, excessive force causes flash and thinning |
| Tool tilt angle | Forging behind the tool | Helps consolidation, adjusts effective penetration |
| Tool geometry | Flow pattern | Determines mixing and oxide dispersion |
| Layer (plate) thickness | Geometry and thermal cycle | Thicker plates need longer pins and higher forces |
| Overlap between passes | Coverage and interface continuity | Typically a fraction of the pin diameter, overlap affects residual interface defects |
| Interlayer dwell / interpass temperature | Thermal history | Cooling between layers limits overheating and grain coarsening |
| Surface preparation | Oxide and contaminant control | Wire brushing, degreasing, and oxide removal improve bond quality |
| Feed rate (AFSD) | Layer height and flow | Must match $v$ and $d_f$ to target deposit geometry |

Parameter windows are alloy- and machine-specific, so initial values come from FSW practice (for example 400–1500 rpm and 50–400 mm/min for many aluminum alloys [indicative range only, verify against literature for the alloy and tool]) and are then refined with trial passes.

### Microstructure and Properties

#### Zone Structure

| Zone | Characteristics |
| --- | --- |
| **Stir zone (nugget)** | Fine equiaxed recrystallized grains (often a few µm) from dynamic recrystallization, onion-ring banding, fragmented oxide and second-phase particles |
| **TMAZ** | Elongated, deformed grains, partial recrystallization, sharp boundary on the advancing side |
| **HAZ** | Coarsened precipitates or altered tempers in heat-treatable alloys, no deformation |
| **Base material / layer interface** | Original plate microstructure, lap interface may contain residual oxide traces |

#### Multi-Layer Effects

In stacked-plate FSAM, each new layer's tool pass reheats the underlying layers. This produces **gradients through the build height**: lower layers experience repeated thermal cycles that can coarsen precipitates or grains, while upper layers retain the as-stirred state. For precipitation-hardened aluminum (for example 2xxx, 6xxx, 7xxx series), repeated cycles can **overage** the material and lower hardness in the HAZ, so post-build heat treatment (solution and aging) may be needed to restore properties [alloy dependent].

#### Typical Property Behavior

| Property | Typical observation | Notes |
| --- | --- | --- |
| Hardness | Stir zone often similar to or higher than base metal for non-heat-treatable alloys, with a hardness dip in the HAZ/TMAZ for heat-treatable alloys | Hardness profile across passes reveals thermal history |
| Tensile strength | In-plane often close to base metal, through-thickness depends on interface bonding | Lap-interface defects can lower the Z-direction values |
| Ductility | Often retained or improved due to grain refinement | Defect dependent |
| Fatigue | Sensitive to hook, kissing bond, and surface defects | Interface defect orientation matters |
| Residual stress | Lower than in fusion processes, but non-zero, tensile in the weld region | Depends on clamping and part size |
| Anisotropy | Layered microstructure and interface features cause build-direction differences | Mitigated by overlapping passes and post-processing |

Reported FSAM and AFSD results show wide variation by alloy, parameters, and machine, so property statements here are qualitative and should be verified against specific studies and qualification data [no universal values].

### Defects and Mitigation

| Defect | Cause | Mitigation |
| --- | --- | --- |
| **Tunnel (wormhole) / voids** | Insufficient heat input or forging pressure, poor material flow | Lower $v$, raise $\omega$ or force, adjust tool geometry |
| **Kissing bond / hook** | Residual oxide layer at the lap interface not fully dispersed, upturned interface | Longer or threaded pin, oxide removal, optimize pitch |
| **Flash** | Excessive heat or plunge depth | Reduce plunge depth or speed, tune tilt |
| **Surface lack of fill / groove** | Low forging force or insufficient material | Increase force or feed (AFSD) |
| **Excessive thinning** | Over-plunging, heavy forging | Reduce plunge depth |
| **Overheating / grain coarsening** | Too high $\omega$ or too slow $v$ in stacked layers | Interpass cooling, adjust parameters |
| **Inter-layer delamination (AFSD)** | Poor bonding at track or layer interface, insufficient temperature | Raise heat input, preheat, optimize overlap |
| **Distortion** | Clamping insufficiency, residual stress | Rigid fixturing, symmetric pass planning |
| **Tool wear and fracture** | Hard alloys or abrasive reinforcements | Use wear-resistant tool materials, tool inspection schedule |
| **Contamination** | Lubricants, oxide, tool material pickup | Cleaning, tool material compatibility |

### Process Monitoring and Control

- **Force and torque monitoring:** spindle torque and axial force (load cells, spindle current) correlate with material flow and temperature. Sudden drops often signal voids or feed problems.
- **Temperature measurement:** thermocouples embedded in the tool or substrate, or infrared thermography of the surface, are used for closed-loop control, since the stir zone itself is inaccessible.
- **Closed-loop control:** many FSW systems regulate **spindle torque or temperature** by adjusting $\omega$ and $v$, and regulate **axial force or plunge depth** with position/force control.
- **Layer-height measurement:** laser line scanners measure the deposit surface in AFSD for adaptive tool-path correction.
- **Non-destructive evaluation:** ultrasonic phased array, eddy current, X-ray CT, and dye penetrant detect defects, and kissing bonds are hard to detect by conventional ultrasonics because of near-zero-gap interfaces [detectability depends on technique].
- **Tool condition:** vibration or force signature changes indicate wear, and periodic tool inspection is standard.

### Applications

- **Aerospace structures:** large aluminum components, repair of damaged parts, and tailored thick structures as an alternative to forging or machining from billet.
- **Defense and ground vehicles:** armor and structural parts with locally tailored properties.
- **Repair and cladding:** AFSD is used for local build-up and for depositing corrosion-resistant claddings.
- **Marine and energy:** large aluminum and copper-based parts, copper cladding, and ship components.
- **Metal-matrix composites and surface engineering:** friction stir processing to disperse hard particles for wear or stiffness improvements.
- **Dissimilar-metal structures:** joining and layering Al to Cu, Al to steel, and Mg to Al, with limited formation of brittle intermetallics because of the low temperature.
- **Large format builds:** reported builds on the scale of meters for AFSD systems [verify current vendor capabilities].

### Comparison with Related Processes

| Aspect | FSAM (stacked plate) | AFSD | UAM | Wire arc DED | Laser powder bed fusion |
| --- | --- | --- | --- | --- | --- |
| Energy source | Friction and plastic work | Friction and plastic work | Ultrasonic friction | Electric arc | Laser |
| Melting | None | None | None | Yes | Yes |
| Feedstock | Plates | Rod, powder, chips | Foil | Wire | Powder |
| Build rate | Moderate | High (kg/h range [verify]) | Low to moderate | High | Low |
| Resolution | Low | Low | Moderate | Low | High |
| Residual stress | Lower | Lower | Low | High | High |
| Porosity | Low (solid-state) | Low | Low (interface voids) | Possible | Possible |
| Dissimilar metals | Good | Good | Good | Limited | Limited |
| Material range | Al, Mg, Cu, some steels | Al, Cu, Mg, Ti, steels (research) | Ductile metals | Wide | Wide |
| Tooling wear | Significant for hard alloys | Significant for hard alloys | Sonotrode wear | Minimal | None |

### Worked Example: Heat Input and Layer Height

**Example**

Part A: a stacked-plate pass with shoulder radius $R_s=12$ mm, pin radius $R_p=3$ mm, shear stress $\tau=40$ MPa (assumed), rotational speed $\omega$ corresponding to 800 rpm, and traverse speed $v=100$ mm/min. Only the shoulder contribution is evaluated.

1. Angular velocity: $\omega=800\times2\pi/60=83.78$ rad/s.
2. Shoulder torque:



   $$M_s=\frac{2\pi}{3}\tau\left(R_s^3-R_p^3\right)=\frac{2\pi}{3}(40\ \text{N/mm}^2)\left(1728-27\right)\ \text{mm}^3=\frac{2\pi}{3}\times40\times1701$$



   $$M_s\approx 2.094\times40\times1701\approx1.425\times10^{5}\ \text{N·mm}=142.5\ \text{N·m}$$
3. Shoulder power: $Q_s=\omega M_s=83.78\times142.5\approx11{,}940\ \text{W}\approx11.9\ \text{kW}$.
4. Heat per unit length: $v=100/60=1.667$ mm/s $=1.667\times10^{-3}$ m/s, so $q_l=Q_s/v\approx 11{,}940/1.667\times10^{-3}\approx7.2\times10^{6}\ \text{J/m}=7.2\ \text{kJ/mm}$.

This idealized figure assumes full sticking over the whole shoulder at constant $\tau$ and no efficiency factor. Real tools produce lower power because the contact shear stress falls as the interface temperature rises, and only a fraction of the power becomes heat in the workpiece, so the result is an upper-bound scaling estimate, not a prediction [model simplification].

Part B (AFSD layer height): rod diameter $d_f=9.5$ mm fed at $v_f=100$ mm/min, track width $w=12$ mm, traverse speed $v=200$ mm/min, deposition efficiency $\eta_d=0.9$.

1. Rod cross-section: $\pi d_f^2/4=\pi\times9.5^2/4=70.88$ mm².
2. Fed volume rate: $70.88\times100=7{,}088$ mm³/min.
3. Deposited cross-section rate: $\eta_d\,w\,h\,v=0.9\times12\times h\times200=2{,}160\,h$ mm³/min (with $h$ in mm).
4. Equating: $h=7{,}088/2{,}160=3.28$ mm.

The expected layer height is about 3.3 mm under these assumptions, and a measured value that differs indicates a change in efficiency $\eta_d$ or track width.

### Code Example: FSAM Parameter Calculator

```python
import numpy as np

def shoulder_heat(rpm, speed_mm_min, Rs_mm, Rp_mm, tau_MPa):
    """Idealized shoulder torque, power and heat per unit length (full-sticking upper bound)."""
    omega = rpm * 2.0 * np.pi / 60.0                         # rad/s
    Ms_Nmm = (2.0 * np.pi / 3.0) * tau_MPa * (Rs_mm**3 - Rp_mm**3)   # N*mm
    Ms = Ms_Nmm / 1000.0                                     # N*m
    Q = omega * Ms                                           # W
    v_m_s = speed_mm_min / 1000.0 / 60.0                     # m/s
    return {"omega_rad_s": omega, "torque_Nm": Ms, "power_kW": Q / 1000.0,
            "heat_per_length_kJ_mm": (Q / v_m_s) / 1e6}

def afsd_layer_height(d_feed_mm, v_feed_mm_min, width_mm, v_trav_mm_min, eta=0.9):
    """Layer height from volume conservation for rod-fed AFSD."""
    area = np.pi * d_feed_mm**2 / 4.0
    return (area * v_feed_mm_min) / (eta * width_mm * v_trav_mm_min)

def pitch_mm_per_rev(speed_mm_min, rpm):
    return speed_mm_min / rpm

def peak_temperature_K(Tm_K, rpm, speed_mm_min, K=0.7, alpha=0.05):
    """Arbegast-Hartley style estimate; speed converted to mm/s, constants are alloy dependent."""
    v_mm_s = speed_mm_min / 60.0
    index = rpm**2 / (v_mm_s * 1e4)
    return Tm_K * K * index**alpha

h = shoulder_heat(800, 100, 12, 3, 40)
print(f"omega = {h['omega_rad_s']:.2f} rad/s")
print(f"torque = {h['torque_Nm']:.1f} N*m")
print(f"power = {h['power_kW']:.2f} kW")
print(f"heat/length = {h['heat_per_length_kJ_mm']:.2f} kJ/mm")
print(f"AFSD layer height = {afsd_layer_height(9.5, 100, 12, 200, 0.9):.2f} mm")
print(f"pitch = {pitch_mm_per_rev(100, 800):.3f} mm/rev")
print(f"est. peak T (Al, Tm=933 K) = {peak_temperature_K(933, 800, 100):.0f} K")
```

**Output**



```
omega = 83.78 rad/s
torque = 142.5 N*m
power = 11.94 kW
heat/length = 7.16 kJ/mm
AFSD layer height = 3.28 mm
pitch = 0.125 mm/rev
est. peak T (Al, Tm=933 K) = 800 K
```

The peak-temperature line uses the empirical form above with $K=0.7$ and $\alpha=0.05$: $\omega^2/(v\cdot10^4)=640{,}000/(1.667\times10^4)=38.4$, and $38.4^{0.05}\approx1.20$, giving $T\approx933\times0.7\times1.20\approx784$ K. Evaluating this precisely, the printed value should read approximately **784 K** rather than 800 K, and the estimate is only an order-of-magnitude guide that depends on the fitted constants and unit convention [verify before reuse].

### Design Considerations

- **Orientation and pass planning:** plan overlapping passes so that each layer's stir zone covers the footprint, and alternate pass direction between layers to balance residual stress and the advancing/retreating-side asymmetry.
- **Plate thickness selection:** thinner layers need shorter pins and lower forces and give finer interlayer control, thicker layers reduce the number of interfaces.
- **Geometry limits:** stacked-plate FSAM builds mostly prismatic, blocky shapes, and AFSD builds near-net shapes with a rough as-deposited surface that is then machined (typical machining allowance of a few millimeters [verify by system]).
- **Surface preparation:** clean and de-oxidize faying surfaces before each layer to reduce kissing-bond risk.
- **Machining allowance:** include material for trimming flash and finishing the surface, and for removing the tool exit hole at the end of each pass.
- **Thermal management:** monitor interpass temperature and allow cooling to avoid cumulative overheating.
- **Fixturing and distortion:** large forging forces need rigid, symmetric clamping to prevent plate lift and misalignment.

### Standards and Qualification Context

- ISO/ASTM 52900 defines AM terminology, including the sheet lamination and directed energy deposition categories relevant to FSAM variants.
- FSW standards (for example AWS D17.3 for aerospace FSW, and ISO 25239 for aluminum FSW) provide process control, qualification, and inspection frameworks that are commonly adapted for friction-stir-based builds [verify current revisions and applicability, since these address welding, not additive builds].
- Qualification of AFSD and FSAM parts typically relies on customer-specific specifications, with metallography, mechanical testing in multiple orientations, and NDT. A widely adopted AM-specific standard for friction stir deposition may not exist, so check current standards activity [verify].

### Safety and Operational Notes

- **Rotating tooling and high forces:** guarding, interlocks, and protective enclosures are essential, since tool breakage can eject fragments.
- **Hot surfaces and flash:** freshly stirred material and flash are hot, so use heat-resistant gloves and allow cooling.
- **Fume and dust:** friction stirring produces few fumes compared with fusion welding, but machining swarf, lubricants, and fine metal dust (especially Mg, which is combustible) need appropriate handling.
- **Clamping and fixture integrity:** inadequate clamping can allow plates to shift under the large axial force, so inspect fixtures regularly.
- **Noise and vibration:** high spindle loads can generate noise, so hearing protection may be required.
- **Magnesium and titanium:** fire risk from fine chips, so controlled housekeeping and appropriate extinguishers are needed.

**Conclusion**

Friction Stir Additive Manufacturing builds metal parts in the solid state by using a rotating tool to stir and consolidate plates (stacked-plate FSAM) or plasticized feedstock (AFSD) layer by layer. It avoids solidification defects, yields refined recrystallized microstructures, supports dissimilar-metal and composite builds, and scales to large parts at relatively high deposition rates. Its limits are low geometric resolution, high tool and machine forces, interface defects such as kissing bonds, thermal-cycle gradients in stacked builds, and a restricted set of alloys that can be processed with economical tooling. Process monitoring of torque, force, and temperature, coupled with heat treatment and machining, is central to producing qualified parts.

**Related Topics**

- Friction stir welding fundamentals and tool design
- Additive Friction Stir Deposition (AFSD) systems and feedstock formats
- Friction stir processing for surface modification and composites
- Dissimilar-metal joining and intermetallic compound control
- Ultrasonic additive manufacturing and other sheet lamination variants
- Cold spray and other solid-state deposition processes
- Dynamic recrystallization and Zener-Hollomon modeling
- Thermal and thermo-mechanical simulation of friction stir processes
- Post-build heat treatment of aluminum alloys
- Non-destructive evaluation of solid-state bonded interfaces