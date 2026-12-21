## Binder Jetting Overview


### Definition and Classification

**Binder jetting (BJT)** is an additive manufacturing process in which a liquid bonding agent is selectively deposited onto a powder bed to join powder particles layer by layer (terminology per ISO/ASTM 52900). It is one of the seven standardized AM process categories: binder jetting, directed energy deposition, material extrusion, material jetting, powder bed fusion, sheet lamination, and vat photopolymerization.

Binder jetting differs from neighboring categories in these ways:

- **Versus material jetting:** Material jetting deposits the build material itself (e.g., photopolymer or wax droplets). Binder jetting deposits only a *glue* into a bed of separate build-material powder.
- **Versus powder bed fusion:** Powder bed fusion melts or sinters powder in situ with a laser or electron beam. Binder jetting bonds powder at room temperature, so no thermal energy is delivered during printing.
- **Historical origin:** The technology derives from the "Three-Dimensional Printing" (3DP) process developed at MIT in the early 1990s. It was later commercialized for sand molds, full-color gypsum models, and metal parts. The vendor landscape has shifted considerably in recent years, so current suppliers should be verified independently.

**Key Points**

- The printed part ("green part") is held together only by cured binder, so it is fragile.
- The surrounding unbound powder supports the part, so dedicated support structures are usually unnecessary.
- For metals and ceramics, part density and strength come from a **secondary thermal step (debinding and sintering)**, not from printing itself.

### Process Principle

Each layer follows a repeating cycle:

1. **Powder spreading:** A recoater (counter-rotating roller, blade, or hopper-doctor system) deposits and levels a thin powder layer.
2. **Binder deposition:** An inkjet print head passes over the bed and jets binder droplets only where the current cross-section is solid.
3. **Layer drying/curing:** A heater or lamp partially evaporates solvent and stabilizes the layer, limiting binder migration.
4. **Platform lowering:** The build platform indexes down by one layer thickness.
5. **Repeat** until the final layer.

After printing, the entire build box is typically cured, and the green parts are excavated from loose powder (**depowdering**).

(svg_diagram) Schematic of the binder jetting machine, side view:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="Arial, sans-serif" font-size="12">
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Binder Jetting Machine Schematic (svg_diagram)</text>

<rect x="50" y="160" width="130" height="150" fill="#e8d9b5" stroke="#333333" stroke-width="2" />
<rect x="50" y="295" width="130" height="14" fill="#777777" stroke="#333333" />
<text x="115" y="335" text-anchor="middle" fill="#111111">Powder feed piston</text>
<path d="M115 290 L115 250" stroke="#333333" stroke-width="2" fill="none" />
<polygon points="115,244 109,256 121,256" fill="#333333" />

<rect x="250" y="160" width="210" height="150" fill="#e8d9b5" stroke="#333333" stroke-width="2" />
<rect x="250" y="295" width="210" height="14" fill="#777777" stroke="#333333" />
<text x="355" y="335" text-anchor="middle" fill="#111111">Build platform (indexes down)</text>
<path d="M355 250 L355 285" stroke="#333333" stroke-width="2" fill="none" />
<polygon points="355,291 349,279 361,279" fill="#333333" />

<rect x="300" y="200" width="110" height="70" fill="#8fa3b8" stroke="#2b3a4a" stroke-width="2" />
<text x="355" y="240" text-anchor="middle" fill="#111111">Green part</text>

<rect x="520" y="160" width="80" height="150" fill="#f3ecd9" stroke="#333333" stroke-width="2" stroke-dasharray="5,3" />
<text x="560" y="335" text-anchor="middle" fill="#111111">Overflow</text>

<circle cx="215" cy="148" r="12" fill="#c9c9c9" stroke="#333333" stroke-width="2" />
<path d="M232 140 L265 140" stroke="#333333" stroke-width="2" fill="none" />
<polygon points="271,140 259,134 259,146" fill="#333333" />
<text x="215" y="120" text-anchor="middle" fill="#111111">Recoater roller</text>

<rect x="290" y="70" width="80" height="26" fill="#4a90d9" stroke="#1f4e79" stroke-width="2" />
<text x="330" y="88" text-anchor="middle" fill="#ffffff">Print head</text>
<line x1="305" y1="96" x2="305" y2="150" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="3,4" />
<line x1="330" y1="96" x2="330" y2="150" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="3,4" />
<line x1="355" y1="96" x2="355" y2="150" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="3,4" />
<text x="440" y="120" fill="#111111">Binder droplets</text>
<line x1="435" y1="116" x2="360" y2="120" stroke="#1f4e79" stroke-width="1" />

<rect x="400" y="70" width="60" height="18" fill="#f0a030" stroke="#8a5a10" stroke-width="2" />
<text x="430" y="62" text-anchor="middle" fill="#111111">Heater / dryer</text>

<path d="M290 50 L470 50" stroke="#555555" stroke-width="1.5" fill="none" />
<polygon points="476,50 464,44 464,56" fill="#555555" />
<text x="380" y="44" text-anchor="middle" fill="#555555" font-size="11">Carriage travel</text>
</svg>

```mermaid
flowchart TD
    A["CAD model"] --> B["Orient, nest, apply scaling"]
    B --> C["Slice into layers"]
    C --> D["Spread powder layer"]
    D --> E["Jet binder per cross-section"]
    E --> F["Dry / heat layer"]
    F --> G["Lower platform"]
    G --> H{"Last layer?"}
    H -- "No" --> D
    H -- "Yes" --> I["Cure build box"]
    I --> J["Depower to release green parts"]
    J --> K{"Material family"}
    K -- "Metal / ceramic" --> L["Debind and sinter"]
    K -- "Sand mold / core" --> M["Assemble, coat, cast"]
    K -- "Gypsum full-color" --> N["Infiltrate and finish"]
    L --> O["Optional HIP, infiltration, machining"]
    O --> P["Inspection"]
    M --> P
    N --> P
```

### Core Machine Subsystems

| Subsystem | Function | Notes |
| --- | --- | --- |
| Powder feed and recoater | Delivers and levels powder | Counter-rotating rollers compact fine powders; blades and hoppers are common for coarse sand |
| Print head array | Jets binder droplets | Piezoelectric or thermal drop-on-demand heads; droplet volumes are typically in the picoliter range |
| Binder delivery | Supplies and conditions fluid | Filtration, degassing, recirculation, and temperature control support jetting reliability |
| Layer heater | Removes solvent, stabilizes layer | Radiant lamps or heated beds; intensity affects bleeding and layer adhesion |
| Build box and platform | Contains powder, indexes in Z | Box may be removable so it can be moved to a curing oven |
| Depowdering station | Removes loose powder | Vacuum, brushes, compressed air; may include powder recovery and sieving |
| Curing oven | Fully sets the binder | Cure conditions depend on binder chemistry |
| Sintering furnace | Densifies metal or ceramic parts | Controlled atmosphere (vacuum, hydrogen, inert) |

**Single-pass vs. multi-pass printing:** Some production systems print a layer in a single carriage pass across a full-width head array, prioritizing throughput. Other systems use multiple passes or scanning heads for flexibility. [Inference] Single-pass architectures generally trade some layer-level tunability for build rate.

### Materials

#### Powders

- **Metals:** 316L and 17-4PH stainless steels are the most widely reported. Others include low-alloy steels, tool steels, nickel superalloys (e.g., Inconel 625/718), copper, and tungsten carbide-cobalt. Reactive metals such as titanium are more difficult because of oxygen and carbon pickup during debinding and sintering.
- **Ceramics:** Alumina, zirconia, silicon carbide, and silica-based materials.
- **Foundry sands:** Silica, chromite, zircon, and ceramic sands.
- **Gypsum-based composites:** Calcium sulfate powders used for full-color models.
- **Polymers:** Selected polymer powders, such as PMMA for investment-casting patterns.

#### Binders

- **Water- or solvent-based polymeric binders:** Common for metal and ceramic green parts. They burn out during debinding.
- **Furan and phenolic resin systems:** Used for foundry sand, often with a catalyst or activator delivered via the sand or binder.
- **Inorganic (e.g., silicate) binders:** Used to reduce emissions and residues in casting.
- **Colored binders:** CMYK-pigmented water-based fluids for full-color gypsum models.

#### Powder Characteristics That Matter

- **Particle size distribution:** Metal binder jetting powders are commonly in the range of roughly 5–30 µm (median), similar to metal injection molding (MIM) powders. Sand is much coarser, roughly 100–300 µm.
- **Shape:** Spherical, gas-atomized powders spread and pack well. Irregular water-atomized powders can be used in some systems but pack differently.
- **Flowability and packing:** Fine powders tend to be cohesive. Roller-based recoating and layer compaction help. Powder-bed packing density typically falls in the range of about 50–60% of theoretical density (varies with powder and spreading).
- **Standards:** ISO/ASTM 52907 (metal powder feedstock specifications) and ASTM F3049 (powder characterization guide) are commonly referenced for powder qualification.

### Governing Physics and Relationships

#### Binder Saturation

**Binder saturation** $S$ is the fraction of the powder bed's void volume filled by binder:

$$S = \frac{V_{binder}}{V_{bed}(1-\phi)}$$

where $\phi$ is the powder-bed packing fraction (solid fraction), and $V_{bed}$ is the bed volume being printed. Too little binder yields weak green parts. Too much causes bleeding, loss of feature resolution, and dimensional growth. Optimal values are material- and system-specific.

#### Droplet Jettability

Fluid jettability is often screened with the inverse Ohnesorge number:

$$Z = \frac{\sqrt{\gamma \rho a}}{\eta}$$

where $\gamma$ is surface tension, $\rho$ is density, $a$ is a characteristic length (nozzle diameter), and $\eta$ is dynamic viscosity. A commonly cited stable-jetting window is roughly $1 < Z < 10$, though reported ranges vary between studies and head designs.

#### Capillary Infiltration

Binder wicks into the powder bed after impact. The Washburn relation approximates penetration length $L$ in a pore of effective radius $r$:

$$L^2 = \frac{\gamma r \cos\theta}{2\eta}\,t$$

where $\theta$ is the contact angle and $t$ is time. Finer powders have smaller pores and slower but stronger capillary action. Wetting and viscosity therefore govern feature resolution and binder spread.

#### Sintering Shrinkage

For isotropic densification, conservation of solid volume gives the linear scale factor between green and sintered dimensions:

$$\frac{L_f}{L_0} = \left(\frac{\rho_g}{\rho_f}\right)^{1/3}$$

where $\rho_g$ and $\rho_f$ are the green and final relative densities. The scale factor applied to the CAD model to compensate is the reciprocal:

$$k = \left(\frac{\rho_f}{\rho_g}\right)^{1/3}$$

In practice, shrinkage is **anisotropic**: the Z direction commonly shrinks differently from XY because of layer structure and gravity effects, so orientation-specific scale factors are usually calibrated experimentally.

### Post-Processing Routes

#### Metals and Ceramics

1. **Curing:** Thermal cure (commonly on the order of 150–200 °C for hours, varying with binder) to gain handling strength.
2. **Depowdering:** Careful removal of loose powder, especially from internal channels.
3. **Debinding:** Thermal removal of binder (commonly several hundred °C) in a controlled atmosphere. Residual carbon must be managed, especially in steels.
4. **Sintering:** Solid-state or supersolidus liquid-phase sintering, typically at a substantial fraction of the melting temperature (often roughly 0.7–0.9 of absolute melting temperature). Final densities of roughly 95–99% are commonly reported for stainless steels, and vary with powder, cycle, and geometry.
5. **Optional secondary steps:** Hot isostatic pressing (HIP) for residual porosity closure, metal infiltration (e.g., bronze into a steel skeleton), machining, heat treatment, polishing.

Sintering furnace setups often use ceramic setters or supports to control slumping and creep of overhangs and long spans.

#### Sand Molds and Cores

Printed sand molds and cores are typically cured, depowdered, coated or assembled as needed, and used directly for casting. No sintering is required.

#### Full-Color Gypsum Models

Parts are dried, depowdered, and infiltrated with cyanoacrylate, wax, or epoxy to raise strength and color vibrancy.

### Typical Parameter Ranges

Values are approximate and vary by machine, material, and vendor.

| Parameter | Metal / Ceramic | Foundry Sand | Gypsum Full-Color |
| --- | --- | --- | --- |
| Layer thickness | ~30–100 µm | ~200–400 µm | ~90–100 µm |
| Powder median size | ~5–30 µm | ~100–300 µm | tens of µm |
| Densification after printing | Debind and sinter | None (used green/cured) | Infiltration |
| Post-cure | Oven cure, then sinter | Ambient or oven cure | Dry, infiltrate |

### Advantages and Limitations

#### Advantages

- **No thermal gradients during printing:** Avoids the residual stress and warping typical of melt-based processes.
- **Powder-supported geometry:** Little or no support structure is needed, and parts can be nested throughout the full build volume.
- **High volumetric throughput potential:** Entire build volumes can be filled with many parts, enabling higher productivity for volume production.
- **Broad material flexibility:** Metals, ceramics, sand, and composites can be processed, often reusing MIM-type feedstock.
- **Scalability:** Very large sand printers exist with build volumes on the order of meters.
- **Color capability:** Full-color models via colored binder.

#### Limitations

- **Fragile green parts:** Handling and depowdering require care.
- **Sintering distortion and shrinkage:** Typical linear shrinkage of roughly 15–20% for metals, requiring compensation and fixturing.
- **Lower final density than fusion processes** unless followed by HIP or infiltration.
- **Surface roughness and tolerance:** Surface finish and dimensional accuracy are governed by particle size and sintering behavior. Tolerances in the range of about ±1–2% of dimension are frequently quoted for sintered metal, though results vary.
- **Depowdering constraints:** Internal cavities and fine channels require sufficiently large access openings.
- **Material property scatter:** Properties depend heavily on debinding and sintering control.

### Comparison with Related Processes

| Attribute | Binder Jetting (metal) | Laser Powder Bed Fusion | Metal Injection Molding |
| --- | --- | --- | --- |
| Tooling | None | None | Mold tooling required |
| Energy input during build | Room temp binder deposition | Laser melting | Injection of feedstock |
| Supports | Generally not needed | Usually needed | Not applicable |
| Densification | Post-print sintering | During build | Post-mold sintering |
| Achievable density | ~95–99% typical | Typically above 99% | ~96–99% |
| Best fit | Medium-to-high volume small parts | Complex, high-performance parts | High-volume small parts |
| Design-shape freedom | High | High | Limited by mold |

### Applications

- **Sand casting:** Molds and cores for complex castings such as pump housings, engine components, and lightweight cast parts.
- **Serial metal parts:** Small stainless steel components in automotive, consumer, and industrial sectors, where volume favors binder jetting economics.
- **Tooling and wear parts:** Tool steels, tungsten carbide composites, and infiltrated components.
- **Ceramic components:** Filters, cores, and functional ceramics.
- **Visual and architectural models:** Full-color gypsum models.

### Design Guidelines

| Guideline | Typical Consideration |
| --- | --- |
| Wall thickness | Keep uniform. Very thin walls may be fragile in the green state or distort during sintering |
| Overhangs and long spans | May sag during sintering; orientation and supports in the furnace help |
| Internal channels | Provide adequate powder escape openings; larger, straighter channels depolder more easily |
| Shrinkage compensation | Apply calibrated, direction-specific scale factors |
| Orientation | Affects surface finish, shrinkage anisotropy, and distortion |
| Mass distribution | Avoid abrupt thick-to-thin transitions that lead to differential shrinkage |
| Post-machining allowance | Add stock on critical surfaces requiring tight tolerances |

Specific limits (minimum wall, minimum hole diameter, span limits) depend on the machine and material, and should be taken from vendor design rules and validated with test builds.

### Common Defects and Causes

| Defect | Likely Cause | Typical Mitigation |
| --- | --- | --- |
| Green part cracking or delamination | Overly aggressive drying or cure ramp; insufficient binder | Adjust heat, saturation, and cure schedule |
| Binder bleeding, blurred features | Excess saturation or slow drying | Reduce saturation, increase layer heating |
| Layer shifting or streaks | Recoater dragging, powder cohesion | Tune roller speed, improve powder flow |
| Broken green parts on depowdering | Low green strength | Increase binder content or cure; gentler handling |
| Warpage or slumping in sintering | Poor support, uneven density, thick-thin transitions | Furnace setters, redesign, orientation change |
| Residual porosity | Low green density, poor sintering cycle | Finer powder, optimized packing, HIP |
| Carbon or oxygen contamination | Binder residue, atmosphere | Adjust debinding profile and furnace atmosphere |
| Clogged nozzles | Binder drying or particle contamination | Filtration, purge and maintenance routines |

### Process Safety Considerations

- **Fine metal powders** can be combustible and are respiratory hazards. Use appropriate ventilation, grounding, and personal protective equipment.
- **Binder fluids and solvents** may be flammable or irritating. Follow material safety data sheets.
- **Sintering atmospheres** (e.g., hydrogen-containing gases) require furnace-specific safety controls.
- **Resin binders in foundry use** can emit fumes during casting, so emission control is needed.

Actual requirements vary by jurisdiction, material, and equipment.

### Example: Shrinkage Compensation and Binder Saturation

The following script computes a scale factor for a 50 mm nominal dimension and estimates binder volume per voxel at a target saturation.

```python
def scale_factor(rho_green, rho_final):
    """Linear CAD scale factor assuming isotropic shrinkage."""
    return (rho_final / rho_green) ** (1.0 / 3.0)

def binder_per_voxel_pl(layer_um, dpi, packing, saturation):
    """Binder volume (picoliters) per voxel."""
    pitch_um = 25400.0 / dpi                     # pixel pitch in micrometers
    voxel_um3 = layer_um * pitch_um * pitch_um   # 1 pL = 1000 um^3
    voxel_pl = voxel_um3 / 1000.0
    pore_pl = voxel_pl * (1.0 - packing)
    return voxel_pl, pore_pl, pore_pl * saturation

rho_g, rho_f = 0.55, 0.98
k = scale_factor(rho_g, rho_f)
nominal = 50.0

print(f"Scale factor k: {k:.3f}")
print(f"Linear shrinkage: {(1 - 1/k) * 100:.1f}%")
print(f"Printed size for {nominal:.1f} mm final: {nominal * k:.2f} mm")

vox, pore, binder = binder_per_voxel_pl(layer_um=50, dpi=600,
                                        packing=0.55, saturation=0.6)
print(f"Voxel volume: {vox:.2f} pL")
print(f"Pore volume: {pore:.2f} pL")
print(f"Binder per voxel: {binder:.2f} pL")
```

**Output**

```text
Scale factor k: 1.212
Linear shrinkage: 17.5%
Printed size for 50.0 mm final: 60.62 mm
Voxel volume: 89.61 pL
Pore volume: 40.32 pL
Binder per voxel: 24.19 pL
```

The calculation assumes isotropic shrinkage and uniform packing. Real parts show direction-dependent shrinkage, so calibration builds are typically used to refine per-axis factors. Actual jetted droplet volumes and printed pixel maps depend on the print head and machine configuration.

### Quality and Powder Management

- **Powder reuse:** Unbound powder is largely reusable after sieving, though binder contamination and moisture pickup should be monitored. Refresh ratios are process- and vendor-specific.
- **Green density control:** Consistent powder spreading and roller compaction reduce density variation that later appears as distortion.
- **In-process monitoring:** Layer imaging and print-head health checks help catch streaks and nozzle failures.
- **Verification:** Sintered metal parts are commonly evaluated with density measurement, metallography, tensile testing, and dimensional inspection. MPIF Standard 35 for MIM materials is often used as a benchmark reference for sintered property expectations. [Inference] Properties typically resemble MIM results more than fully melted AM results.

**Conclusion**

Binder jetting is a powder-bed AM category that separates *shape formation* (room-temperature binder printing) from *densification* (post-print sintering, infiltration, or casting). This separation gives it high throughput, support-free nesting, and broad material capability, but shifts key engineering challenges to green-part handling, shrinkage prediction, and furnace processing. Successful use depends on powder selection, binder saturation control, calibrated dimensional compensation, and disciplined post-processing.

**Related Topics**

- Powder bed fusion process category comparison
- Material jetting versus binder jetting fluid deposition
- Print head technology: piezoelectric and thermal inkjet
- Powder characterization and spreadability
- Debinding chemistry and thermal profiles
- Sintering mechanisms and shrinkage modeling
- Sand casting with 3D-printed molds and cores
- Full-color gypsum printing and infiltration
- Hot isostatic pressing of sintered AM parts
- Design for binder jetting and furnace support strategies
- ISO/ASTM 52900 process category taxonomy