## Ultrasonic Additive Manufacturing


### Scope and Definitions

**Ultrasonic Additive Manufacturing (UAM)**, also called **Ultrasonic Consolidation (UC)**, is a solid-state sheet lamination process in which thin metal foils are bonded layer by layer using high-frequency ultrasonic vibration under normal pressure, with no bulk melting of the foil. A rotating **sonotrode** (ultrasonic horn) presses a foil against the previous layer and oscillates it laterally at about 20 kHz, and the resulting interfacial friction and plastic deformation produce a metallurgical bond. Periodic CNC milling trims the contour of the bonded stack, so UAM is an inherently **hybrid additive-subtractive** process. The process was invented by Dawn White (White Engineering Inc., later Solidica) in the late 1990s and commercialized as the **Fabrisonic** SonicLayer systems. It falls under the ISO/ASTM 52900 category **sheet lamination**.

| Term | Meaning |
| --- | --- |
| **Sonotrode (horn)** | Ultrasonically excited tool, usually a rotating cylindrical wheel, that presses and vibrates the foil |
| **Transducer** | Piezoelectric stack converting electrical power to mechanical vibration (typically ~20 kHz) |
| **Booster** | Acoustic element that adjusts vibration amplitude between transducer and sonotrode |
| **Foil / tape** | Thin metal strip, commonly 100–150 µm thick and 25–50 mm wide (varies by machine) |
| **Weld amplitude** | Peak-to-peak (or peak) vibration amplitude of the sonotrode face, typically a few to tens of µm |
| **Normal force** | Downward force of the sonotrode on the foil stack |
| **Weld speed** | Travel speed of the sonotrode along the foil |
| **Linear weld density (LWD)** | Fraction of the foil-substrate interface that is bonded, a key quality metric |
| **Solid-state bonding** | Joining below the melting temperature, with no liquid phase |
| **Hybrid process** | Combined additive stacking and subtractive CNC machining in one machine |

**Key Points**

- UAM bonds metals below their melting points, so it avoids solidification defects (porosity, hot cracking, large heat-affected zones) typical of fusion-based metal AM.
- It can join **dissimilar metals** (for example Al to Cu, Al to Ti, Al to stainless steel, Al to Ni-Ti) that are difficult or impossible to weld by fusion because of brittle intermetallics.
- The low process temperature (commonly reported well below the melting point of the foil, often under about half the absolute melting temperature [verify by alloy and parameters]) permits **embedding** of temperature-sensitive components such as fiber optics, sensors, electronics, and shape memory alloy wires.
- Material choice is dominated by ductile, relatively soft metals (aluminum alloys, copper, some stainless steels, titanium, nickel alloys). High-strength or low-ductility alloys are harder to bond.
- UAM is well suited to **heat exchangers with internal channels**, metal matrix composites with embedded fibers, and functionally graded or multi-material structures.

### Process Principle

#### Bonding Cycle

1. A foil is fed under the sonotrode over the build substrate (or previous layer).
2. The sonotrode applies a normal force $F_N$ and vibrates transversely to the travel direction at frequency $f \approx 20$ kHz.
3. Vibration breaks and displaces surface oxide films and asperities, bringing clean metal surfaces into intimate contact.
4. Localized plastic deformation and interfacial friction heat the contact zone, and atomic bonding forms (adhesion, diffusion-assisted bonding).
5. The sonotrode rolls along the foil, bonding a strip. Adjacent strips are laid side by side to cover the layer.
6. After one or several layers, a CNC mill trims the outline and cuts internal features.
7. The platform or machine head indexes, and the cycle repeats.

```mermaid
flowchart TD
    A["Prepare substrate: clean, flat, fixture to build plate"] --> B["Feed foil strip under sonotrode"]
    B --> C["Apply normal force and 20 kHz transverse vibration"]
    C --> D["Oxide disruption, plastic deformation, solid-state bond"]
    D --> E{"Layer fully covered?"}
    E -- "No" --> F["Offset and lay adjacent foil strip"]
    F --> B
    E -- "Yes" --> G["CNC mill contour and internal features"]
    G --> H{"Embed component or channel cover?"}
    H -- "Yes" --> I["Place sensor, fiber, or cover foil, continue bonding"]
    H -- "No" --> J{"Last layer?"}
    I --> J
    J -- "No" --> B
    J -- "Yes" --> K["Final machining and part removal"]
    K --> L["Post-process: heat treat, HIP, finish"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="820" height="420" font-family="sans-serif" font-size="13">
<rect width="820" height="420" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">UAM Bonding Schematic (svg_diagram)</text>
<rect x="60" y="50" width="90" height="40" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="105" y="75" text-anchor="middle" fill="#111">Transducer</text>
<rect x="160" y="50" width="70" height="40" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="195" y="75" text-anchor="middle" fill="#111">Booster</text>
<line x1="150" y1="70" x2="160" y2="70" stroke="#333" stroke-width="2" />
<line x1="230" y1="70" x2="270" y2="70" stroke="#333" stroke-width="2" />
<circle cx="340" cy="110" r="60" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="340" y="106" text-anchor="middle" fill="#111" font-weight="bold">Sonotrode</text>
<text x="340" y="124" text-anchor="middle" fill="#111">(rotating wheel)</text>
<line x1="340" y1="20" x2="340" y2="48" stroke="#c00" stroke-width="3" marker-end="url(#ua)" />
<text x="355" y="36" fill="#c00">Normal force F_N</text>
<line x1="400" y1="128" x2="470" y2="128" stroke="#080" stroke-width="3" marker-end="url(#ua)" />
<line x1="470" y1="128" x2="400" y2="128" stroke="#080" stroke-width="3" marker-end="url(#ua)" />
<text x="480" y="132" fill="#080">Vibration ~20 kHz (transverse)</text>
<rect x="150" y="170" width="440" height="14" fill="#b8c4d6" stroke="#333" stroke-width="2" />
<text x="600" y="182" fill="#111">New foil (~100-150 µm)</text>
<rect x="100" y="184" width="540" height="40" fill="#d6dde8" stroke="#333" stroke-width="2" />
<text x="370" y="209" text-anchor="middle" fill="#111">Previously bonded layers</text>
<rect x="60" y="224" width="620" height="30" fill="#ccc" stroke="#333" stroke-width="2" />
<text x="370" y="244" text-anchor="middle" fill="#111">Heated build plate / substrate</text>
<line x1="150" y1="170" x2="40" y2="170" stroke="#333" stroke-width="2" marker-end="url(#ua)" />
<text x="20" y="162" fill="#222">Foil feed</text>
<rect x="520" y="290" width="150" height="40" rx="6" fill="#fde8e8" stroke="#333" stroke-width="2" />
<text x="595" y="315" text-anchor="middle" fill="#111">CNC mill head</text>
<text x="410" y="380" text-anchor="middle" fill="#222">Bond forms at the foil/substrate interface: oxide disruption + plastic deformation</text>
</svg>

### Bonding Mechanism

UAM bonding is a combination of mechanisms whose relative contributions are still debated in the literature [Inference on dominance, which varies by material pair and parameters].

1. **Oxide disruption:** vibration shears and fragments native oxide films, exposing nascent metal surface.
2. **Asperity deformation:** surface roughness peaks of the foil and the substrate are plastically deformed against each other, increasing real contact area.
3. **Interfacial friction and heating:** frictional work raises the local interface temperature. Bulk heating is much lower than in fusion processes.
4. **Acoustic softening (ultrasonic softening):** ultrasonic energy reduces the apparent flow stress of metals during vibration. The mechanism (dislocation interaction versus heating) is not fully settled.
5. **Atomic interdiffusion and dynamic recrystallization:** in the interfacial region, grain refinement and limited diffusion contribute to bond strength. Interfacial grain structures have been observed in aluminum UAM bonds.

#### Energy and Power

The ultrasonic power delivered to the interface depends on the force, amplitude, and frequency. A common simplified description of the frictional power dissipated per unit contact area is:

$$q'' \approx \mu\,\sigma_N\,\bar{v}_s, \qquad \bar{v}_s = 4 f a$$

where $\mu$ is the interfacial friction coefficient, $\sigma_N = F_N/A_c$ is the normal contact stress, $f$ is the vibration frequency, $a$ is the vibration amplitude (zero-to-peak), and $\bar v_s$ is the mean sliding speed over a cycle for sinusoidal motion. Real interfaces transition from sliding to sticking friction as bonding proceeds, so this expression overestimates dissipation once the surfaces adhere. It is useful for scaling (heat input grows with force, amplitude, and frequency), not for quantitative prediction.

The specific energy delivered per unit bond length scales as:

$$E_l \propto \frac{P_{us}}{v_w}$$

where $P_{us}$ is the ultrasonic power drawn by the transducer and $v_w$ is the weld speed. Increasing weld speed lowers energy per unit length, which tends to reduce bonding unless amplitude or force is raised.

### Equipment and Subsystems

| Subsystem | Function | Notes |
| --- | --- | --- |
| Ultrasonic stack | Transducer, booster, sonotrode that generate and transmit vibration | Tuned to a resonant frequency near 20 kHz, a power supply tracks resonance |
| Foil feeding | Drives, tensions, and positions the foil | Alignment affects gaps between adjacent strips |
| Motion system (CNC) | Moves the sonotrode and mill in X, Y, Z | Typically a milling-center architecture |
| Milling spindle | Trims contours, machines channels, flattens layers | Provides geometric accuracy and surface finish |
| Heated build plate | Preheats the substrate (often ~100–200 °C, material dependent [verify by system]) | Softens material, improves bonding and reduces required power |
| Force control | Applies and regulates normal force | Pneumatic or servo, critical for repeatability |
| Foil and debris handling | Vacuum or air to remove milled chips | Chips left between layers impair bonding |

Machine scale ranges from desktop-sized research units to large-format systems with build volumes on the order of meters (for example, Fabrisonic large-format systems with multi-meter build envelopes [verify current specifications]).

### Process Parameters

| Parameter | Typical range or role | Effect |
| --- | --- | --- |
| Frequency | ~20 kHz | Set by the transducer design |
| Vibration amplitude | Roughly 5–50 µm [varies by machine and material] | Higher amplitude increases frictional heating and oxide breakup, excessive amplitude can damage foil or cause tool wear |
| Normal force | Hundreds to a few thousand N | Higher force increases contact area and bonding up to a limit, excessive force can cause foil tearing or reduce relative sliding |
| Weld speed | A few to tens of mm/s | Lower speed increases energy input, raising bond quality but reducing productivity |
| Substrate temperature | Ambient to a few hundred °C | Higher temperature lowers flow stress and improves bonding |
| Foil thickness | ~100–150 µm | Thicker foil is harder to deform, limits bonding per pass |
| Surface roughness | Foil and sonotrode texture | Sonotrode texture grips the foil, foil roughness affects asperity contact |
| Foil cleanliness | Degreased, low oxide | Contaminants reduce bond formation |

#### Parameter Window

Bond quality is typically mapped as a processing window in amplitude-force-speed space:

- **Too little energy:** incomplete bonding, unbonded regions (voids at the interface), low peel strength.
- **Optimal window:** continuous bonding with high linear weld density.
- **Too much energy:** foil damage, excessive deformation, tool wear, and thermal softening that reduces transmitted vibration.

#### Linear Weld Density

$$\text{LWD} = \frac{L_{bonded}}{L_{total}} \times 100\%$$

LWD is measured on polished cross-sections as the fraction of the interface length that is metallurgically bonded. Typical optimized aluminum builds report LWD values above ~90–95 % [verify per study], but unbonded voids at foil edges and between adjacent strips remain a characteristic defect.

### Materials

| Material class | Examples | UAM behavior |
| --- | --- | --- |
| Aluminum alloys | 1100, 3003, 6061 | Most widely used, easy to bond, popular for heat exchangers |
| Copper and copper alloys | Pure Cu | Good bonding, high thermal and electrical conductivity |
| Stainless steels | 304, 316 | Bondable with higher energy and preheat, harder on the sonotrode |
| Titanium and alloys | CP Ti, Ti-6Al-4V (foil) | Bondable with optimized parameters, higher demand on tooling |
| Nickel alloys | Inconel-type, Ni foil | Bondable, used for hot or corrosion-resistant applications |
| Dissimilar combinations | Al–Cu, Al–steel, Al–Ti, Cu–Ni | Enabled by the solid-state nature, limited intermetallic formation |
| Smart / functional materials | Ni-Ti shape memory wire, fibers, electronics | Embedded between layers |

Hard, high-strength, or low-ductility alloys (for example, hardened tool steels) are difficult to bond directly with standard UAM because they resist plastic deformation [Inference, based on the bonding mechanism].

### Embedding and Multi-Material Capability

The low process temperature and mechanical (rather than thermal) bonding enable embedding of components within a solid metal matrix.

1. Pause foil deposition at a defined layer.
2. Mill a pocket or channel in the existing stack.
3. Place the component (fiber optic, sensor, thermocouple, electronics, shape memory wire, or reinforcing fibers).
4. Cover with foil, and the ultrasonic bonding encapsulates the component with plastic flow of the matrix around it.

Reported embedded items include optical fibers (fiber Bragg grating sensors), strain gauges, thermocouples, RFID, silicon carbide fibers for metal matrix composites, and Ni-Ti actuators [verify per application]. Care is required because the vibration and pressure can damage fragile components, so protective coatings, grooves matched to component size, and reduced force over the component are used.

#### Metal Matrix Composites

Fibers are laid on a foil, and the next foil is bonded over them. The matrix plastically flows around the fibers, and volume fraction is set by fiber spacing and foil thickness. Strength can increase with fiber content, but bonding must remain continuous between fibers.

### Internal Channels and Heat Exchangers

UAM allows channels with **closed internal geometry** that powder-based processes struggle to clear:

1. Mill an open groove into the top of the current stack.
2. Optionally fill with a sacrificial material or simply bridge it.
3. Cover with a foil that bonds on both sides of the groove, sealing a closed channel.
4. Repeat for multi-level conformal cooling or heat exchanger networks.

Constraint: the bridging foil must survive the sonotrode force over the unsupported span. The achievable unsupported width therefore depends on foil thickness, material, and force. Wide channels often use a support insert or a filler removed later [specifics vary by process setup].

### Hybrid Manufacturing and Geometry

- **Additive stacking** builds the height. **Subtractive milling** defines each contour, with the effect that accuracy and finish are governed largely by CNC machining rather than layer thickness.
- **Layer thickness** (~100–150 µm) results in a stair-step on sloped surfaces unless final machining removes it, which is typical.
- **Overhangs** are limited by the need for support from underlying material. Bridges are formed by bonding across milled voids.
- **Foil width** (e.g., 25 mm) means a layer is composed of adjacent strips, which leave seams where gaps or partial overlaps occur.
- **Net-shape cladding:** UAM can also add material to existing parts (building up features on a pre-machined substrate), including dissimilar-metal cladding.

#### Build Time Estimate

For a layer of area $A_L$, foil width $w_f$, weld speed $v_w$, and number of strips $n_s=\lceil A_L/(w_f\,\ell)\rceil$, where $\ell$ is strip length, the bonding time per layer is approximately:

$$t_{bond}\approx n_s\frac{\ell}{v_w}+n_s\,t_{rep}$$

with $t_{rep}$ the repositioning time per strip. Add milling time per layer or per group of layers. Because only a thin foil is bonded per pass, UAM build rates are modest compared with arc-based processes, and the maximum deposition rate scales with $w_f\,t_f\,v_w$, where $t_f$ is foil thickness.

### Worked Example: Deposition Rate and Layer Count

**Example**

Given: foil width $w_f=25$ mm, foil thickness $t_f=0.15$ mm, weld speed $v_w=30$ mm/s, aluminum density $\rho=2.70\times10^{-3}$ g/mm³, a part height of 30 mm.

1. Volumetric deposition rate (ignoring repositioning and milling):

   $\dot V = w_f\,t_f\,v_w = 25\times0.15\times30 = 112.5$ mm³/s.
2. Mass rate: $\dot m=\rho\dot V = 2.70\times10^{-3}\times112.5 = 0.304$ g/s ≈ 1.09 kg/h.
3. Number of layers: $n = 30/0.15 = 200$.
4. If each layer covers 100 mm × 100 mm with 4 strips of 25 mm width and 100 mm length, bonding time per layer $\approx 4\times(100/30)=13.3$ s. Adding about 3 s repositioning per strip gives $13.3+12=25.3$ s per layer, so bonding for 200 layers $\approx 5{,}060$ s ≈ 1.4 h before milling time.

This is an idealized upper bound. Real systems spend a large fraction of time on milling, foil handling, and idle motion, so effective deposition rates are lower. Reported UAM build rates are typically in the range of hundreds of cubic centimeters per hour for large systems [verify by machine].

### Mechanical Properties and Microstructure

| Aspect | Typical observation | Notes |
| --- | --- | --- |
| Bond strength | Peel and shear strength increase with LWD | Tests include peel, lap shear, push-pin, and transverse tensile |
| Anisotropy | Properties in the Z (build) direction are typically lower than in-plane | Interlayer interface is the weak link, since foil rolling texture sets the in-plane properties |
| Microstructure | Aluminum shows grain refinement near the interface, elongated grains from the rolled foil elsewhere | Dynamic recrystallization is localized |
| Hardness | Work hardening near the interface, can vary through the build | Heat treatment may anneal the effect |
| Defects | Interlayer voids, foil-edge gaps, unbonded areas | Typically at strip boundaries and at the foil edges |
| Residual stress | Generally low compared with fusion processes | Substrate preheat and constraint influence it |

Transverse (through-thickness) tensile strength of optimized UAM aluminum approaches, but is often lower than, the wrought foil strength because of interface defects [qualitative, varies significantly by alloy and parameters]. Post-process **hot isostatic pressing (HIP)** or heat treatment is used in some cases to close residual voids and promote diffusion across the bond line (effectiveness is alloy dependent).

### Quality Control and Process Monitoring

- **Power and amplitude monitoring:** the ultrasonic power supply output and resonance frequency drift signal tool wear or changes in contact condition.
- **Force monitoring:** deviations indicate foil misalignment or thickness variation.
- **Acoustic signature:** the transducer's electrical impedance and power profile correlate with the bonding state [Inference, research-level].
- **Post-process inspection:** metallographic cross-sections for LWD, ultrasonic C-scan, X-ray CT for channel integrity, and peel or shear tests.
- **Sonotrode condition:** surface texture wears, reducing grip on the foil and lowering energy transfer, so replacement or re-texturing is scheduled.
- **Foil quality:** consistent thickness, surface cleanliness, and mechanical properties matter, since lot-to-lot variation shifts the parameter window.

### Common Defects and Mitigations

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Unbonded regions (low LWD) | Insufficient amplitude, force, or substrate temperature, contaminated foil | Raise energy input, preheat, clean foil, adjust speed |
| Edge voids and seam gaps | Gaps between adjacent foil strips, edge effects | Strip overlap or offset patterns, final milling, HIP |
| Foil tearing or wrinkling | Excessive force or poor tension | Adjust force and feed tension |
| Sonotrode wear and marking | Hard foil, high amplitude | Tool texture maintenance, parameter reduction |
| Component damage during embedding | Excess force or vibration over fragile items | Pocket matching, buffering layers, reduced parameters |
| Delamination between layers | Contaminated or oxidized surface, chip debris | Cleaning, chip evacuation, fresh surface prior to bonding |
| Channel collapse or sag | Unsupported span too wide | Narrower channels, fillers, support inserts |
| Thermal damage to embedded electronics | Local heating | Lower preheat, shorter dwell, protective layers |

### Applications

- **Heat exchangers and cold plates:** internal channels in aluminum or copper with dissimilar-metal layering, relevant to electronics cooling and aerospace thermal management.
- **Embedded sensing:** structural health monitoring components with fiber optic or electronic sensors encapsulated in solid metal.
- **Multi-material structures:** thermal management layers (Cu in Al), corrosion or wear resistant claddings, and radiation shielding with tantalum or tungsten foils [verify per application].
- **Metal matrix composites:** fiber-reinforced aluminum for stiffness and low thermal expansion.
- **Large-format tooling and cladding:** bonding foils onto existing components or building large near-net shapes.
- **Smart structures:** shape memory alloy actuators embedded in metal matrices.

### Comparison with Related Processes

| Aspect | UAM | LOM (paper/polymer) | Powder bed fusion (metal) | Wire arc DED |
| --- | --- | --- | --- | --- |
| Bonding | Solid-state ultrasonic | Adhesive | Melting | Melting |
| Temperature | Low (well below melting) | Low | Above melting | Above melting |
| Dissimilar metals | Strong capability | Not applicable | Difficult | Limited |
| Embedding | Yes | Limited | Very limited | No |
| Residual stress | Low | Low | High | High |
| Resolution | Limited by foil width and milling | Sheet thickness | Fine | Coarse |
| Material range | Ductile metals mainly | Paper, plastics | Wide | Wide |
| Build rate | Moderate | Moderate | Slow to moderate | High |

### Code Example: UAM Parameter Screening and Build Estimate

```python
import numpy as np

def uam_build_estimate(height_mm, foil_t_mm, foil_w_mm, strip_len_mm, layer_w_mm,
                       weld_speed_mm_s, reposition_s, mill_s_per_layer, rho_g_mm3=2.70e-3):
    """Estimate layer count, build time and mean mass rate for a rectangular UAM build."""
    n_layers = int(np.ceil(height_mm / foil_t_mm))
    n_strips = int(np.ceil(layer_w_mm / foil_w_mm))
    t_bond = n_strips * (strip_len_mm / weld_speed_mm_s + reposition_s)
    t_layer = t_bond + mill_s_per_layer
    t_total = n_layers * t_layer
    volume = layer_w_mm * strip_len_mm * height_mm
    mass_g = volume * rho_g_mm3
    return {
        "layers": n_layers,
        "strips_per_layer": n_strips,
        "t_layer_s": t_layer,
        "t_total_h": t_total / 3600.0,
        "mass_g": mass_g,
        "mean_mass_rate_kg_h": mass_g / 1000.0 / (t_total / 3600.0),
    }

def linear_weld_density(bonded_lengths_mm, total_length_mm):
    """LWD from measured bonded segment lengths on a cross-section."""
    return 100.0 * sum(bonded_lengths_mm) / total_length_mm

res = uam_build_estimate(height_mm=30, foil_t_mm=0.15, foil_w_mm=25, strip_len_mm=100,
                         layer_w_mm=100, weld_speed_mm_s=30, reposition_s=3,
                         mill_s_per_layer=0)
for k, v in res.items():
    print(f"{k}: {v:.3f}" if isinstance(v, float) else f"{k}: {v}")

print(f"LWD = {linear_weld_density([9.6, 9.1, 9.8, 9.4], 40.0):.1f} %")
```

**Output**



```
layers: 200
strips_per_layer: 4
t_layer_s: 25.333
t_total_h: 1.407
mass_g: 810.000
mean_mass_rate_kg_h: 0.576
LWD = 94.8 %
```

The mean mass rate (0.576 kg/h) is lower than the 1.09 kg/h peak bonding rate because repositioning time is included. Adding milling time per layer reduces it further.

### Safety and Operational Notes

- **Noise and vibration:** ultrasonic stacks and milling produce high-frequency noise, so hearing protection and enclosures are used.
- **Machining hazards:** chips, coolant or air blast, and spindle safety follow standard CNC practice. Reactive metal chips (titanium, magnesium) require dust and fire controls.
- **Thermal hazards:** preheated plates and freshly bonded stacks can be hot.
- **Foil handling:** thin metal foil edges can cut skin, so gloves are advised.
- **Electrical:** high-power ultrasonic generators require proper grounding and interlocks.

### Standards and Qualification Context

- ISO/ASTM 52900 defines sheet lamination terminology.
- ISO/ASTM 52900-series and ASTM F42 committee documents provide general AM terminology and qualification frameworks. There is no widely adopted UAM-specific material specification, so qualification typically follows customer-defined requirements, bond-line testing (peel, shear, tensile), and metallographic LWD acceptance criteria [verify the current standards landscape].

**Conclusion**

Ultrasonic Additive Manufacturing bonds metal foils in the solid state using high-frequency vibration and pressure, then trims each stack with CNC milling, giving a hybrid process capable of dissimilar-metal joining, embedded components, and closed internal channels without melting. Its limits are modest build rates, a restricted set of ductile metals, interlayer voids at strip boundaries, and anisotropic strength, which are managed through parameter optimization, preheat, process monitoring, and post-process heat treatment or HIP.

**Related Topics**

- Laminated Object Manufacturing and other sheet lamination variants
- Solid-state joining: friction stir welding and friction stir additive manufacturing
- Cold spray additive manufacturing
- Acoustic softening and ultrasonic metal forming
- Embedded sensors and smart structures in metal AM
- Metal matrix composites by foil and fiber lamination
- Conformal cooling channels and additive heat exchanger design
- Hybrid additive-subtractive manufacturing systems
- Hot isostatic pressing of additively manufactured parts
- Dissimilar metal joining and intermetallic compound control