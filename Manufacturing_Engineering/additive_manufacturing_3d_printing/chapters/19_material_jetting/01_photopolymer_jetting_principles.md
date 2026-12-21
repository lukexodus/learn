## Photopolymer Jetting Principles


### Overview

**Material jetting** is an additive manufacturing process category in which droplets of feedstock are selectively deposited onto a build surface. **Photopolymer jetting** is the material jetting variant in which the droplets are liquid UV-curable resins. Each layer is solidified by UV light shortly after deposition. A **photopolymer** is a resin that hardens by light-initiated polymerization. Commercial implementations include Stratasys PolyJet-class systems, 3D Systems MultiJet Printing-class systems, and several UV inkjet platforms for full-color models. Exact formulations and process details are proprietary and differ between vendors.

The defining features of the process are:

- **Drop-on-demand deposition** from arrays of inkjet nozzles, with voxel-level control over which material goes where
- **Layer thicknesses of tens of micrometers**, producing smooth surfaces and fine detail
- **Multi-material capability** in a single build, including rigid and flexible materials, transparent and opaque materials, and color
- **A sacrificial support material** jetted alongside the part and removed after printing
- **No powder bed and no resin vat**, because material is placed only where needed

### Process Cycle

(svg_diagram) Schematic of a photopolymer jetting carriage:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="Arial, sans-serif" font-size="12">
<text x="350" y="20" text-anchor="middle" font-weight="bold" font-size="14">Photopolymer Jetting Carriage (svg_diagram)</text>
<line x1="230" y1="40" x2="470" y2="40" stroke="#222" marker-end="url(#arrPJ)" />
<line x1="470" y1="40" x2="230" y2="40" stroke="#222" marker-end="url(#arrPJ)" />
<text x="350" y="36" text-anchor="middle" font-size="11">Carriage scans in X (both directions)</text>
<rect x="190" y="48" width="330" height="52" fill="#dddddd" stroke="#222" />
<rect x="196" y="53" width="45" height="42" fill="#6a3d9a" stroke="#222" />
<text x="218" y="78" text-anchor="middle" fill="#ffffff" font-size="11">UV</text>
<rect x="249" y="53" width="70" height="42" fill="#4a6fa5" stroke="#222" />
<text x="284" y="78" text-anchor="middle" fill="#ffffff" font-size="11">Build head</text>
<rect x="327" y="53" width="70" height="42" fill="#e0a040" stroke="#222" />
<text x="362" y="78" text-anchor="middle" fill="#000000" font-size="11">Support head</text>
<rect x="405" y="53" width="45" height="42" fill="#6a3d9a" stroke="#222" />
<text x="427" y="78" text-anchor="middle" fill="#ffffff" font-size="11">UV</text>
<circle cx="485" cy="77" r="14" fill="#999999" stroke="#222" />
<text x="485" y="112" text-anchor="middle" font-size="11">Roller</text>
<circle cx="268" cy="125" r="3" fill="#1f4e8c" />
<circle cx="284" cy="140" r="3" fill="#1f4e8c" />
<circle cx="300" cy="125" r="3" fill="#1f4e8c" />
<circle cx="344" cy="130" r="3" fill="#c07000" />
<circle cx="362" cy="145" r="3" fill="#c07000" />
<circle cx="380" cy="130" r="3" fill="#c07000" />
<line x1="218" y1="98" x2="230" y2="190" stroke="#6a3d9a" stroke-dasharray="5,4" />
<line x1="427" y1="98" x2="415" y2="190" stroke="#6a3d9a" stroke-dasharray="5,4" />
<rect x="240" y="190" width="130" height="42" fill="#7da7d9" stroke="#222" />
<text x="305" y="215" text-anchor="middle" font-size="11">Part (build material)</text>
<rect x="370" y="190" width="100" height="42" fill="#f3d9a4" stroke="#222" />
<text x="420" y="215" text-anchor="middle" font-size="11">Support</text>
<rect x="150" y="232" width="400" height="14" fill="#666666" stroke="#222" />
<text x="350" y="266" text-anchor="middle">Build tray</text>
<line x1="610" y1="190" x2="610" y2="250" stroke="#222" marker-end="url(#arrPJ)" />
<text x="610" y="270" text-anchor="middle" font-size="11">Tray lowers one layer (Z)</text>
<text x="350" y="310" text-anchor="middle" font-weight="bold">Jet, cure, planarize, lower, repeat</text>
</svg>

```mermaid
flowchart TD
    A["Heated reservoirs supply build and support resins"] --> B["Carriage scans; heads jet droplets per voxel map"]
    B --> C["Droplets land, spread, and coalesce"]
    C --> D["UV lamps cure or pin the layer"]
    D --> E["Roller or blade planarizes the layer"]
    E --> F{"More layers?"}
    F -- "Yes" --> G["Tray lowers one layer thickness"]
    G --> B
    F -- "No" --> H["Remove part from tray"]
    H --> I["Remove support: water jet, dissolution, or manual"]
    I --> J["Optional UV post-cure and finishing"]
```

The key stages in each layer cycle are:

1. **Jetting.** Piezoelectric printheads fire droplets in a pattern derived from a voxel map of the sliced model. Separate heads (or nozzle groups) carry build material and support material.
2. **Spreading.** Drops land, spread, and merge with neighbors to form a continuous film.
3. **Curing.** UV lamps mounted on the carriage irradiate the layer as the carriage passes.
4. **Planarization.** A roller or blade removes excess resin to set the layer thickness and flatten the surface (not all systems use this step).
5. **Indexing.** The tray lowers (or the head assembly rises) by one layer thickness.

### Printhead Physics and Drop Formation

#### Piezoelectric Drop-on-Demand

A **piezoelectric printhead** forces a droplet out of a nozzle by applying a voltage waveform to a piezo actuator that changes chamber volume and creates a pressure pulse. Drop volume is typically in the picoliter range (on the order of 10–30 pL for many industrial heads, though this varies by head) and firing frequencies reach tens of kilohertz. Waveform shape, amplitude, and timing control drop volume, velocity, and the formation of unwanted satellite droplets.

#### Fluid Requirements and Dimensionless Numbers

The fluid must have a viscosity low enough to be ejected, which is why resin reservoirs and heads are heated. Viscosity of a liquid falls with temperature approximately following an Arrhenius-type relation, where $A$ is a constant, $E_a$ the flow activation energy, $R$ the gas constant, and $T$ the absolute temperature:

$$\eta = A\,e^{E_a/(RT)}$$

[Inference] As an illustration, if a resin falls from 40 mPa·s at 25 °C to 11 mPa·s at 65 °C, the implied activation energy is about 27 kJ/mol. The numbers are illustrative, and real formulations vary.

**Jettability** is commonly screened using the inverse Ohnesorge number, with surface tension $\gamma$, density $\rho$, characteristic length $a$ (typically the nozzle radius), and viscosity $\eta$:

$$Z = \frac{1}{Oh} = \frac{\sqrt{\gamma\rho a}}{\eta}$$

Printable windows are often reported around $1 < Z < 10$, although reported ranges differ between studies and heads. Low $Z$ means viscous damping suppresses drop formation. High $Z$ promotes satellite droplets.

**Drop impact** is characterized by the Weber number, with drop velocity $v_d$ and drop diameter $d$:

$$We = \frac{\rho\,v_d^{2}\,d}{\gamma}$$

It compares inertia to surface tension. On a liquid or partially cured surface, high $We$ increases splashing and crater formation, and low $We$ gives gentle landing.

#### Placement Accuracy

Drops are ejected with the horizontal velocity of the moving head. With scan speed $v_s$, standoff $h$ between nozzle and surface, and drop speed $v_d$, the landing offset in the scan direction is:

$$\Delta x = \frac{v_s\,h}{v_d}$$

For bidirectional printing, the offset reverses sign, so forward and reverse passes differ by $2\Delta x$ if uncompensated. Firing-delay calibration between directions is required. Lower standoff improves placement but raises the risk of contact with the surface or roller.

### Photopolymer Ink Chemistry

| Component | Role | Typical examples |
| --- | --- | --- |
| Monomers | Low-viscosity reactive diluents that set viscosity and reactivity | Mono- and multi-functional acrylates |
| Oligomers | Provide backbone properties (toughness, flexibility, hardness) | Urethane acrylates, epoxy acrylates |
| Photoinitiators | Generate radicals under UV light | Type I (cleavage) and Type II (hydrogen abstraction) initiators |
| Pigments or dyes | Color and opacity | Fine pigment dispersions (small particle size for nozzle compatibility) |
| Additives | Surfactants for wetting, stabilizers, inhibitors, adhesion promoters | Proprietary |
| Fillers (research and niche) | Stiffness, thermal properties, functional behavior | Nanoparticles, ceramic loadings |

Chemistry notes:

- Most jetted resins cure by **free-radical chain-growth** photopolymerization of acrylate groups. Cationic and hybrid systems are used less often in jetting because of moisture sensitivity and slower cure.
- Because droplets are small, resin must tolerate heated residence in the head and reservoir without gelling, so **inhibitor packages** are used to improve pot life.
- Pigment particles must be small relative to the nozzle (a common rule of thumb is a particle size well under one fiftieth of the nozzle diameter) and stable against settling.
- Formulations are balanced between a low viscosity for jetting and the mechanical performance of the cured network, since low-viscosity diluents tend to give more brittle or lower-modulus networks.

### Photopolymerization Kinetics and Curing

#### Radical Polymerization

The radical initiation rate depends on absorbed photon flux $I_a$ (photons absorbed per unit volume and time) and the radical quantum yield $\Phi$:

$$R_i = \Phi\,I_a$$

Under steady-state assumptions with bimolecular termination, the propagation rate depends on the monomer concentration $[M]$ and rate constants $k_p$ (propagation) and $k_t$ (termination):

$$R_p = k_p\,[M]\sqrt{\frac{R_i}{2k_t}}$$

Higher irradiance increases conversion rate, with a square-root dependence on intensity in this model. Real networks deviate from it as viscosity rises and reaction becomes diffusion-limited.

#### Light Penetration and Cure Depth

Light intensity decays with depth $z$ according to Beer–Lambert absorption, with $\varepsilon$ the molar absorptivity and $c$ the absorber concentration:

$$I(z) = I_0\,e^{-\varepsilon c z}$$

The working-curve relationship used in photopolymer processes gives cure depth $C_d$ from exposure dose $E$ (irradiance times time), critical exposure $E_c$ (the gel point dose), and penetration depth $D_p$:

$$C_d = D_p \ln\!\left(\frac{E}{E_c}\right)$$

Jetted layers are thin (tens of micrometers), so $C_d$ often exceeds the layer thickness. Each layer therefore receives dose through subsequent passes, and the layers beneath are partly re-exposed. This overlap helps interlayer bonding but contributes to cumulative shrinkage stress and to differences in cure state between the top and bottom of a part.

#### Oxygen Inhibition

Atmospheric oxygen reacts with initiating and propagating radicals to form unreactive peroxy radicals. In thin layers exposed to air, this leaves a **tacky, under-cured surface skin**. Mitigations include higher irradiance, formulation additives (such as amine synergists), inert gas blanketing, and covering the surface with support material or a subsequent layer.

#### Conversion, Shrinkage, and Residual Stress

- **Degree of conversion** is often measured from the decrease of the acrylate C=C infrared band relative to a reference band, using FTIR. Higher conversion generally means higher stiffness, but also more shrinkage.
- **Polymerization shrinkage** occurs because van der Waals distances convert to shorter covalent bonds. Volumetric shrinkage in acrylate systems is typically several percent [approximate; formulation dependent], and linear shrinkage is roughly one third of the volumetric value for isotropic shrinkage.
- **Residual stress and distortion** arise when conversion differs across the part, and are most visible as curl or warp in thin, large-area geometry.
- **Exotherm** adds heat during cure, which speeds reaction and can influence local distortion.

### Layer Formation: Spreading, Pinning, and Planarization

After landing, a drop spreads on the surface under capillary forces and inertia, constrained by viscosity and contact angle. Neighboring drops coalesce into a film. Three timing decisions govern the result.

- **Time to cure.** The lamp follows the heads by a fixed offset, so delay is lamp offset divided by scan speed. A longer delay gives more time to spread and self-level, producing a smoother surface and better wetting of the layer below. A shorter delay freezes feature shape, which helps edge sharpness and resolution.
- **Pinning.** Some systems apply partial cure (pinning) to fix drop shape and suppress further spreading, followed by a final cure. This trades smoothing for resolution.
- **Planarization.** A roller or blade shears off the highest resin to set layer thickness. It improves flatness and thickness consistency but wastes some resin, which is typically collected as waste.

The layer thickness delivered by deposition (ignoring shrinkage and planarization loss) follows from the drop volume $V_d$, the number of drops per pixel $n_d$, and the pixel pitches $p_x$, $p_y$:

$$t \approx \frac{n_d\,V_d}{p_x\,p_y}$$

The pixel pitch follows from the addressing resolution, with $p = 25.4\,\mathrm{mm}/\mathrm{dpi}$. Commercial systems report layer thicknesses of roughly 14–32 µm depending on the material and mode [approximate; vendor dependent].

### Multi-Material and Digital Materials

Because each voxel can receive a different resin, jetted systems can produce **digital materials**, which are composite structures made by mixing materials at the voxel scale. Control is applied through:

- **Voxel assignment** from a multi-material model file, with each region assigned a material, a ratio, or a color.
- **Halftoning** (dithering or error diffusion) to approximate gradients and ratios. The printer can only fire discrete drops, so a 30% flexible and 70% rigid target is converted into a spatial pattern of drops.
- **Gradients** in stiffness (for example, a gradual transition from rigid to flexible to avoid sharp stress concentration) and in color or translucency.

```mermaid
flowchart LR
    A["Multi-material model: 3MF, OBJ, or vendor format"] --> B["Slicing into layers"]
    B --> C["Voxel material assignment"]
    C --> D["Halftoning and drop-pattern generation"]
    D --> E["Toolpath and support generation"]
    E --> F["Jetting and curing"]
```

#### Bounds on Mixed-Material Stiffness

The effective modulus of a mixture depends on the microstructure. The Voigt (parallel, upper) and Reuss (series, lower) bounds, with volume fractions $f_i$ and moduli $E_i$, are:

$$E_{Voigt} = \sum_i f_i E_i \qquad E_{Reuss} = \left(\sum_i \frac{f_i}{E_i}\right)^{-1}$$

Real voxel mixtures fall between the bounds, and the position depends on drop-scale morphology, interfacial bonding, and how finely the materials interpenetrate. Mechanical properties of digital materials must be characterized experimentally and should not be assumed from a simple rule of mixtures.

#### Color

Full-color jetting uses colored photopolymer inks (cyan, magenta, yellow, and typically black and white) combined by halftoning. White backing layers provide opacity, and a clear overcoat or skin controls gloss and protects color layers. Color appearance depends on layer thickness, pigment loading, and the underlying material, so profiling with color charts is required for accurate results.

### Support Strategies and Surface Finish

Overhangs and cavities require support because liquid resin has no strength before curing. Typical support types are:

| Support type | Mechanism | Removal | Notes |
| --- | --- | --- | --- |
| Gel-like photopolymer support | Soft, weakly crosslinked photopolymer | Water jet, hand removal | Common in PolyJet-class systems |
| Soluble photopolymer support | Dissolves in water or mild alkali | Soaking, agitation | Good for internal cavities |
| Wax support | Melts out | Heating or melting | Used in some wax-support systems |

Surface finish depends on what contacts the surface during printing. Surfaces printed next to support receive a rougher, **matte** finish where support residue is left. Surfaces formed without support contact, or covered by a build-material skin, tend to be **glossy**. Many systems allow the user to select glossy or matte mode, which changes how support is placed around the part.

### Process Parameters

| Parameter | Effect | Considerations |
| --- | --- | --- |
| Head and reservoir temperature | Controls viscosity and jetting stability | Too hot reduces pot life, too cold weakens jetting |
| Drop volume and waveform | Drop size, velocity, satellites | Tuned per material |
| Addressing resolution (dpi) | XY detail and pixel pitch | Higher dpi raises data size and time |
| Layer thickness | Z resolution, build time, adhesion | Thinner layers increase layer count |
| Lamp irradiance and dose | Cure state, tackiness, interlayer bonding | Over-cure causes brittleness, under-cure causes tack |
| Lamp offset and scan speed | Time to cure | Affects spreading and edge sharpness |
| Roller or blade settings | Layer flatness, resin waste | Contact force affects surface and delicate features |
| Orientation | Finish, accuracy, support volume, distortion | Affects time and anisotropy |
| Material mode and finish | Gloss, support placement | Trade-off between finish and accuracy |

**Example**

```python
import math

def inverse_ohnesorge(gamma, rho, a, eta):
    return math.sqrt(gamma * rho * a) / eta

def weber(rho, v, d, gamma):
    return rho * v ** 2 * d / gamma

def cure_depth_um(dp_um, dose, dose_crit):
    return dp_um * math.log(dose / dose_crit)

def layer_thickness_um(n_drops, drop_pl, dpi_x, dpi_y):
    px = 25400.0 / dpi_x
    py = 25400.0 / dpi_y
    return n_drops * drop_pl * 1000.0 / (px * py)  # 1 pL = 1000 um^3

def voigt(fracs, mods):
    return sum(f * m for f, m in zip(fracs, mods))

def reuss(fracs, mods):
    return 1.0 / sum(f / m for f, m in zip(fracs, mods))

# Illustrative fluid and jetting values (assumed, not vendor data)
gamma, rho, eta = 0.030, 1100.0, 0.011   # N/m, kg/m3, Pa*s
nozzle_radius, v_drop = 15e-6, 7.0       # m, m/s
v_scan, standoff = 0.5, 2e-3             # m/s, m
lamp_offset_m = 0.040

dx_um = v_scan * standoff / v_drop * 1e6
layers = 100.0 / 0.016                   # 100 mm tall part, 16 um layers
build_h = layers * 12.0 / 3600.0         # assumed 12 s per layer

print(f"Z = 1/Oh:                 {inverse_ohnesorge(gamma, rho, nozzle_radius, eta):.2f}")
print(f"Weber number:             {weber(rho, v_drop, 2 * nozzle_radius, gamma):.1f}")
print(f"Cure depth (um):          {cure_depth_um(100.0, 40.0, 5.0):.1f}")
print(f"Layer thickness (um):     {layer_thickness_um(3, 10.0, 600, 600):.2f}")
print(f"Voigt bound (MPa):        {voigt([0.5, 0.5], [2000.0, 10.0]):.1f}")
print(f"Reuss bound (MPa):        {reuss([0.5, 0.5], [2000.0, 10.0]):.1f}")
print(f"Placement offset (um):    {dx_um:.1f}")
print(f"Bidirectional gap (um):   {2 * dx_um:.1f}")
print(f"Lamp delay (ms):          {lamp_offset_m / v_scan * 1000.0:.1f}")
print(f"Layers for 100 mm:        {layers:.0f}")
print(f"Build time (h):           {build_h:.1f}")
```

**Output**

```text
Z = 1/Oh:                 2.02
Weber number:             53.9
Cure depth (um):          207.9
Layer thickness (um):     16.74
Voigt bound (MPa):        1005.0
Reuss bound (MPa):        19.9
Placement offset (um):    142.9
Bidirectional gap (um):   285.7
Lamp delay (ms):          80.0
Layers for 100 mm:        6250
Build time (h):           20.8
```

Interpretation of the example:

- $Z \approx 2$ falls inside the commonly cited printable window.
- A cure depth of about 208 µm against a 16.7 µm layer means each layer is exposed many times through successive passes.
- The 50/50 mixture bounds (1005 MPa versus 19.9 MPa) differ by roughly a factor of 50, so voxel morphology matters greatly for real digital materials.
- A bidirectional gap of about 286 µm is many pixel pitches (42.3 µm at 600 dpi), so firing-delay calibration is essential.
- Build time scales with layer count, so a 100 mm tall part at 16 µm needs 6250 layers. Orientation that reduces height reduces time, and at a fixed layer time the time per part falls as more parts share each layer.

All inputs (fluid properties, scan speed, standoff, layer time, moduli, dose values) are assumptions made for illustration.

### Post-Processing

1. **Part removal** from the tray with a scraper or thin tool.
2. **Support removal** by water jet, manual peeling, soaking, or melting, depending on the support type.
3. **Cleaning** to remove residual support film and uncured resin, using water, mild solvents, or ultrasonic baths according to the material supplier. Some materials swell or craze in specific solvents, so verify compatibility.
4. **Optional UV post-cure** to raise conversion and stabilize properties. Many jetted materials are used as printed, so post-cure is material specific.
5. **Finishing:** sanding, polishing, clear coating, painting, or assembly. Because layers are very thin, surfaces are smooth, and lightly finished parts can look close to molded parts.

### Material Properties and Limitations

| Aspect | Typical characteristic | Notes |
| --- | --- | --- |
| Surface finish | Smooth; glossy or matte options | Finish depends on support contact |
| Feature detail | Fine; small thin features possible | Limited by drop size and support removal |
| Dimensional accuracy | Often reported on the order of 0.1–0.2 mm for small features [approximate; vendor dependent] | Verify with test artifacts |
| Strength | Moderate; some materials are brittle | Often below engineering thermoplastics |
| Heat resistance | Heat deflection temperatures often modest compared with many thermoplastics | Check datasheet and test method |
| Creep and moisture | Time-dependent deformation and some water uptake | Matters for functional or assembled parts |
| UV and aging | Possible yellowing or embrittlement over time | Light exposure and storage conditions matter |
| Anisotropy | Present but modest relative to extrusion processes | Orientation can still change properties |
| Material waste | Roller waste and support | Consider in cost |
| Biocompatibility | Some materials are rated for specific uses | Rating applies only to defined materials, procedures, and post-processing |

Standard plastics tests are commonly used to characterize these materials, including ASTM D638 or ISO 527 (tensile), ASTM D790 (flexure), ASTM D256 (Izod impact), ASTM D648 (heat deflection), and ASTM D2240 (Shore hardness). Results depend on orientation, post-cure state, and conditioning, so record these alongside the data.

### Comparison with Vat Photopolymerization

**Vat photopolymerization** is the related process in which a light source cures resin selectively in a tank (stereolithography and digital light processing are examples). Both use photopolymers, but the mechanics differ.

| Attribute | Photopolymer jetting | Vat photopolymerization |
| --- | --- | --- |
| Resin delivery | Droplets jetted where needed | Part cured in a resin bath |
| Multi-material and color | Native, voxel-level | Limited, usually single material per build |
| Supports | Jetted support material | Same-resin support structures, trimmed after |
| Resin handling | Cartridges; roller waste | Bulk vat; filtering and tank maintenance |
| Throughput | Strong for batches filling the tray | Strong for large or dense builds with fast light engines |
| Strength and material range | Narrower strength range | Wider engineering resin range |
| Surface quality | Very smooth | Very smooth with post-processing |
| Post-processing | Support removal, optional cure | Wash and mandatory post-cure usually |

### Design Guidelines

- Keep **minimum wall thickness** and feature size within the supplier's guidance. Thin walls are fragile during support removal.
- Provide **drain paths** for support in internal cavities, or specify soluble support.
- Choose **orientation** by balancing surface finish, accuracy-critical faces, support volume, and part height.
- Expect **shrinkage-related curl** on large thin flat parts, and add ribs or reduce area where possible.
- For flexible regions, use **gradual transitions** between hard and soft materials to reduce stress concentrations.
- Account for **tolerance stack-up** on mating parts, because accuracy is geometry and material dependent.
- Evaluate **long-term properties** (creep, UV, humidity) before using printed parts functionally.

### Quality Control and Calibration

- **Nozzle check patterns** to detect clogged or misfiring nozzles, and automatic purge and wipe cycles
- **Drop-weight or drop-volume checks** and waveform tuning per material
- **Bidirectional alignment calibration** for placement accuracy
- **UV irradiance measurement** using a radiometer and periodic lamp calibration, because LED output and lamp aging change dose
- **Temperature and viscosity control** of heads and reservoirs
- **Material management:** shelf life, storage temperature, light exposure, and cartridge lot tracking
- **Test artifacts and coupons** printed with jobs for dimensional and mechanical verification
- **Color profiling** with charts and a spectrophotometer where color matters

### Defects and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Missing lines or banding | Clogged or weak nozzles | Purge, wipe, replace head, nozzle compensation |
| Satellite droplets and fuzzy edges | Waveform or viscosity out of window | Retune waveform, check head temperature |
| Edge blur or rounded features | Long time to cure; excessive spreading | Shorten lamp delay, use pinning, adjust surface energy |
| Rough or wavy surface | Drop coalescence irregularity; roller marks | Adjust cure delay, planarizer settings, drop spacing |
| Tacky surface | Oxygen inhibition; low dose | Raise dose, check lamp, use gloss or support coverage |
| Delamination between layers | Under-cure of lower layers | Raise dose, reduce layer time, check material age |
| Brittle or cracked parts | Over-cure or aging | Reduce dose, limit post-cure, protect from UV and heat |
| Curl and warp | Shrinkage gradients; large flat areas | Reorient, add ribs, reduce overcure |
| Support residue or marks | Support-part interface settings | Change finish mode, improve cleaning |
| Color mismatch | Calibration drift; thickness variations | Re-profile, check lamp and pigment dispersion |
| Visible ghost offset in alternating passes | Bidirectional misregistration | Recalibrate firing delay |
| Inconsistent properties across tray | Dose or temperature non-uniformity | Map irradiance and temperature, rotate part positions |

### Safety Considerations

- **Uncured acrylate resins are skin and eye irritants and may cause sensitization** with repeated contact. Use nitrile gloves, eye protection, and avoid skin contact. Never handle resin with bare hands.
- **UV exposure** from lamps can harm eyes and skin. Keep interlocks and enclosures in place.
- **Ventilation** is required for resin vapors and cleaning solvents.
- **Waste handling:** resin waste, wiper material, and cleaning liquids should be cured or disposed of according to local hazardous waste rules.
- **Cleaning agents and photoinitiator chemistry** are subject to evolving regulatory classifications, so consult the current safety data sheet for each material.
- Behavior and hazards vary by material and jurisdiction, so follow supplier safety documentation.

### Applications and Emerging Directions

**Applications**

- **Medical and anatomical models** with multiple stiffness and color regions for surgical planning and training
- **Dental models** and aligner-related workflows
- **Concept and presentation models** with realistic color, texture, and transparency
- **Overmolded and soft-touch prototypes** using combined rigid and flexible materials
- **Jigs, fixtures, and tooling aids** for low-volume use
- **Visual and consumer product prototyping** where surface quality matters

**Emerging research directions**

- **Functional inks** such as conductive or dielectric formulations for printed electronics, with practical use still largely in research
- **Ceramic- or metal-loaded photopolymers** that are jetted and then debound and sintered
- **Shape-memory and stimuli-responsive materials** for actively changing structures
- **Machine-vision feedback** to correct drop deposition per layer [Speculation] about how widely this will be deployed in production

**Key Points**

- Photopolymer jetting deposits UV-curable resin droplets from piezoelectric heads and cures each layer within the same carriage pass.
- Jettability requires low viscosity (usually heated heads), and is screened with $Z = \sqrt{\gamma\rho a}/\eta$ and the Weber number.
- Cure follows free-radical kinetics. Cure depth ($C_d = D_p\ln(E/E_c)$) usually exceeds layer thickness, so layers receive multiple exposures.
- Timing from deposition to cure trades smoothing against resolution, and planarizing rollers set layer thickness.
- Voxel-level control enables digital materials and full color. Stiffness of mixtures lies between the Voigt and Reuss bounds and must be measured.
- Support material enables overhangs and complex geometry, and support contact determines gloss versus matte finish.
- Main limitations are strength, creep, heat resistance, and UV aging. Main hazards are skin sensitization by uncured resin and UV exposure.

**Conclusion**

Photopolymer jetting combines inkjet precision with photochemistry to build smooth, multi-material, full-color parts without powder or a resin vat. Print quality depends on a coordinated set of controls: fluid properties and head temperature, drop placement, cure dose and timing, planarization, and calibrated support strategy. These controls must be verified with measurement, since behavior varies by material, machine, and environment. The process suits visual, anatomical, and soft-touch prototypes with fine detail. It is less suited to high-load or high-temperature structural use.

**Related Topics**

- Printhead waveform design and drop formation modeling
- Photoinitiator chemistry and spectral matching to UV LED sources
- Oxygen inhibition mitigation and inert atmosphere curing
- Halftoning and voxel-level material mixing algorithms
- Color management and ICC profiling for 3D printing
- Support material chemistry and removal methods
- Shrinkage stress, distortion modeling, and compensation
- Mechanical characterization and aging of jetted photopolymers
- Biocompatibility testing and medical device workflows
- Functional and electronic inks in material jetting
- Comparison with vat photopolymerization and material extrusion
- Safety, ventilation, and waste handling for photopolymer resins