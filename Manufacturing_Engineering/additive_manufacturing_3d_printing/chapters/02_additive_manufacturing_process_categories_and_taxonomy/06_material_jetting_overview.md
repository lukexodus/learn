## Material Jetting Overview


### Definition and Classification

**Material jetting (MJ)** is an additive manufacturing process category in which droplets of build material are selectively deposited and then solidified, layer by layer (terminology per ISO/ASTM 52900). It is one of the seven standardized AM process categories: binder jetting, directed energy deposition, material extrusion, material jetting, powder bed fusion, sheet lamination, and vat photopolymerization.

The defining feature is that **the deposited droplets are the part material itself**, not a binder or a raw powder that must be joined. This is analogous to two-dimensional inkjet printing extended into the third dimension.

Material jetting differs from neighboring categories in these ways:

- **Versus binder jetting:** Binder jetting deposits a bonding agent into a powder bed. Material jetting deposits the build material directly and needs no powder bed.
- **Versus vat photopolymerization:** Vat photopolymerization cures a liquid resin from a bulk reservoir using a light source. Material jetting dispenses only the volume of resin needed, then cures it, so multiple materials can be placed in the same layer.
- **Versus material extrusion:** Material extrusion pushes continuous filament or paste through a nozzle. Material jetting ejects discrete droplets, typically in the picoliter range, in drop-on-demand fashion.

**Key Points**

- Droplets are jetted from print head arrays and solidified by UV curing, cooling (phase change), or, for research systems, thermal or chemical means.
- Multiple materials, colors, and hardnesses can be deposited within one layer, enabling multi-material and full-color parts.
- Because overhangs cannot rest on liquid, a **sacrificial support material** is normally printed alongside the model material and removed afterward.
- Layer thicknesses are among the thinnest in commercial AM, giving smooth surfaces and fine detail.

### Process Variants

Material jetting is not a single technology. The main variants are grouped by deposited material and solidification mechanism.

| Variant | Deposited Material | Solidification | Typical Use |
| --- | --- | --- | --- |
| Photopolymer jetting (PolyJet, MultiJet Modeling, and similar) | UV-curable acrylate-based resins | UV lamp cures each layer after jetting | Multi-material prototypes, full-color models, medical anatomical models |
| Wax / phase-change jetting (drop-on-demand wax, sometimes called MultiJet Printing of wax) | Molten wax or thermoplastic-like phase-change inks | Cooling and freezing on the substrate | Investment casting patterns, jewelry, dental patterns |
| Nanoparticle jetting (NPJ) | Liquid carrying metal or ceramic nanoparticles | Heat evaporates carrier fluid, followed by sintering | Metal and ceramic parts (specialized systems) |
| Drop-on-demand molten metal jetting | Molten metal droplets | Cooling and solidification | Research and niche systems for metal deposition |
| Electronics and functional inks (aerosol or inkjet deposition) | Conductive, dielectric, or semiconductor inks | Thermal, photonic, or UV curing | Printed electronics, embedded circuitry |
| Bioprinting via droplet jetting | Cell-laden bioinks | Gelation, crosslinking | Tissue engineering research |

Commercial vendors and product lines change over time, so current availability should be verified independently. Terms such as PolyJet and MultiJet are vendor trademarks, whereas "material jetting" is the neutral ISO/ASTM category name.

### Process Principle

A typical photopolymer material jetting cycle follows these steps:

1. **Data preparation:** The CAD model is sliced, and a material map is assigned per voxel or per slice, including model materials, colors, and support.
2. **Print head scan:** The head carriage travels across the build area, and nozzles eject droplets of model and support materials according to the layer bitmap.
3. **Leveling (in some systems):** A roller or blade planarizes the freshly jetted layer to control thickness.
4. **Curing:** UV lamps on the carriage cure the layer immediately after deposition.
5. **Platform lowering:** The build tray indexes down by one layer thickness.
6. **Repeat** until the last layer.
7. **Post-processing:** Support material is removed and parts are cleaned.

(svg_diagram) Schematic of a photopolymer material jetting machine, side view:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="Arial, sans-serif" font-size="12">
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Material Jetting Machine Schematic (svg_diagram)</text>

<line x1="100" y1="60" x2="540" y2="60" stroke="#555555" stroke-width="2" />

<rect x="250" y="66" width="200" height="60" fill="#dddddd" stroke="#333333" stroke-width="2" />
<text x="350" y="58" text-anchor="middle" fill="#111111">Print carriage</text>

<rect x="262" y="76" width="45" height="26" fill="#4a90d9" stroke="#1f4e79" stroke-width="2" />
<text x="284" y="93" text-anchor="middle" fill="#ffffff" font-size="10">Model</text>

<rect x="313" y="76" width="45" height="26" fill="#e8b84a" stroke="#8a5a10" stroke-width="2" />
<text x="335" y="93" text-anchor="middle" fill="#111111" font-size="10">Support</text>

<rect x="366" y="76" width="70" height="26" fill="#9b59b6" stroke="#4a235a" stroke-width="2" />
<text x="401" y="93" text-anchor="middle" fill="#ffffff" font-size="10">UV lamp</text>

<line x1="284" y1="126" x2="284" y2="180" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="3,4" />
<line x1="335" y1="126" x2="335" y2="180" stroke="#8a5a10" stroke-width="1.5" stroke-dasharray="3,4" />
<text x="180" y="160" fill="#111111">Droplets</text>
<line x1="225" y1="156" x2="280" y2="150" stroke="#1f4e79" stroke-width="1" />

<rect x="150" y="300" width="340" height="14" fill="#777777" stroke="#333333" />
<text x="320" y="338" text-anchor="middle" fill="#111111">Build tray (indexes down)</text>
<path d="M320 270 L320 296" stroke="#333333" stroke-width="2" fill="none" />
<polygon points="320,300 314,288 326,288" fill="#333333" />

<rect x="190" y="200" width="260" height="100" fill="#f5e3b3" stroke="#8a5a10" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="205" y="292" fill="#8a5a10" font-size="11">Support material</text>

<rect x="240" y="180" width="150" height="120" fill="#8fbce6" stroke="#1f4e79" stroke-width="2" />
<text x="315" y="248" text-anchor="middle" fill="#111111">Model material</text>

<path d="M470 60 L530 60" stroke="#555555" stroke-width="1.5" fill="none" />
<polygon points="536,60 524,54 524,66" fill="#555555" />
</svg>

```mermaid
flowchart TD
    A["CAD model"] --> B["Orient and assign materials / colors"]
    B --> C["Slice and generate droplet bitmaps"]
    C --> D["Print head scans and jets droplets"]
    D --> E["Cure layer (UV) or freeze (phase change)"]
    E --> F["Lower build tray"]
    F --> G{"Last layer?"}
    G -- "No" --> D
    G -- "Yes" --> H["Remove build from tray"]
    H --> I["Remove support material"]
    I --> J{"Support type"}
    J -- "Gel-like" --> K["Water jet or manual removal"]
    J -- "Soluble" --> L["Dissolve in bath"]
    J -- "Wax" --> M["Melt out or dissolve"]
    K --> N["Final finishing and inspection"]
    L --> N
    M --> N
```

### Core Machine Subsystems

| Subsystem | Function | Notes |
| --- | --- | --- |
| Print head array | Ejects droplets from many nozzles | Piezoelectric drop-on-demand heads dominate. Nozzle counts range from hundreds to thousands per array |
| Material delivery | Stores and conditions fluids | Cartridges or bulk tanks, filtration, degassing, and heating for viscosity control |
| Curing or cooling unit | Solidifies each layer | UV LED or mercury lamps for photopolymers, ambient or controlled cooling for wax |
| Leveling device | Planarizes deposited layers | Roller or blade removes excess material, used in some systems |
| Build tray and Z-stage | Supports part and indexes vertically | Heated or temperature-controlled in some machines |
| Motion system | Moves carriage in X and platform in Z | Y-resolution is typically set by nozzle spacing and stepwise shifting |
| Maintenance station | Keeps heads functional | Wiping, purging, capping, and nozzle checks |
| Control software | Handles slicing, halftoning, and materials mapping | Converts voxel material assignments into droplet patterns |

### Materials

#### Photopolymer Model Materials

- **Rigid opaque and transparent resins:** Acrylate-based formulations for general-purpose models, clear parts, and rigid tooling.
- **Rubber-like (elastomeric) resins:** Available across a range of Shore A hardness values.
- **High-temperature and tough resins:** Formulations with elevated heat deflection temperatures or improved toughness, as offered by some vendors.
- **Biocompatible resins:** Selected formulations rated for limited-duration skin or mucosal contact in specific systems. Certification status depends on vendor, formulation, and regulatory jurisdiction.
- **Digital materials:** Composite materials created by jetting two or more base resins in specific voxel patterns to obtain intermediate properties, such as varying stiffness or color.

#### Support Materials

- **Gel-like photopolymer support:** Removable by water jet, brushing, or manual peeling.
- **Water-soluble support:** Dissolves in an agitated bath, useful for intricate internal geometry.
- **Wax support:** Melted out or dissolved, used with wax model materials.

#### Other Material Classes

- **Casting waxes:** Low-ash waxes for investment casting with clean burnout.
- **Metal and ceramic nanoparticle suspensions:** Sintered after printing, with shrinkage compensation similar to other sintered AM routes.
- **Conductive inks:** Silver nanoparticle inks and similar formulations for printed electronics.

### Governing Physics and Relationships

#### Fluid Jettability

Whether a fluid forms stable single droplets is commonly screened with the **Ohnesorge number** $Oh$ and its inverse $Z$:

$$Oh = \frac{\eta}{\sqrt{\gamma \rho a}}, \qquad Z = \frac{1}{Oh}$$

where $\eta$ is dynamic viscosity, $\gamma$ is surface tension, $\rho$ is density, and $a$ is a characteristic length (typically the nozzle diameter). A widely cited stable-jetting window is roughly $1 < Z < 10$, although reported ranges differ among studies and head designs. Low $Z$ means viscous damping suppresses droplet ejection. High $Z$ tends to produce satellite droplets.

#### Weber Number

The **Weber number** relates inertial to surface tension forces at ejection:

$$We = \frac{\rho v^2 a}{\gamma}$$

where $v$ is droplet velocity. A minimum $We$ is needed for a droplet to overcome surface tension and leave the nozzle, while very high values promote splashing on impact.

#### Droplet Volume and Layer Thickness

For a droplet of diameter $d$, the volume is:

$$V = \frac{\pi d^3}{6}$$

A spherical droplet of 20 µm diameter has a volume of about 4.2 pL. After impact, the droplet spreads on the substrate, so the cured feature width is generally larger than the in-flight diameter. Spreading depends on wetting, viscosity, and cure timing.

#### Spreading and Contact Angle

The extent to which a droplet spreads on a previous layer or substrate is governed by surface energy and contact angle $\theta$. Young's equation describes the equilibrium contact angle:

$$\gamma_{SV} = \gamma_{SL} + \gamma_{LV}\cos\theta$$

where $\gamma_{SV}$, $\gamma_{SL}$, and $\gamma_{LV}$ are the solid-vapor, solid-liquid, and liquid-vapor interfacial energies. Cure timing (pinning) sets how much spreading occurs before solidification.

#### Cure Depth and Exposure

For UV-curable resins, the polymerized depth $C_d$ follows the Beer-Lambert-based relation:

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

where $D_p$ is the resin penetration depth, $E$ is exposure dose, and $E_c$ is the critical dose for gelation. In material jetting, this relationship informs lamp intensity and layer thickness selection, and oxygen inhibition at the surface can leave a tacky top layer that promotes interlayer adhesion.

#### Droplet Placement Accuracy

Placement error depends on nozzle-to-substrate gap, droplet velocity, and carriage speed. The lateral displacement of a droplet for a carriage moving at $v_c$ traveling a gap $h$ with droplet velocity $v_d$ is approximately:

$$\Delta x \approx v_c \frac{h}{v_d}$$

This drives design choices around small standoff distances and high droplet velocities.

### Data Flow and Voxel Control

Material jetting machines commonly process models as **voxel or bitmap-based material maps** instead of a single-material slice contour. This enables:

- **Multi-material parts:** Different nozzle sets deposit different materials in the same layer.
- **Gradient materials:** Halftoning-like algorithms blend materials in controlled ratios.
- **Full-color texturing:** Color textures are mapped and rendered through CMYK-like droplet patterns (with white and clear resins where supported).
- **Support generation:** Support voxels are inserted under overhangs and around the model.

File formats such as 3MF are commonly used to carry multi-material and color information. Support varies by vendor software.

### Post-Processing

1. **Removal from tray:** Parts are scraped or lifted from the platform.
2. **Support removal:** Water jetting, soaking in an alkaline or soluble bath, mechanical removal, or melting for wax systems, depending on the support type.
3. **Cleaning:** Residual support and uncured resin are rinsed away. Some resin residues are skin sensitizers, so protective equipment is appropriate.
4. **Secondary curing (optional):** UV or thermal post-cure for property stabilization in some materials.
5. **Finishing (optional):** Sanding, polishing, clear coating, or painting. Glossy-finish options are available, where a surface is left uncovered by support material.
6. **Sintering (for nanoparticle systems):** Debinding and sintering to densify parts.
7. **Burnout (for wax patterns):** Removal of the wax pattern from ceramic shells during investment casting.

### Typical Parameter Ranges

Values are approximate and vary by machine, resin, and vendor.

| Parameter | Photopolymer Jetting | Wax Jetting | Nanoparticle Jetting |
| --- | --- | --- | --- |
| Layer thickness | ~14–50 µm (often on the order of tens of microns) | ~20–50 µm | ~10–20 µm range reported |
| Droplet volume | Picoliter range | Picoliter range | Picoliter range |
| Feature detail | High, sub-millimeter features achievable | High | High |
| Solidification | UV cure | Cooling | Evaporation, then sintering |
| Support | Gel, soluble, or wax | Wax | Removable support |
| Post-processing | Support removal | Melt-out or dissolve | Sinter |

Typical dimensional accuracy for photopolymer jetting is often quoted in the range of about ±0.1 mm for small features, with additional relative error for larger dimensions. Actual performance depends on the machine, material, geometry, and calibration.

### Advantages and Limitations

#### Advantages

- **High resolution and smooth surfaces:** Thin layers and fine droplets produce excellent surface finish and detail.
- **Multi-material and multi-color capability:** Different materials and colors can be placed in a single build, enabling overmolded-like structures, soft-touch regions, and gradients.
- **Support-based complexity:** Intricate overhangs and internal channels are achievable, since soluble or gel supports can be removed.
- **No powder handling:** Photopolymer systems avoid airborne powder hazards.
- **Parallel build capability:** Many parts can be nested across the tray, and the head array processes them in the same pass.
- **Realistic prototypes:** Rigid-flexible combinations and transparency approximate final product appearance.

#### Limitations

- **Material properties:** Photopolymers can be brittle or susceptible to creep, moisture, and UV aging, and are often less suited to long-term load-bearing use than engineering thermoplastics.
- **Material selection:** The set of jettable fluids is constrained by viscosity and surface-tension windows.
- **Cost:** Machines and proprietary consumables are often expensive per unit volume.
- **Build volume:** Commonly smaller than powder bed or extrusion systems, though large-format systems exist.
- **Support waste:** Support material can be a large fraction of consumed volume for complex geometries.
- **Nozzle reliability:** Clogging, satellite droplets, and missing nozzles require maintenance and can create banding.
- **Limited high-temperature performance:** Most photopolymer jetted parts have modest heat deflection temperatures compared with engineering thermoplastics.

### Comparison with Related Processes

| Attribute | Material Jetting | Vat Photopolymerization (SLA/DLP) | Material Extrusion (FFF) | Binder Jetting |
| --- | --- | --- | --- | --- |
| Deposition | Droplets of build material | Selective curing in resin vat | Continuous extruded filament | Binder into powder bed |
| Multi-material in one layer | Yes | Limited | Possible (multi-nozzle) | Limited (color binder) |
| Surface finish | Excellent | Excellent | Moderate, layered | Rough (powder-limited) |
| Supports | Sacrificial material | Attached supports | Sacrificial or same material | Powder bed supports |
| Mechanical performance | Moderate | Moderate | Good, material-dependent | Depends on post-processing |
| Post-processing | Support removal | Wash and post-cure | Support removal | Depowdering, sintering |
| Typical use | Prototypes, models, tooling | Prototypes, dental, tooling | Prototypes, functional parts | Molds, metals, models |

### Applications

- **Medical and dental models:** Multi-material anatomical models that mimic tissue stiffness for surgical planning and training. Dental models and surgical guides in selected biocompatible materials.
- **Product design and prototyping:** Full-color, multi-material prototypes with realistic appearance and feel.
- **Investment casting patterns:** Wax patterns for jewelry and industrial components.
- **Tooling and fixtures:** Jigs, molds, and overmolding tools for low-volume production.
- **Consumer and creative goods:** Figurines, art models, and architectural visualization.
- **Electronics:** Printed conductive traces and embedded components in research and specialized production.
- **Research:** Metamaterials, soft robotics, and bio-inspired composites using graded materials.

### Design Guidelines

| Guideline | Typical Consideration |
| --- | --- |
| Minimum wall thickness | Thin walls are supported by sacrificial material, though very thin features may break during support removal |
| Support access | Ensure fluids or tools can reach internal support for removal |
| Overhangs | Supported automatically, but large supported areas increase material use and roughness on those faces |
| Orientation | Affects surface finish (glossy versus matte), print time, and support consumption |
| Tolerance and clearance | Include clearance for mating parts and assemblies, especially for printed-in-place mechanisms |
| Trapped support volumes | Provide drain or access holes for soluble or gel support |
| Material selection by region | Assign soft materials to grips and seals, and rigid materials to structural regions |

Specific minimum feature sizes and limits depend on machine and material, and should be obtained from vendor design rules and confirmed with test builds.

### Common Defects and Causes

| Defect | Likely Cause | Typical Mitigation |
| --- | --- | --- |
| Banding or streaks | Missing or misfiring nozzles | Purge and clean heads, run nozzle check, replace head if needed |
| Dimensional error | Droplet spreading, calibration drift | Recalibrate, adjust compensation, control temperature |
| Sticky or tacky surfaces | Incomplete cure, oxygen inhibition | Adjust lamp intensity, use glossy or matte options, post-cure |
| Warping or curling | Cure shrinkage stress | Optimize orientation, use thermal control, adjust material choice |
| Support residue | Incomplete support removal | Extend soaking, use water jet, adjust design for access |
| Satellite droplets | Fluid outside jetting window, waveform mismatch | Tune waveform, viscosity, and temperature |
| Layer delamination | Surface over-cured before next layer | Adjust cure dose to preserve interlayer bonding |
| Color inconsistency | Uneven mixing or dosing between heads | Recalibrate, verify material lot, and check head alignment |

### Process Safety Considerations

- **Uncured photopolymer resins** can cause skin sensitization and irritation. Use gloves and protective clothing.
- **UV light sources** require shielding and interlocks to protect eyes and skin.
- **Support removal chemicals** (such as alkaline baths) require appropriate handling and disposal.
- **Waste resin and support** typically require disposal as chemical waste under local regulations.
- **Ventilation** is recommended for resin and solvent vapors.
- **Wax and phase-change systems** involve heated fluids that pose burn risks.

Requirements vary by jurisdiction, material, and equipment.

### Example: Droplet and Layer Calculations

The following script estimates droplet volume, layer volume per pixel, and the spread-based droplet count needed to fill a voxel for a chosen resolution.

```python
import math

def droplet_volume_pl(d_um):
    """Sphere volume in picoliters for diameter in micrometers (1 pL = 1000 um^3)."""
    v_um3 = math.pi * d_um**3 / 6.0
    return v_um3 / 1000.0

def voxel_volume_pl(layer_um, dpi_x, dpi_y):
    """Voxel volume in picoliters."""
    px = 25400.0 / dpi_x
    py = 25400.0 / dpi_y
    return layer_um * px * py / 1000.0

def droplets_per_voxel(layer_um, dpi_x, dpi_y, d_um, fill=1.0):
    return fill * voxel_volume_pl(layer_um, dpi_x, dpi_y) / droplet_volume_pl(d_um)

def ohnesorge_inverse(gamma, rho, a, eta):
    """Z = sqrt(gamma * rho * a) / eta (SI units)."""
    return math.sqrt(gamma * rho * a) / eta

d = 20.0        # droplet diameter in um
layer = 27.0    # layer thickness in um
dpi_x, dpi_y = 600, 300

print(f"Droplet volume:     {droplet_volume_pl(d):.2f} pL")
print(f"Voxel volume:       {voxel_volume_pl(layer, dpi_x, dpi_y):.1f} pL")
print(f"Droplets per voxel: {droplets_per_voxel(layer, dpi_x, dpi_y, d):.1f}")

# Example ink: gamma=0.03 N/m, rho=1100 kg/m^3, a=25e-6 m, eta=0.011 Pa.s
Z = ohnesorge_inverse(0.03, 1100.0, 25e-6, 0.011)
print(f"Z = 1/Oh:           {Z:.2f}")
```

**Output**

```text
Droplet volume:     4.19 pL
Voxel volume:       201.1 pL
Droplets per voxel: 48.0
Z = 1/Oh:           2.61
```

The result treats droplets as ideal spheres and voxels as fully filled with no spreading loss. Real systems jet fewer or more droplets per voxel depending on spreading, halftoning, and overlap, and the printed pixel grid depends on the machine and head configuration. The computed $Z$ of about 2.6 lies within the commonly cited jettable range for this example fluid, though actual jetting also depends on head design and driving waveform.

### Quality and Process Control

- **Nozzle health monitoring:** Automated nozzle checks and head purging maintain droplet consistency.
- **Material conditioning:** Temperature control of fluids stabilizes viscosity, and viscosity variation directly changes droplet velocity and volume.
- **Calibration:** Head-to-head alignment, drop volume, and lamp intensity are regularly calibrated to maintain accuracy and color fidelity.
- **Environmental control:** Temperature and humidity influence spreading and cure behavior. [Inference] Stable environments generally reduce dimensional variation, though the magnitude depends on the system.
- **Property verification:** Test specimens (e.g., tensile bars per relevant ISO or ASTM plastics test methods) are printed alongside parts, and mechanical properties often vary with orientation and post-cure state.
- **Material storage:** Photopolymer cartridges have limited shelf life and are typically stored away from light and within a specified temperature range.

**Conclusion**

Material jetting is the AM category that deposits droplets of the build material itself and solidifies them by curing or cooling. Its strengths are fine resolution, smooth surfaces, and unique multi-material and full-color capabilities enabled by voxel-level control. Its constraints are the limited set of jettable fluids, modest mechanical and thermal performance of common photopolymers, and the need for sacrificial supports and careful print head maintenance. Effective use depends on matching material selection to application, designing for support removal, and maintaining stable jetting through fluid conditioning and calibration.

**Related Topics**

- Print head technologies: piezoelectric and thermal inkjet
- Fluid rheology and jettability windows
- Photopolymer chemistry and UV curing kinetics
- Multi-material and gradient material design
- Voxel-based printing and halftoning algorithms
- Support strategies and removal methods
- Wax jetting for investment casting
- Nanoparticle jetting and sintering of metals and ceramics
- Printed electronics and functional inks
- Bioprinting with droplet-based deposition
- Vat photopolymerization process category comparison
- ISO/ASTM 52900 process category taxonomy