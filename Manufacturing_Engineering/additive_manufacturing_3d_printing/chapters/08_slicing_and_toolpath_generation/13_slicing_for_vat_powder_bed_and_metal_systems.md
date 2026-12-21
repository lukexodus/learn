## Slicing for Vat, Powder Bed and Metal Systems


### Overview

Slicing for material extrusion (FDM/FFF) produces a single continuous toolpath per layer. Other additive manufacturing (AM) process families need very different data, because energy delivery, material state, and thermal behavior differ:

- **Vat photopolymerization** (SLA, DLP, LCD/MSLA, and continuous variants such as CLIP-type processes): a light source cures liquid photopolymer layer by layer. Slicers generate either 2D raster images (masks) or laser vector scan paths, plus exposure and motion parameters.
- **Powder bed fusion (PBF)** of polymers (SLS, MJF-type processes) and metals (L-PBF/SLM/DMLS, EBM): a laser or electron beam, or an inkjet agent plus an energy source, fuses selected regions of a spread powder layer. Slicers generate contour and hatch vectors (or fusing/detailing agent maps), plus beam parameters.
- **Metal systems** more broadly: L-PBF, EBM, binder jetting (print then sinter), directed energy deposition (DED), and metal material extrusion/bound-metal processes. These add heavy requirements for support and thermal-stress management, compensation of distortion and sintering shrinkage, and build preparation.

**Key Points**

- The slicer's output differs by process: raster layer images (DLP/MSLA), vector scan paths with beam parameters (SLA, L-PBF, EBM), agent-deposition bitmaps (binder jetting, MJF-type), and deposition paths (DED).
- Many industrial systems use proprietary build-file formats, so the "slicer" is often vendor software or a third-party build-preparation package rather than a G-code generator.
- Parameter names, formats, ranges, and defaults vary by machine, material, software, and version. Values below are illustrative starting points, not process guarantees.

---

### Common Pipeline

Although the outputs differ, the pipeline has shared stages.

```mermaid
flowchart TD
    A[CAD / mesh model] --> B[Repair and validate mesh]
    B --> C[Orient part and nest in build volume]
    C --> D[Generate supports / anchors if needed]
    D --> E[Apply compensation: shrinkage, distortion, beam offset]
    E --> F[Slice into layers]
    F --> G{Process type}
    G -- Vat DLP/MSLA --> H[Rasterize layer images with anti-aliasing]
    G -- Vat SLA --> I[Vector scan paths for laser]
    G -- PBF laser/electron beam --> J[Contours, hatches, strategy, scan parameters]
    G -- Binder jet / agent-based --> K[Agent bitmaps per layer]
    G -- DED --> L[Deposition paths and tool orientation]
    H --> M[Machine build file]
    I --> M
    J --> M
    K --> M
    L --> M
    M --> N[Simulate / verify, then build]
```

Shared concerns:

| Stage | Purpose |
| --- | --- |
| Mesh repair | Closed, manifold, correctly oriented meshes; slicing errors produce missing or inverted regions |
| Orientation | Affects support volume, surface finish, anisotropy, distortion, and build height |
| Nesting / packing | Maximizes volumetric utilization and, in powder systems, avoids thermal and recoater interactions |
| Layer thickness selection | Trades resolution and surface quality against build time |
| File export | Vendor formats or open exchange formats |

#### Layer Thickness and Time

For a build of height $H$ and layer thickness $t$, the number of layers is:

$$N = \left\lceil \frac{H}{t} \right\rceil$$

Total build time is approximately:

$$T_{build} \approx \sum_{k=1}^{N}\left(t_{expose,k} + t_{recoat,k}\right)$$

where the exposure and recoating (or peel/lift) terms depend on process. Because per-layer overhead often dominates in vat and powder processes, build time is often driven more by height than by the number of parts, which is why nesting many parts in a single build is standard practice.

---

### Slice Data Formats

| Format Type | Examples (non-exhaustive) | Contents |
| --- | --- | --- |
| Stacked polygon contours | CLI/SLI (Common Layer Interface), SLC | Closed contour polylines per layer, with orientation (outer vs. inner) |
| Raster layer images | PNG/bitmap stacks inside vendor archives (for example, DLP/MSLA container formats from various printer vendors) | Per-layer grayscale or binary masks |
| Vendor build files | Machine-specific proprietary containers | Geometry, parameters, job metadata |
| Open 3D manufacturing formats | 3MF (with slice extension), AMF, OpenVectorFormat (OVF) | Mesh or slice data with materials; OVF carries vector scan data including parameters |
| Multi-material / volumetric | Voxel-based or bitmap stacks | Material or agent assignment per voxel |

Format support, extensions, and licensing vary by tool and version. Check documentation for your machine and software.

---

### Vat Photopolymerization Slicing

#### Process Principle

A photopolymer resin cures where light of an appropriate wavelength delivers sufficient energy. Cure depth follows the Jacobs working-curve model:

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

where $C_d$ is the cure depth, $D_p$ is the resin's penetration depth, $E$ is the exposure (energy per unit area, $E = I \cdot t_{exp}$ for irradiance $I$ and exposure time $t_{exp}$), and $E_c$ is the critical exposure for gelation. Resin-specific values of $D_p$ and $E_c$ are determined empirically, and results depend on light-source spectrum, resin formulation, pigment, and temperature [Inference: the model is a standard approximation, not exact for all resins].

Solving for the exposure time needed to reach a target cure depth:

$$t_{exp} = \frac{E_c}{I}\, \exp\left(\frac{C_d}{D_p}\right)$$

**Example**

Suppose $D_p = 0.10\,\text{mm}$, $E_c = 8\,\text{mJ/cm}^2$, irradiance $I = 3\,\text{mW/cm}^2$, and a target cure depth $C_d = 0.15\,\text{mm}$ (layer thickness $0.05\,\text{mm}$ plus overcure for adhesion to the previous layer):

$$t_{exp} = \frac{8}{3}\exp(1.5) \approx 2.67 \times 4.48 \approx 11.9\,\text{s}$$

Real machines use calibrated exposure values from resin profiles, with the model serving as a guide to how exposure scales.

**Cure width (for laser/vector processes)** follows a similar relation based on the Gaussian beam profile:

$$L_w = B \sqrt{\frac{C_d}{2 D_p}}$$

where $B$ is the $1/e^2$ beam diameter at the resin surface [Inference: simplified relation for a Gaussian beam].

#### Slicing for DLP and LCD/MSLA

In mask-projection systems, the slicer rasterizes each layer's cross-section into an image displayed on the projector or LCD, so the slicer's output is an image stack.

**Pixel resolution.** The XY resolution is set by the pixel pitch on the build plane:

$$p = \frac{W_{build}}{N_{px}}$$

where $W_{build}$ is the projected width and $N_{px}$ the pixel count along that axis. For example, a $192\,\text{mm}$ wide projection over $5760$ pixels gives $p \approx 33.3\,\mu\text{m}$.

**Anti-aliasing.** Edges that fall between pixels are rendered with grayscale values. Partial exposure of boundary pixels approximates sub-pixel edge positioning and reduces stair-stepping on XY contours. Some slicers use supersampling (rendering at a higher resolution and downsampling) and expose the number of grey levels or blur radius.

**Key slicing parameters.**

| Parameter | Role |
| --- | --- |
| Layer height | Typically in the range of a few tens of micrometers up to around 100 µm for common hobby and professional systems [Inference: varies] |
| Normal exposure time | Exposure for standard layers |
| Bottom (burn-in) layers and bottom exposure | Several initial layers receive much longer exposure to adhere to the build plate |
| Transition layers | Gradual reduction from bottom to normal exposure to avoid an abrupt step |
| Lift height and lift speed | Peel the cured layer from the FEP/film or vat window; slow, controlled lifting reduces peel force |
| Retract speed and rest/wait times | Allow resin to flow back and settle before the next exposure |
| Anti-aliasing level | Edge smoothness vs. file size and slicing time |
| Light-off delay | Wait time between motion and exposure to reduce vibration artifacts |
| XY compensation (dimensional offset) | Shrinks or expands contours to correct for light bleed or over-curing |
| Elephant-foot compensation | Reduces bottom-layer spread caused by long exposures |

**Example (illustrative profile excerpt, not tied to a specific machine)**

```ini
layer_height = 0.05
normal_exposure_s = 2.5
bottom_layer_count = 5
bottom_exposure_s = 30
transition_layer_count = 5
lift_height_mm = 6
lift_speed_mm_min = 60
retract_speed_mm_min = 120
light_off_delay_s = 1
anti_aliasing = 4
```

These values are placeholders. Always start from the resin manufacturer's profile for your printer and perform exposure calibration prints.

#### Peel Force, Cross-Section, and Orientation

When a layer separates from the film or window, the peel force scales roughly with the cross-sectional area being separated and with how fast it is lifted. A common planning rule is to avoid large, flat, horizontal cross-sections in a single layer by tilting the part:

- Tilt the part (often about 15°–45°) so each layer's cross-section is smaller and peel is progressive [Inference: typical practice, depends on resin and film].
- Avoid large flat faces parallel to the build plate, where suction forces build.
- Add drain holes or vents to hollow parts to prevent suction cups and trapped uncured resin.

Cross-sectional area per layer $A_k$ can be extracted from the slice data to estimate peel loading:

$$F_{peel,k} \propto A_k \cdot f(v_{lift})$$

where $f(v_{lift})$ is a monotonically increasing function of lift speed [Inference: no universal formula].

#### Slicing for Laser SLA

In laser stereolithography, the laser scans the resin surface along vectors, so the slicer produces contour and fill paths (similar in concept to PBF).

- **Border (contour) vectors** trace the cross-section outline, often scanned at lower speed for edge fidelity.
- **Hatch (fill) vectors** fill the interior with parallel lines at a set spacing, often alternating the angle between layers.
- **Beam compensation** offsets the border path inward by roughly half the cure line width so that the final dimension matches the CAD:

$$d_{offset} \approx \frac{L_w}{2}$$

- **Laser power and scan speed** determine exposure along the path:

$$E_{line} = \frac{P}{v \cdot L_w}$$

for power $P$, scan speed $v$, and line width $L_w$ (the energy delivered per unit area along the scan line, in a simplified uniform-beam picture).

- **Hatch spacing** is chosen relative to the cure width so adjacent lines overlap:

$$h_s < L_w$$

- **Green strength and post-cure**: parts are often deliberately under-cured during the build and reach final properties in a UV/thermal post-cure. Cure compensation settings therefore reflect post-cure shrinkage.

#### Supports for Vat Processes

Parts are attached to the build plate (or, in bottom-up systems, hang from it) via supports. Hanging parts are subject to peel forces, so supports must hold against pull-off.

| Support Parameter | Notes |
| --- | --- |
| Contact point diameter | Small tips ease removal but reduce holding strength |
| Support density / spacing | Increase for heavy or large-area regions |
| Support thickness and base raft | Raft spreads load over the build plate and compensates for plate irregularities |
| Island detection | The first layer of a newly appearing local minimum has no support below it, so supports are required at each local low point |
| Angle and orientation | Surface orientation determines which faces need supports and the visible marks left behind |

**Island (local minimum) detection.** A region of layer $k$ that has no overlap with layer $k-1$ is an island:

$$I_k = P_k \setminus P_{k-1}$$

where $P_k$ is the layer-$k$ polygon set. Each island needs at least one support point at its lowest level.

#### Special Cases and Variants

- **Continuous (film-oxygen-inhibited) processes**: continuous projection through an oxygen-permeable window maintains a dead zone that prevents sticking, so layers are effectively replaced by a continuous gray-scale image sequence and speed-based control [Inference: details differ among vendors].
- **Multi-material or voxel-based vat systems**: slicing assigns material or exposure by voxel, requiring volumetric data rather than contours.
- **Grayscale exposure**: modulating pixel intensity to control cure depth or shape voxels (used in some research and commercial implementations).
- **Hollowing and escape holes**: reduce resin use and internal stress; holes must be placed so resin and cleaning fluid can drain.

#### Common Vat Slicing Failures

| Symptom | Likely Cause | Adjustment |
| --- | --- | --- |
| Part detaches from the build plate | Insufficient bottom exposure or poor first-layer adhesion | Increase bottom exposure or burn-in layers; check plate leveling |
| Layer delamination or splitting | Excessive peel force; too-short exposure | Reduce lift speed; add rest time; tilt part; increase exposure |
| Rough or blobby features, loss of fine detail | Overexposure and light bleed | Reduce exposure; apply XY compensation |
| Missing small features | Underexposure; features below the effective resolution | Increase exposure for small features; thicken design |
| Suction cups and blown-out layers | Trapped air or resin in cavities | Add vent holes; reorient |
| Failed supports | Contact tips too small; peel loads too high | Increase contact diameter and density |
| Dimensional errors | Resin shrinkage, over/underexposure | Calibrate with test models; apply compensation |

---

### Powder Bed Fusion Slicing

#### Process Principle

A recoater spreads a thin powder layer; a laser or electron beam (or agent plus lamp) selectively fuses the cross-section; the platform lowers; the cycle repeats. Fusing powder requires controlled energy input and thermal management, so the slicer must output not just geometry but a scan strategy and parameters per region.

#### Volumetric Energy Density

A widely used summary metric for laser PBF process windows is the volumetric energy density:

$$E_v = \frac{P}{v \cdot h_s \cdot t}$$

where $P$ is laser power, $v$ is scan speed, $h_s$ is hatch spacing, and $t$ is layer thickness. The same $E_v$ can be produced by different parameter combinations that give different results, so $E_v$ is a rough guide rather than a complete process descriptor [Inference: widely noted limitation in the literature].

**Example**

For $P = 200\,\text{W}$, $v = 1000\,\text{mm/s}$, $h_s = 0.10\,\text{mm}$, $t = 0.03\,\text{mm}$:

$$E_v = \frac{200}{1000 \times 0.10 \times 0.03} = \frac{200}{3.0} \approx 66.7\,\text{J/mm}^3$$

Typical process windows vary widely by alloy and machine, so values must come from qualified parameter sets.

Low $E_v$ tends to cause lack of fusion porosity; excessive $E_v$ tends to cause keyholing porosity, spatter, and overheating [Inference: general trends; specific boundaries are material and machine dependent].

#### Scan Strategy Elements

| Element | Description |
| --- | --- |
| Contour (border) scans | Trace outer and inner boundaries, often with separate power/speed for surface quality and dimensional accuracy |
| Hatch (infill) scans | Parallel vectors filling the interior |
| Up-skin / down-skin | Regions near upward or downward facing surfaces, given different parameters because heat conduction conditions differ (powder below down-skin conducts heat poorly) |
| In-skin (core) | Bulk interior region with standard parameters |
| Hatch rotation | Angle of hatch lines rotates between layers (for example, by about 67° per layer is a commonly cited choice) to avoid directional anisotropy and defect stacking |
| Stripe / island / chessboard strategy | Divides each layer into stripes or square islands scanned in sequence to limit residual stress and heat accumulation |
| Scan order and direction | Alternating or randomized vector direction and order reduce thermal accumulation and spatter interference with the beam path |
| Border-hatch overlap | Controls bonding between contour and hatch regions |

**Hatch rotation.** With a rotation increment $\Delta\phi$ per layer, the hatch angle for layer $k$ is:

$$\phi_k = \phi_0 + k\,\Delta\phi \pmod{180^\circ}$$

An increment such as $67^\circ$ (not a divisor of $180^\circ$) avoids repeating the same angle for many layers.

**Island strategy.** The layer is divided into square islands of side $L_i$ (often a few millimeters), and islands are scanned in a pseudo-random order, with the hatch angle in each island rotated. This limits the length of any single continuous scan vector and distributes thermal load [Inference: effect on residual stress depends on geometry and material].

#### Beam Compensation

The fused track has finite width, so the slicer offsets the scan path inward from the nominal contour:

$$d_{offset} \approx \frac{w_{melt}}{2}$$

where $w_{melt}$ is the effective melt-pool width. Vendor software typically exposes this as a "beam offset" or "beam compensation" setting that is calibrated against measured test coupons.

#### Layer Thickness and Powder

Metal PBF layer thicknesses commonly fall in the tens of micrometers (for example, around 20–60 µm for many laser systems), with larger values in some systems, and polymer systems typically use around 100 µm [Inference: ranges vary by machine and material]. Powder particle size distribution limits the achievable thickness because the layer must be several particle diameters thick for reliable spreading.

#### Parameter Sets and Material Libraries

Production machines ship with qualified parameter sets for specific alloy/machine/layer-thickness combinations. Changing parameters outside those sets typically requires re-qualification, because mechanical properties, density, and surface finish depend on them. Many build-prep tools allow different parameter sets per region (core, up-skin, down-skin, contours, thin walls, support structures).

**Example (conceptual parameter-set structure)**

```yaml
material: example_alloy
layer_thickness_um: 40
regions:
  core:
    power_W: 280
    speed_mm_s: 960
    hatch_um: 110
  upskin:
    power_W: 200
    speed_mm_s: 1100
    hatch_um: 90
  downskin:
    power_W: 150
    speed_mm_s: 1200
    hatch_um: 90
  contour:
    power_W: 130
    speed_mm_s: 700
scan:
  stripe_width_mm: 10
  rotation_deg: 67
```

This structure is illustrative only. Real parameters are material- and machine-specific and are not transferable.

#### Polymer PBF (SLS and MJF-Type)

- **SLS (laser sintering)** uses a CO2 or similar laser to sinter powder (commonly PA12 and similar). Parts are supported by surrounding powder, so supports are generally unnecessary, and the slicer is mostly concerned with nesting, packing density, and scan parameters.
- **Agent-based processes (multi-jet fusion-type)** deposit fusing and detailing agents by inkjet and use a lamp to fuse. The slicer generates agent bitmaps per layer, and can vary contone (grayscale) levels to control local fusing, thermal behavior, and part color or properties [Inference: capabilities vary by vendor].
- **Thermal considerations**: powder bed temperature management is crucial, and packing density and part spacing affect heat distribution and powder refresh behavior.

**Packing density.** The build's packing fraction is:

$$\eta = \frac{\sum_i V_i}{V_{build}}$$

where $V_i$ are part volumes and $V_{build}$ is the build volume. Many polymer PBF systems have recommended packing density ranges to control thermal load and powder aging.

---

### Metal Additive Manufacturing Systems

#### Why Metal Is Different

Metal AM involves steep thermal gradients, rapid solidification, and high residual stresses. Consequences for slicing and build preparation:

- **Supports serve a thermal role** as well as a mechanical role: they conduct heat away from downward-facing surfaces and anchor the part against distortion.
- **Residual stress** causes warping, cracking, and recoater collisions.
- **Distortion compensation** often requires pre-deforming the CAD geometry based on simulation or measured results.
- **Post-processing** (stress relief, support removal, heat treatment, HIP, machining) is usually mandatory and affects design.

#### Orientation for Metal L-PBF

| Consideration | Effect |
| --- | --- |
| Overhang angle | Surfaces below a critical angle from the horizontal need supports; a rule of thumb of about 45° is common for many alloys, but it varies with material, layer thickness, and parameters [Inference] |
| Support volume and removal access | Orientation determines how much support is needed and whether it can be reached for removal |
| Recoater direction | Thin walls and tall features oriented perpendicular to the recoater travel see larger blade loads; orienting features at an angle to the recoater direction softens contact |
| Surface quality | Down-facing and up-facing surfaces have different roughness; critical surfaces may be oriented to be vertical or machined later |
| Build height | Affects time (layer count) and thermal accumulation |
| Anisotropy | Mechanical properties differ along the build direction versus in-plane |
| Residual stress | Large flat cross-sections and abrupt changes in cross-section increase stress concentration |
| Gas flow | Laser PBF systems use a shielding gas flow across the bed; shadowing of parts upstream can lead to spatter deposition on downstream parts |

#### Support Generation for Metal

| Support Type | Description |
| --- | --- |
| Block / solid supports with perforation | Thin walls forming a tooth-like or grid structure, designed to be broken or cut away |
| Lattice / cone / tree supports | Reduced volume; lower stiffness and heat conduction; used for lightly loaded overhangs |
| Contour / wall supports | Thin walls tracing a feature outline |
| Teeth / interface layer | Small-area connection between support and part to ease removal |
| Anchor supports to the build plate | Resist upward curl and distortion |
| Thermal supports | Prioritize heat conduction path from the part to the plate |
| Gusset or web supports on thin walls | Prevent blade deflection |

Support design involves a tradeoff between holding strength (resisting thermal contraction forces) and removability. Support parameters usually include teeth height, tip size, spacing, wall thickness, and perforation pattern, and supports are given their own fast, low-energy scan parameters.

**Overhang criterion.** A facet with normal $\mathbf{n}$ and build direction $\mathbf{d}$ (pointing up) requires support when its downward-facing inclination from horizontal $\theta$ is below a critical angle $\theta_c$:

$$\theta = \arcsin(-\mathbf{n}\cdot\mathbf{d}) < \theta_c$$

for downward-facing facets ($\mathbf{n}\cdot\mathbf{d} < 0$). The critical angle depends on material, layer thickness, and parameters, and is determined empirically [Inference].

#### Distortion and Compensation

Residual stress arises from thermal contraction of heated material constrained by cooler material beneath. Pre-compensation methods:

1. **Simulation-driven compensation**: a fast thermo-mechanical simulation (for example, an inherent-strain approach) predicts distortion $\mathbf{u}(\mathbf{x})$ and the slicer pre-deforms the geometry by $-\mathbf{u}(\mathbf{x})$:

$$\mathbf{x}_{comp} = \mathbf{x}_{nom} - \alpha\,\mathbf{u}(\mathbf{x}_{nom})$$

where $\alpha \le 1$ is a damping factor that stabilizes iterative compensation. The process is often repeated until the predicted deviation is within tolerance.

2. **Empirical compensation**: scale factors or offsets derived from measured test builds (anisotropic scaling for X, Y, Z).

3. **Support and scan-strategy modification**: stronger anchoring and stripe/island strategies to limit stress.

Inherent-strain simulation is an approximation, so predicted accuracy depends on calibration against experiments [Inference].

#### Electron Beam Melting (EBM)

- Operates in vacuum with a heated powder bed, often at several hundred degrees Celsius or more, giving lower residual stress than laser PBF [Inference: exact temperatures are material-dependent].
- The powder is typically pre-sintered by a defocused beam scan before melting, so the powder holds its shape, which changes support requirements and the scan strategy.
- Beam control is electromagnetic rather than mechanical, enabling very fast beam deflection and multi-spot or "spot melt" strategies.
- Build preparation software emits beam theme parameters per region (preheat, melt, contour).

#### Binder Jetting and Sinter-Based Metal

In binder jetting, a printhead deposits binder onto a powder bed. The "green" part is cured, depowdered, then sintered in a furnace, undergoing significant shrinkage.

- **Sintering shrinkage compensation**: the slicer or pre-processor scales the model by an anisotropic factor:

$$S_i = \frac{L_{green,i}}{L_{final,i}}, \qquad i \in \{x, y, z\}$$

so the printed size is $S_i$ times the target. Shrinkage is typically on the order of ten to twenty percent linear for many sintered metals but varies by material and process [Inference], and it is often anisotropic because of powder packing and gravity effects during sintering.

- **Sinter support and setters**: parts may need ceramic setters or designed-in supports to prevent sag and distortion during sintering.
- **Slicing output**: layer bitmaps defining binder deposition, along with saturation (binder volume) settings.
- **Orientation and nesting**: affect shrinkage uniformity and depowdering ease.

#### Bound-Metal and Metal Material Extrusion

Systems that extrude metal-filled polymer filament or rods follow slicing similar to FDM, with additional steps:

- Apply an oversize scale to compensate for sintering shrinkage.
- Print with a debinding-compatible shell and infill pattern (supports and walls designed to allow binder removal).
- Generate ceramic-interface or raft layers to ease support removal and prevent sticking during sintering.

Parameters and software are vendor-specific.

#### Directed Energy Deposition (DED)

DED feeds powder or wire into a melt pool created by a laser, electron beam, or arc, and the deposition head follows a toolpath.

- **Toolpaths** resemble FDM or CNC toolpaths: contours and fills generated in layers (planar or nonplanar), with multi-axis orientation in many systems.
- **Process parameters** per path: power, travel speed, feed rate, shielding gas, and dwell or interpass temperature control.
- **Layer height and bead width** are set by the deposition process, and are much larger than in PBF (often on the order of a millimeter or more) [Inference].
- **Wire-arc and arc-based variants** use a welding torch, with path planning akin to robotic welding.
- **Slicing considerations**: bead overlap, start/stop transitions, thermal accumulation, interpass temperature, and, for multi-axis systems, orientation and collision avoidance.
- **Hybrid systems** combine DED with machining, so the toolpath generator must integrate additive passes and subtractive finishing.

---

### Layer-Wise Data and Parameter Control

#### Region-Based Parameter Assignment

Modern build-prep software supports assigning parameters to geometric regions identified by analysis:

| Region | Typical Parameter Treatment |
| --- | --- |
| Core | Highest throughput parameters |
| Up-skin | Lower energy for surface quality |
| Down-skin | Reduced energy to avoid overheating and dross formation on powder-supported surfaces |
| Thin walls | Dedicated parameters or single-track strategy |
| Small cross-sections | Reduced scan speed or added dwell to manage heat accumulation, similar to minimum-layer-time logic in FDM |
| Supports | Fast, low-density scanning |
| Contours | Dedicated power and speed for dimensional accuracy |

**Thin walls.** Walls thinner than about one or two melt-track widths cannot be hatched in the usual way, so the slicer uses a single contour track or a dedicated wall strategy. The minimum reliably printable wall thickness depends on the process and material [Inference].

#### Thermal Management in Small Layers

Layers with little melted area return to the same location quickly, similar to the short-layer-time problem in extrusion. Some systems insert dwell, reorder scanning among parts, or adjust power to limit overheating of tall thin features [Inference: strategies vary by vendor].

#### Multi-Laser Systems

Systems with several lasers divide the layer into zones. The slicer must:

- Partition regions among lasers, with overlap zones where two lasers' fields meet.
- Balance load so lasers finish at similar times.
- Manage gas flow direction relative to scanning order, to avoid spatter interference.
- Stitch parameters in overlap regions to avoid visible seams or defects.

---

### Simulation and Verification

| Check | Purpose |
| --- | --- |
| Layer preview and scan path viewer | Confirm geometry, contours, hatch, and parameter assignment |
| Support analysis | Verify overhang coverage and island support |
| Recoater collision analysis | Check for features that may protrude above the powder bed and strike the recoater |
| Thermo-mechanical simulation | Predict distortion, residual stress, and potential failures before printing |
| Build-time and powder estimation | Plan throughput and consumables |
| Peel-force or area-per-layer analysis (vat) | Identify layers with large cross-sections |
| Sintering simulation (binder jet / bound metal) | Predict sag and distortion during sinter |

---

### Quality Considerations

- **Porosity**: governed by energy input, scan strategy, powder quality, and gas flow. Lack-of-fusion and keyhole defects appear at the extremes of the process window [Inference: boundaries are material dependent].
- **Surface roughness**: affected by layer thickness, contour parameters, powder size, and surface orientation.
- **Dimensional accuracy**: depends on beam compensation, shrinkage and distortion compensation, and machine calibration.
- **Microstructure and anisotropy**: depend on scan strategy, thermal history, and build orientation.
- **Traceability**: regulated industries (aerospace, medical) require documented parameter sets, build logs, and process qualification. Changes to slicing parameters or software versions may need re-qualification.

---

### Comparison with Extrusion Slicing

| Aspect | FDM/FFF | Vat (DLP/MSLA) | Vat (Laser SLA) | Powder Bed (Laser) | Binder Jet |
| --- | --- | --- | --- | --- | --- |
| Slicer output | G-code toolpaths | Raster image stack | Vector scan paths | Vector scan paths and parameters | Binder bitmaps |
| Typical layer thickness | ~0.05–0.4 mm | ~0.025–0.1 mm | ~0.025–0.15 mm | ~0.02–0.1 mm (metal lower) | ~0.05–0.1 mm [Inference] |
| Supports | Often needed for overhangs | Needed for hanging features | Needed | Metal: yes; polymer: usually no | Powder supports green part; sinter support may be needed |
| Key defect drivers | Cooling, flow, adhesion | Peel force, exposure | Exposure, recoating | Energy density, residual stress | Sintering shrinkage |
| Post-processing | Support removal | Wash and post-cure | Wash and post-cure | Depowder, stress relief, support removal, heat treat | Depowder, debind, sinter |

Ranges are indicative and vary with machine and material.

---

### Common Pitfalls

- Reusing FDM-style orientation logic for vat and powder processes, where peel forces, thermal stress, and recoater interaction dominate.
- Placing large flat cross-sections parallel to the build plate in vat systems without tilting.
- Forgetting vent or drain holes in hollowed vat parts.
- Using default exposure profiles with a resin or printer they were not calibrated for.
- Modifying qualified metal parameters without re-qualification.
- Orienting thin features perpendicular to the recoater travel in metal PBF.
- Neglecting support removal access and post-machining allowance in metal parts.
- Applying isotropic shrinkage scaling to binder-jet or sintered parts that shrink anisotropically.
- Omitting thermal simulation for large or complex metal parts, then discovering distortion or recoater crashes during the build.
- Over-nesting parts so gas flow, thermal load, or powder removal is compromised.

---

### Conclusion

Slicing for vat photopolymerization, powder bed fusion, and metal systems goes beyond cutting a model into layers. The slicer or build-preparation tool must translate geometry into process-specific data: exposure images and peel-aware motion for vat systems, scan vectors with region-dependent beam parameters for powder bed fusion, agent bitmaps and shrinkage compensation for binder jetting, and deposition paths for directed energy deposition. In metal systems, thermal behavior drives orientation, support design, scan strategy, and distortion compensation. Reliable results depend on starting from qualified or manufacturer-supplied parameter sets, calibrating with test builds, simulating before printing, and treating orientation, supports, and compensation as parts of a single process-design problem.

**Related Topics**

- Photopolymer resin chemistry and exposure calibration
- Support structure design and removal for metal parts
- Scan strategy optimization and residual stress control
- Inherent-strain and thermo-mechanical simulation for AM
- Powder characterization, recoating, and powder reuse
- Binder jetting depowdering, debinding, and sintering cycles
- Directed energy deposition path planning and multi-axis control
- Build file formats and open standards (3MF, OVF, CLI)
- Process qualification and traceability for regulated industries
- Post-processing: wash/cure, stress relief, HIP, machining, and surface finishing