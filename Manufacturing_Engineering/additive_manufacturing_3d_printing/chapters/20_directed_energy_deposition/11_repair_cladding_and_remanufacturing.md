## Repair, Cladding and Remanufacturing


### Introduction and Scope

Directed Energy Deposition (DED) is an additive manufacturing process class in which focused thermal energy (laser, electron beam, electric arc, or plasma) melts feedstock (powder or wire) as it is deposited onto a substrate. Because DED deposits onto an existing part rather than a powder bed, it suits three closely related industrial activities:

- **Repair**: restoring locally damaged or worn regions (cracks, erosion, wear, corrosion pits, machining errors) to the original geometry and functional properties.
- **Cladding**: depositing a surface layer of a different or higher-performance material to provide wear, corrosion, heat, or erosion resistance. This is also called overlay or hardfacing.
- **Remanufacturing**: an industrial, standardized process that returns a used product (the "core") to like-new or better performance, usually with a warranty equivalent to a new product. DED repair and cladding are enabling steps inside this larger flow.

**Key Points**

- DED forms a metallurgical (fusion) bond with the substrate, unlike most thermal spray or plating processes.
- Localized, controllable heat input gives low distortion and a narrow heat-affected zone (HAZ) compared with conventional arc weld overlay. The effect depends strongly on process type, parameters, and part geometry.
- Deposition follows arbitrary 3D geometry and adapts to part-to-part variation through scanning, so each worn component can be repaired individually.
- Success depends on the whole chain: inspection, groove preparation, digital reconstruction, parameter selection, thermal management, post-processing, and qualification. The deposition step alone does not decide it.

### Terminology

| Term | Meaning in DED context |
| --- | --- |
| Repair | Restoring a locally damaged region to functional geometry and properties |
| Build-up | Restoring lost dimensions using the same or a compatible material |
| Cladding / overlay | Depositing a functional surface layer on a base material |
| Hardfacing | Overlay specifically intended for wear resistance (e.g., Co-, Fe-, Ni-based hard alloys) |
| Buttering / interlayer | Intermediate layer used to bridge incompatible materials or reduce dilution and cracking |
| Dilution | Fraction of the clad that originates from melted substrate (geometric or compositional) |
| Core | Used product returned for remanufacturing |
| Remanufacturing | Standardized industrial process returning a core to like-new or better performance |
| Reconditioning / overhaul | Restoring working order, usually without the warranty parity of remanufacturing |
| Recycling | Material recovery by remelting; the geometric and functional value of the part is lost |

"Cladding" also names unrelated processes such as roll-bonding, explosion cladding, and nuclear fuel cladding. This material covers only deposition-based surface overlay.

### Why DED Suits Repair, Cladding and Remanufacturing

**Advantages**

- Low and localized heat input, so lower distortion and a smaller HAZ than most arc overlay processes.
- Metallurgical bonding and low porosity (in well-controlled processes).
- Works on curved, non-planar, and large components, including adaptive toolpaths generated from scans.
- Material flexibility: dissimilar materials, graded interlayers, and metal matrix composites (MMCs).
- No part-specific tooling, which suits low volumes and one-off components.
- Hybrid DED-CNC machines can machine the damaged region, deposit, and finish in one setup.
- Can restore or upgrade (e.g., add a wear-resistant overlay that the original part did not have).

**Limitations**

- As-deposited surfaces are rough and wavy, so machining or grinding allowance is needed.
- The HAZ, residual stress, and possible hardness gradients must be managed.
- The part's history (fatigue damage, creep, embrittlement, unknown alloy) is not reset by repairing the visible defect.
- Narrow, deep grooves are hard to access with a nozzle (line-of-sight and standoff).
- Reflective, highly conductive materials (copper, aluminum) are challenging for 1 µm lasers.
- Qualification for safety-critical parts (rotating aerospace parts, pressure equipment) is demanding, and fatigue and fracture properties often govern acceptance.

### DED Process Variants Used in These Applications

| Process | Energy / feedstock | Typical deposition rate (illustrative) | Typical dilution (illustrative) | Typical use |
| --- | --- | --- | --- | --- |
| Laser powder DED (LP-DED, LMD, LENS) | Laser / powder | ~0.1 to several kg/h | ~1 to 10% | Precision repair, hardfacing, tip repair, graded layers |
| Extreme high-speed laser application (EHLA) | Laser / powder melted largely above the surface | Thin layers (~10 to 250 µm) at very high traverse speeds | Very low | Replacing hard chrome on rods, shafts, brake discs |
| Laser wire DED | Laser / wire | ~0.5 to a few kg/h | ~2 to 15% | Larger build-up, high material efficiency |
| Wire arc DED (WAAM; GMAW, GTAW, PAW) | Arc or plasma / wire | ~1 to 10+ kg/h | ~10 to 40% | Large worn parts, thick build-up, lower cost |
| Electron beam DED (EBAM) | Electron beam in vacuum / wire | Several kg/h | Moderate | Reactive metals (Ti), large parts, vacuum chamber required |
| Cold spray (adjacent process) | Supersonic gas / powder, solid-state | Process-dependent | No melting | Al, Cu, Ti, Mg repair without HAZ [terminology as "DED" varies] |

The values are order-of-magnitude literature ranges and vary strongly with machine, material, and parameters.

**Hardware considerations for repair cells**

- **Nozzles**: coaxial or annular multi-jet nozzles give direction-independent powder delivery. Off-axis nozzles are directional and need path planning to keep the nozzle trailing.
- **Shielding**: local shielding gas suits steels and Ni alloys. Titanium and other reactive metals need an argon-purged enclosure or a trailing shield.
- **Motion**: 3-axis gantry, 5-axis head or table, or a robot arm. Rotary axes are standard for shafts and rolls.
- **Hybrid platforms**: DED heads integrated with CNC machining allow in-situ groove preparation and finishing.
- **Sensing**: coaxial melt pool cameras, pyrometers, laser line scanners for height, and powder flow sensors.
- **Fixturing**: fixtures must allow thermal expansion and restore a repeatable datum for scan registration.
- **Portable and field systems**: used for large or immobile assets, with tighter environmental control challenges.

### Repair Workflow

```mermaid
flowchart TD
    A["Worn or damaged component"] --> B["Incoming inspection: visual, NDT, dimensional scan"]
    B --> C{"Repairable?"}
    C -- "No" --> X["Scrap or recycle"]
    C -- "Yes" --> D["Material identification and weldability assessment"]
    D --> E["Defect removal and groove machining"]
    E --> F["Clean, preheat, fixture"]
    F --> G["Scan and register to nominal CAD"]
    G --> H["Extract missing volume and plan toolpath"]
    H --> I["DED deposition with in-process monitoring"]
    I --> J["Stress relief, heat treatment, or HIP"]
    J --> K["Machining and surface finishing"]
    K --> L["Final NDT, dimensional and mechanical verification"]
    L --> M{"Meets acceptance criteria?"}
    M -- "Yes" --> N["Return to service"]
    M -- "No" --> E
```

#### 1. Damage Assessment and Material Identification

- **Visual and dimensional**: structured-light or laser scanning, coordinate measuring machine (CMM), and borescope for internal features.
- **Surface NDT**: fluorescent penetrant inspection (FPI), magnetic particle inspection (MPI), eddy current.
- **Volumetric NDT**: ultrasonic testing (including phased array), radiography, computed tomography (CT).
- **Material identification**: optical emission spectroscopy (OES) or handheld XRF, hardness testing, and records or drawings. An unknown base alloy is a major risk because filler selection and thermal procedure depend on it.
- **Condition screening**: nitrided or carburized cases, hydrogen embrittlement, creep damage, thermal fatigue crazing, and prior repairs can invalidate a repair.

#### 2. Defect Removal and Groove Geometry

The damaged volume is removed (machining, grinding, or laser ablation) until inspection confirms no indications remain, then shaped so the DED process can fill it without lack of fusion.

| Feature | Typical guideline | Rationale |
| --- | --- | --- |
| Sidewall angle | Open groove, roughly 30° to 45° per side (about 60° to 90° included) [Inference: depends on nozzle geometry and alloy] | Gives beam and powder access and avoids sidewall lack of fusion |
| Bottom shape | Radiused (U-shape) rather than sharp V | Sharp corners trap unmelted powder and promote lack of fusion |
| Crack tips | Drill stop holes or remove beyond the last indication | Prevents propagation and ensures complete removal |
| Shaft/journal repair | Machine a uniform undercut with stepped or squared ends rather than a feathered edge | Avoids thin, brittle deposit edges and gives a defined transition |
| Surface condition | Remove oxide, coatings, oil, hardened layers, and contamination | Contamination causes porosity and poor bonding |

#### 3. Digital Reconstruction

1. Scan the prepared part (point cloud or mesh).
2. Register the scan to the nominal CAD using fixture datums, fiducials, or best-fit alignment.
3. Compute the missing volume as the difference between nominal geometry and scanned geometry.
4. Add machining allowance (overbuild) and slice or generate toolpaths on the missing volume.
5. For parts where the nominal CAD is unavailable or the part has deformed in service, reverse-engineer a reference, use symmetry or mirror features, or morph the nominal to fit.

**Example**

The following is a conceptual sketch of registration and deviation analysis with Open3D (API details vary by version):

```python
import numpy as np
import open3d as o3d

nominal_mesh = o3d.io.read_triangle_mesh("nominal_part.stl")
nominal = nominal_mesh.sample_points_uniformly(number_of_points=300_000)
nominal.estimate_normals()

scan = o3d.io.read_point_cloud("worn_part_scan.ply")
scan = scan.voxel_down_sample(voxel_size=0.2)  # mm

# Coarse alignment is assumed to come from fixture datums or feature matching
init = np.eye(4)

result = o3d.pipelines.registration.registration_icp(
    scan, nominal,
    max_correspondence_distance=2.0,
    init=init,
    estimation_method=o3d.pipelines.registration.TransformationEstimationPointToPlane(),
    criteria=o3d.pipelines.registration.ICPConvergenceCriteria(max_iteration=100),
)
scan.transform(result.transformation)

# For each nominal point, distance to the nearest scanned point
dist = np.asarray(nominal.compute_point_cloud_distance(scan))

threshold = 0.3  # mm
missing_mask = dist > threshold
missing_pts = np.asarray(nominal.points)[missing_mask]

print(f"ICP fitness {result.fitness:.3f}, inlier RMSE {result.inlier_rmse:.3f} mm")
print(f"{missing_mask.sum()} of {len(dist)} nominal points deviate by more than {threshold} mm")
```

Caveats:

- Unsigned distance cannot distinguish missing material from excess material. Signed deviation needs ray casting or signed distance fields.
- Unscanned regions look like "missing" material, so scan coverage must be verified.
- Best-fit ICP is biased by the worn region itself. Constrain alignment with unworn datum surfaces.
- Scan-frame to machine-frame calibration (probing or fiducials) is a separate step and a common source of positioning error.

#### 4. Toolpath and Deposition Strategy

- **Fill order**: deposit the groove bottom first, then build up layer by layer. For deep grooves, alternate sidewall and center tracks so that sidewalls fuse.
- **Path patterns**: contour-parallel (offset), zigzag (raster), or spiral. Rotate the hatch direction between layers (e.g., 90° or 67°) to reduce directional anisotropy and anisotropic shrinkage.
- **Layer height**: set the Z-increment to the measured average layer height. If the increment is too large, standoff grows and catchment drops. If too small, standoff shrinks and heat accumulates.
- **Start/stop and corners**: ramp power and powder feed in and out. Because machine acceleration changes the energy per unit length at corners, couple laser power to velocity ($P/v$ held approximately constant) or use a corner slow-down model.
- **Overbuild allowance**: deposit proud of the final dimension (commonly on the order of 0.5 to 2 mm [Inference: depends on process and finish requirement]) to allow machining to clean material.
- **Thermal management**: control interpass temperature, use dwell time or alternating regions, and preheat where required.
- **Thin features** (e.g., blade tips or walls): single-track stacking with real-time height control, since small errors accumulate.
- **Adaptive repair**: rescan after each layer or group of layers and replan to compensate for under- or over-build.

#### 5. Post-Processing

- **Stress relief / tempering**: reduces residual stress and tempers hard martensitic zones.
- **Solution and aging** for precipitation-strengthened alloys (e.g., 17-4 PH, Ni superalloys), following alloy-specific schedules.
- **Hot isostatic pressing (HIP)**: closes internal porosity (not surface-connected pores) in critical parts, but the HIP cycle must be compatible with the base material's heat treatment.
- **Machining / grinding**: hard overlays such as Co-based and WC-containing deposits typically need grinding with diamond or CBN abrasives.
- **Surface enhancement**: shot peening, laser peening, or burnishing to induce compressive residual stress for fatigue-critical parts.

### Cladding (Surface Overlay)

#### Objectives

Cladding applies a functional surface on a cheaper or tougher base material (carbon or low-alloy steel, cast iron, or Cu alloy) to provide:

- Abrasion, erosion, galling, and sliding wear resistance
- Corrosion and oxidation resistance
- Heat resistance or thermal barrier behavior
- Restoration of a worn bearing, seal, or sealing surface

#### Cross-Section Geometry and Dilution

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" role="img" aria-label="Clad track cross-section showing clad, melted zone, heat-affected zone and substrate">
<rect width="700" height="400" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Clad Track Cross-Section and Dilution Geometry (svg_diagram)</text>
<rect x="60" y="200" width="560" height="150" fill="#d9dde3" stroke="#555555" stroke-width="1.5" />
<path d="M 190 200 Q 320 290 450 200 Z" fill="#f6e7a8" stroke="#b8a54a" stroke-width="1" stroke-dasharray="4 3" />
<path d="M 220 200 Q 320 240 420 200 Z" fill="#f4a261" stroke="#9c4f12" stroke-width="1.2" />
<path d="M 220 200 Q 320 100 420 200 Z" fill="#4a90a4" stroke="#1f4e5f" stroke-width="1.5" />
<line x1="220" y1="120" x2="420" y2="120" stroke="#222222" stroke-width="1" />
<line x1="220" y1="114" x2="220" y2="126" stroke="#222222" stroke-width="1" />
<line x1="420" y1="114" x2="420" y2="126" stroke="#222222" stroke-width="1" />
<line x1="220" y1="126" x2="220" y2="198" stroke="#888888" stroke-width="0.8" stroke-dasharray="3 3" />
<line x1="420" y1="126" x2="420" y2="198" stroke="#888888" stroke-width="0.8" stroke-dasharray="3 3" />
<text x="320" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">w (clad width)</text>
<line x1="340" y1="175" x2="465" y2="150" stroke="#222222" stroke-width="1" />
<text x="470" y="154" font-family="Arial, sans-serif" font-size="12" fill="#222222">Clad layer: area A_c, height h</text>
<line x1="330" y1="208" x2="465" y2="215" stroke="#222222" stroke-width="1" />
<text x="470" y="219" font-family="Arial, sans-serif" font-size="12" fill="#222222">Melted zone: area A_s, depth p</text>
<line x1="390" y1="222" x2="465" y2="262" stroke="#222222" stroke-width="1" />
<text x="470" y="266" font-family="Arial, sans-serif" font-size="12" fill="#222222">Heat-affected zone (HAZ)</text>
<text x="90" y="300" font-family="Arial, sans-serif" font-size="13" fill="#222222">Unaffected substrate</text>
<text x="350" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Dilution D = A_s / (A_s + A_c)</text>
</svg>

**Geometric dilution** is the fraction of the total melted cross-section that came from the substrate:

$$D = \frac{A_s}{A_s + A_c}$$

**Compositional dilution** relates the deposit composition to the clad and substrate compositions. For an element with concentration $C$:

$$C_{dep} = (1 - D)\,C_{clad} + D\,C_{sub}$$

Rearranged, $D = \frac{C_{clad} - C_{dep}}{C_{clad} - C_{sub}}$, which allows dilution to be estimated from chemical analysis of a tracer element.

Low dilution preserves the clad's intended properties, but a minimum amount of substrate melting is needed for a metallurgical bond. Too little melting causes poor fusion and delamination. Typical laser cladding targets are in the low single-digit to ~10% range, while arc-based overlay is typically higher (illustrative literature ranges).

**Mass balance for powder DED.** The deposited cross-section area is:

$$A_c = \frac{\eta_c\,\dot{m}}{\rho\,v}$$

where $\eta_c$ is the powder catchment efficiency (deposited mass divided by fed mass), $\dot{m}$ is powder mass feed rate, $\rho$ is density, and $v$ is travel speed.

**Mass balance for wire DED:**

$$A_c = \frac{A_w\,v_w}{v}$$

where $A_w$ is wire cross-sectional area and $v_w$ is wire feed speed. Wire is typically fully captured, so no catchment term is needed.

**Energy descriptors:**

$$E_l = \frac{\eta P}{v} \qquad E_s = \frac{P}{v\,d}$$

$E_l$ is net energy per unit length (with absorption $\eta$), and $E_s$ is specific energy per unit area (with spot diameter $d$). For arc processes the equivalent heat input is $\frac{\eta_a V I}{v}$.

#### Overlap and Multi-Track Surfaces

For a wide area, adjacent tracks are laid with a step-over $s$:

$$\eta_o = \frac{w - s}{w}$$

For an idealized parabolic cross-section, $A_c = \frac{2}{3} w h$. Equating the mean layer thickness $A_c/s$ to the peak height $h$ gives a flat surface when:

$$s = \frac{2}{3}\,w$$

so the ideal overlap is about 33%. This assumes each new track preserves its parabolic shape and is only a starting point. In practice, remelting of the previous track bead and surface tension modify the profile, and the optimum is found experimentally and checked by profilometry.

#### Multi-Layer Cladding and Buttering

- A single layer of an expensive alloy may be too diluted with substrate elements (e.g., Fe in a Ni-alloy corrosion overlay). A second layer re-dilutes against the first layer rather than the substrate, giving a much lower contaminant level.
- Dissimilar combinations can form brittle intermetallics or crack. A compatible interlayer (buttering) or a graded transition reduces thermal-expansion mismatch and prevents harmful phases.
- Successive layers temper previous layers, which can soften or toughen hardened martensitic deposits.

#### Common Clad Materials

| Material family | Example | Primary benefit | Typical use |
| --- | --- | --- | --- |
| Austenitic stainless | 316L | General corrosion resistance, toughness | Shafts, pump parts, chemical equipment |
| Ni-Cr-Mo | Alloy 625 | Corrosion and oxidation resistance | Boiler tubes, oil and gas valves, flanges |
| Co-based | Stellite 6, 21 | Sliding wear, galling, hot hardness | Valve seats, bearing surfaces (as-deposited Stellite 6 is roughly in the high-30s to high-40s HRC range, process-dependent) |
| Ni-Cr-B-Si self-fluxing | NiCrBSi grades | Wear and corrosion, wide hardness range | Rolls, screws, glass molds |
| Fe-based hardfacing | Fe-Cr-C | High abrasion resistance at lower cost | Mining, earthmoving, crushers |
| Tool steels | H13 | Hot hardness, die repair | Forging and casting dies |
| MMC | WC in Ni or Co matrix | Extreme abrasion resistance | Drill bits, wear plates, cutting tools |
| Copper alloys | Al-bronze, Cu-Ni | Anti-galling, antifouling, conductivity | Marine parts, bearings, mold components |
| Titanium alloys | Ti-6Al-4V, CP-Ti | Corrosion resistance, biocompatibility | Aerospace and medical repair |

Hardness and property values depend on dilution, cooling rate, and post-treatment.

#### Metal Matrix Composite Overlays

- Hard particles (WC, TiC, Cr₃C₂) are fed together with a matrix powder via a blended feed or separate hoppers.
- Challenges: carbide dissolution in the melt pool (making the matrix brittle), density-driven settling or floating, and cracking from thermal mismatch.
- Mitigation: lower specific energy, injecting carbides into the trailing region of the pool, preheating, optimizing carbide size and volume fraction, and using graded transition layers [Inference: the best strategy is material- and system-specific].

#### Cylindrical Parts (Shafts, Rolls, Rods)

For a rotating cylinder of diameter $D_s$, to maintain surface travel speed $v$:

$$N_{rpm} = \frac{60\,v}{\pi D_s}$$

The axial feed is $s \times N_{rpm}$, which gives a helical track with pitch equal to the step-over. As the diameter grows from successive layers, rotation speed should be recomputed to keep the surface speed constant.

**Example**

Pseudo-code for helical cladding of a shaft journal (controller-specific syntax omitted):

```text
; Helical cladding of a shaft journal (illustrative pseudo-code)
; Layer 1: OD 80 mm, surface speed 10 mm/s, step-over 2.27 mm
;   rotary speed = 2.39 rpm, axial feed = 5.41 mm/min
; Layer 2: OD 82.4 mm (after 1.2 mm radial build)
;   rotary speed = 2.32 rpm, axial feed = 5.25 mm/min
SHIELD_GAS ON
CARRIER_GAS ON
MOVE_TO standoff_position AXIAL=start ANGLE=0
POWDER_FEED ON RATE=20 g/min        ; allow powder to stabilize before laser on
LASER ON POWER=2000 W
HELIX ROT_RPM=2.39 AXIAL_FEED=5.41 AXIAL_END=end
LASER OFF
POWDER_FEED OFF
RETRACT_NOZZLE_RADIAL 1.2 mm        ; increase standoff for next layer
```

### Worked Example: Laser Cladding of Alloy 625 on Steel

Assumed process and measured data (illustrative values):

| Parameter | Value |
| --- | --- |
| Laser power $P$ | 2000 W |
| Travel speed $v$ | 10 mm/s |
| Spot diameter $d$ | 3 mm |
| Powder feed rate | 20 g/min |
| Catchment efficiency $\eta_c$ | 0.70 |
| Density of Alloy 625 | 8.44 g/cm³ |
| Measured clad width $w$ | 3.4 mm |
| Measured clad height $h$ | 1.2 mm |
| Substrate melt depth $p$ | 0.08 mm |
| Fe content: powder / substrate | 2 wt% / 98 wt% (assumed) |

```python
import math

# Process parameters
P = 2000.0          # laser power, W
v = 10.0            # travel speed, mm/s
d_spot = 3.0        # beam spot diameter, mm
feed = 20.0         # powder feed rate, g/min
eta_c = 0.70        # powder catchment efficiency
rho = 8.44e-3       # density, g/mm^3

# Measured bead geometry (parabolic cross-section assumed)
w, h, p = 3.4, 1.2, 0.08   # mm

E_line = P / v
E_area = P / (v * d_spot)

m_dot = feed / 60.0                  # g/s
A_pred = eta_c * m_dot / (rho * v)   # mm^2, from mass balance

A_clad = 2/3 * w * h
A_sub = 2/3 * w * p
D = A_sub / (A_sub + A_clad)

Fe_powder, Fe_sub = 2.0, 98.0
Fe_L1 = (1 - D) * Fe_powder + D * Fe_sub
Fe_L2 = (1 - D) * Fe_powder + D * Fe_L1

step = 2/3 * w
overlap = (w - step) / w
n_tracks = math.ceil((100 - w) / step) + 1
t_total = n_tracks * (100 / v)

vol = 100 * 100 * (A_clad / step)    # mm^3 for a 100 x 100 mm area
mass = vol * rho
powder = mass / eta_c
dep_rate = eta_c * feed * 60 / 1000  # kg/h

print(f"Specific energy (line)       : {E_line:.1f} J/mm")
print(f"Energy density (area)        : {E_area:.1f} J/mm^2")
print(f"Predicted clad area (mass)   : {A_pred:.2f} mm^2")
print(f"Measured clad area           : {A_clad:.2f} mm^2")
print(f"Substrate melt area          : {A_sub:.2f} mm^2")
print(f"Dilution (geometric)         : {D*100:.2f} %")
print(f"Fe in layer 1                : {Fe_L1:.1f} wt%")
print(f"Fe in layer 2                : {Fe_L2:.1f} wt%")
print(f"Step-over ({overlap*100:.1f}% overlap)    : {step:.2f} mm")
print(f"Tracks for 100 mm width      : {n_tracks}")
print(f"Deposition time (no travel)  : {t_total:.0f} s ({t_total/60:.1f} min)")
print(f"Deposit mass                 : {mass:.1f} g")
print(f"Powder consumption           : {powder:.1f} g")
print(f"Deposition rate              : {dep_rate:.2f} kg/h")
```

**Output**

```text
Specific energy (line)       : 200.0 J/mm
Energy density (area)        : 66.7 J/mm^2
Predicted clad area (mass)   : 2.76 mm^2
Measured clad area           : 2.72 mm^2
Substrate melt area          : 0.18 mm^2
Dilution (geometric)         : 6.25 %
Fe in layer 1                : 8.0 wt%
Fe in layer 2                : 2.4 wt%
Step-over (33.3% overlap)    : 2.27 mm
Tracks for 100 mm width      : 44
Deposition time (no travel)  : 440 s (7.3 min)
Deposit mass                 : 101.3 g
Powder consumption           : 144.7 g
Deposition rate              : 0.84 kg/h
```

Interpretation:

- The mass-balance prediction (2.76 mm²) and the measured parabolic area (2.72 mm²) agree within about 1.5%, which supports the assumed catchment efficiency.
- A 6.25% geometric dilution raises the first-layer Fe content to about 8 wt%, so a second layer is commonly used when the surface Fe limit is strict. Check the applicable specification for the actual limit.
- Layer 2 assumes the same dilution fraction applied against layer 1, and that the remelted portion has layer 1's composition.
- The values are for illustration. Real machines vary in absorption, catchment, and bead profile.

### Parameter Influence

| Parameter | Increase tends to | Practical note |
| --- | --- | --- |
| Laser power | Wider and deeper melt pool, higher dilution | Increase with speed to keep energy per length stable |
| Travel speed | Smaller bead, lower dilution, finer microstructure | Too fast causes lack of fusion or discontinuous tracks |
| Powder feed rate | Taller bead, lower dilution | Excess causes unmelted powder and rough surface |
| Standoff distance | Alters powder focus and spot size | Keep within the powder stream focus window |
| Beam spot size | Wider, flatter bead, lower energy density | Larger spots improve area coverage |
| Shielding / carrier gas | Affects oxidation, powder stream stability | Excess flow disturbs the melt pool |
| Step-over / overlap | Surface flatness and bead-to-bead fusion | About 30 to 50% overlap is common starting range |
| Preheat / interpass temperature | Lower cooling rate, lower cracking risk, lower residual stress | Excess may coarsen microstructure or soften the HAZ |
| Scan strategy | Alters heat accumulation, anisotropy, residual stress | Bidirectional and rotated hatches balance heat |

### Metallurgy, Thermal Behavior and Residual Stress

#### Thermal Description

For an approximate thick-plate analytical model (Rosenthal), the cooling rate at a given temperature $T$ along the weld centerline is:

$$\frac{dT}{dt} \approx -2\pi k\,\frac{(T - T_0)^2}{H_{net}}, \qquad H_{net} = \frac{\eta P}{v}$$

where $k$ is thermal conductivity and $T_0$ is the initial (preheat) temperature.

**Example**

For steel with $k = 0.03$ W/(mm·K), $\eta P / v = 80$ J/mm (0.4 absorption, 2000 W, 10 mm/s), and $T = 800$ °C:

- With $T_0 = 20$ °C: cooling rate ≈ $1.4 \times 10^3$ K/s.
- With a 300 °C preheat: cooling rate ≈ $5.9 \times 10^2$ K/s.

Preheat therefore substantially slows the cooling rate and reduces hard, crack-prone martensite formation in hardenable steels. The model assumes a point source on a semi-infinite body with constant properties, so it is an order-of-magnitude guide. Thin sections and multi-layer builds deviate from it.

#### Solidification Microstructure

- High thermal gradient $G$ and moderate solidification rate $R$ favor columnar grains that grow epitaxially from the substrate. Lower $G/R$ and higher cooling rates favor finer cells and dendrites and eventually equiaxed grains.
- Epitaxial growth is exploited in repair of directionally solidified or single-crystal components, where the repair aims to continue the crystal orientation. This demands very tight control of thermal gradient and parameters to prevent stray grains [Inference: practical success is highly system-specific].
- Rapid solidification refines carbide and intermetallic distributions, but segregation at cell boundaries can still occur.

#### Heat-Affected Zone

- In quenched and tempered steels, the HAZ may contain fresh martensite (hard, brittle) next to a softened over-tempered zone.
- In precipitation-hardened alloys, precipitates may dissolve or coarsen in the HAZ.
- Overlapping tracks and subsequent layers temper earlier deposits, producing hardness variation through the thickness.

#### Residual Stress and Distortion

A constrained upper bound for thermally induced stress is:

$$\sigma_{max} \approx E\,\alpha\,\Delta T$$

For steel ($E \approx 200$ GPa, $\alpha \approx 12 \times 10^{-6}$ K⁻¹, $\Delta T = 500$ K) this gives about 1200 MPa, which exceeds typical yield strength. Actual residual stress is therefore bounded by the local yield strength, and tensile stress at the surface of the repair is a concern for fatigue and cracking.

Mitigation: preheat and controlled interpass temperature, balanced scan strategy, lower heat input, clamping design that avoids over-constraint, peening, and stress-relief heat treatment.

#### Weldability by Alloy Class

| Alloy class | Key considerations |
| --- | --- |
| Low-carbon / low-alloy steel | Generally repairable. Thick sections may need moderate preheat |
| Medium/high-carbon and Q&T steels (e.g., 4140, 4340) | Hard martensite and cracking risk, so preheat and post-heat or tempering are usually required |
| Tool steels (e.g., H13) | Preheat (often in the 200 to 450 °C range, grade-dependent [Inference]) and tempering to prevent cracking |
| Austenitic stainless (316L) | Good weldability. Hot cracking sensitivity depends on ferrite content |
| Martensitic / PH stainless (410, 17-4 PH) | Needs controlled cooling and post-deposit heat treatment |
| Ni solid-solution (625, 825) | Good weldability, widely used as overlay and buttering |
| γ'-strengthened Ni superalloys | Strain-age and liquation cracking. High Al+Ti content alloys are especially difficult, so a ductile filler or hot-box (elevated-temperature) procedures are often used |
| Co-based hardfacing | Hard grades crack on cooling when thick, while lower-carbon grades (e.g., Stellite 21) are more crack-tolerant. Preheat helps for large parts |
| Ti-6Al-4V | Reactive. Needs inert atmosphere to avoid oxygen pickup (alpha case) |
| Aluminum alloys | Reflectivity, oxide film, hydrogen porosity, and hot cracking in 2xxx, 6xxx, 7xxx. Al-Si fillers are common |
| Copper alloys | Very high reflectivity and conductivity. Often needs high power, shorter-wavelength lasers, or arc processes |
| Cast iron | High carbon causes brittle carbide-rich zones and cracking. Ni-based buffer layers and preheat are typical |
| Magnesium alloys | Flammable powders. Cold spray is commonly preferred |

A common screening tool for steels is the IIW carbon equivalent:

$$CE_{IIW} = C + \frac{Mn}{6} + \frac{Cr + Mo + V}{5} + \frac{Ni + Cu}{15}$$

Higher values indicate greater hardenability and cold cracking susceptibility, so preheat and hydrogen control become important. Thresholds and preheat schedules are given in welding standards and should be verified for the applicable code.

### Common Defects and Mitigation

| Defect | Typical causes | Mitigation |
| --- | --- | --- |
| Lack of fusion (sidewall or bottom) | Low energy, narrow groove, steep walls, contamination | Open the groove, raise energy per length, remelt sidewalls, clean the surface |
| Porosity | Moisture or contaminated powder, gas entrapment, unstable shielding, hollow powder | Dry powder, use clean gas, verify powder quality, stabilize flow |
| Hot (solidification) cracking | Segregation, constrained joint, high impurity (S, P), wrong filler | Change filler, reduce restraint, optimize parameters |
| Cold / hydrogen cracking | Hard martensite, hydrogen, high stress | Preheat, low-hydrogen practice, post-heat and tempering |
| Strain-age / reheat cracking | γ' precipitation in superalloys during post-weld heat treatment | Use ductile filler, controlled heat treatment schedules |
| Excessive dilution | Too much power, too little powder, high travel energy | Lower power, increase speed or feed, add a second layer |
| Poor bonding / delamination | Too little substrate melting, oxide layers, contamination | Increase energy, clean surface, check substrate preparation |
| Distortion | Heat accumulation, high restraint, asymmetric deposition | Balanced scan, interpass control, low heat input, fixturing design |
| Surface roughness / waviness | Stair-stepping, partially melted powder, wide spacing | Smaller step-over, tuned catchment, planned machining allowance |
| Start/stop defects | Power and powder transients | Ramps, overlap of start/stop positions, sacrificial run-in and run-out |
| Carbide dissolution in MMCs | Excess energy and long melt pool lifetime | Lower specific energy, optimize feed geometry |
| Oxidation / alpha case | Insufficient shielding with reactive metals | Inert chamber, trailing shield, oxygen monitoring |

### Inspection and Qualification

**Non-destructive evaluation**

- FPI and MPI for surface-breaking defects, eddy current for near-surface flaws, ultrasonic testing (including phased array) for volumetric flaws, and radiography or CT for internal defects.
- Rough as-deposited surfaces can reduce NDT sensitivity, so inspect after machining where possible.
- Dimensional verification by scanning or CMM against nominal geometry.

**Destructive and laboratory tests**

- Metallography to measure dilution, HAZ extent, interface quality, and defects (specimen preparation per ASTM E3).
- Microhardness traverse across the clad, interface, HAZ, and substrate (e.g., ASTM E384).
- Tensile tests across the repaired region, bend tests for bond integrity, and fatigue tests for cyclically loaded parts. Fatigue and fracture often govern acceptance of repaired rotating or structural parts.
- Wear tests (e.g., ASTM G65 dry sand/rubber wheel abrasion) and corrosion tests (e.g., ASTM G48 pitting and crevice corrosion for stainless and Ni alloys) for functional overlays.

**Qualification approach**

- Repair and cladding procedures are typically qualified in the same spirit as welding procedures: define essential variables (material, parameters, preheat, groove geometry, post-treatment), produce test coupons or mock-up repairs, test them, and freeze the procedure.
- For regulated parts (e.g., airworthy components), repairs generally require OEM-approved or regulator-approved repair schemes.
- Record per-part data (scans, parameters, in-process monitoring, NDT results) for traceability.
- In-process monitoring (melt pool imaging, pyrometry, height scanning) supports process control and can reduce inspection burden, but does not replace qualification [Inference: acceptance of monitoring-based release varies by industry].

### Remanufacturing

```mermaid
flowchart LR
    A["Core return"] --> B["Disassembly"]
    B --> C["Cleaning"]
    C --> D["Inspection and sorting"]
    D --> E["Reuse as is"]
    D --> F["DED repair or cladding"]
    D --> G["Recycle"]
    F --> H["Machining and finishing"]
    E --> I["Reassembly"]
    H --> I
    I --> J["Testing and certification"]
    J --> K["Return to market"]
```

#### Process Stages

1. **Core acquisition**: the used product is collected. Core condition and quantity variability strongly affect economics.
2. **Disassembly**: non-destructive disassembly to preserve reusable parts.
3. **Cleaning**: removing oil, scale, coatings, and deposits.
4. **Inspection and sorting**: classifying parts as reusable, repairable (DED, machining, grinding), or scrap.
5. **Reprocessing**: DED repair of worn features, cladding of wear surfaces, and machining to final dimensions.
6. **Reassembly and testing**: functional testing equivalent to new product standards.
7. **Warranty and market return**: sale or exchange with a warranty comparable to new.

#### Economics

A simple cost model for a remanufactured component is:

$$C_{reman} = C_{core} + C_{disassembly} + C_{clean} + C_{inspect} + C_{DED} + C_{machine} + C_{test}$$

Remanufacturing is attractive when $C_{reman} < \phi\,C_{new}$, where $\phi$ is a business threshold (often cited around 0.5 to 0.7 [Inference: varies by industry and risk profile]).

Factors that favor DED-based remanufacturing:

- High-value, long-lead-time, or obsolete parts
- Parts made from expensive alloys (Ni, Co, Ti)
- Large parts with localized wear
- Opportunities to upgrade the surface (e.g., adding a wear-resistant overlay) so the remanufactured part outperforms the original

Factors that work against it:

- Variable core condition and unknown history
- Difficult-to-inspect internal damage
- Certification and liability burden
- Machining cost to remove allowance on hard overlays

#### Sustainability

Remanufacturing retains the embodied energy and geometric value of the original part, whereas recycling recovers only the material. Studies generally report substantial energy and material savings relative to new manufacturing, though magnitudes vary by product and process. A life-cycle assessment should include energy use of the DED process, powder or wire production, shielding gas, and the avoided production of a new part.

#### Design for Remanufacturing

- Design wear surfaces as replaceable or repairable features with built-in machining stock.
- Choose weldable, well-documented alloys.
- Provide scan datums and accessible repair zones.
- Maintain material and process records (digital thread) so the core's history is known at the next cycle.
- Allow non-destructive disassembly.

### Applications by Industry

| Sector | Typical components | Typical DED role |
| --- | --- | --- |
| Aerospace / gas turbines | Blade tips (squealer), blisks, casings, seals, landing gear parts | Dimensional restoration, tip repair, adaptive repair |
| Power generation | Steam turbine blades, boiler tubes, valves | Erosion shields, corrosion overlays |
| Oil and gas | Valve bodies and seats, drill components, flanges | Alloy 625 and Stellite overlay, wear and corrosion protection |
| Tooling and dies | Forging dies, injection and die-casting molds | Die repair, local hardfacing, mold insert repair |
| Rail | Rails, crossings, wheels | Wear restoration and hardfacing |
| Mining and heavy equipment | Bucket teeth, crusher rolls, wear plates | Abrasion-resistant overlays (Fe-Cr-C, WC MMC) |
| Marine | Propellers, shafts, rudder components | Build-up and antifouling or corrosion overlays |
| Automotive / machinery | Crankshafts, hydraulic rods, valve seats | Journal repair, replacement of hard chrome |
| Steel industry | Continuous casting rolls, mill rolls | Martensitic stainless or hardfacing overlays |

### Comparison with Alternative Methods

| Method | Bond type | Typical thickness | Dilution / HAZ | Notes |
| --- | --- | --- | --- | --- |
| Laser DED cladding | Metallurgical | Roughly 0.2 to a few mm per layer | Low | Precise, low distortion, good for repair |
| EHLA | Metallurgical | ~10 to 250 µm | Very low | Fast thin coatings, hard chrome alternative |
| Arc / PTA weld overlay | Metallurgical | Millimeters to centimeters | Higher | High deposition rate, cost-effective on large surfaces |
| HVOF / thermal spray | Mostly mechanical | Tens to hundreds of µm | None (no melting of substrate) | Line-of-sight, porous deposits may need sealing or fusing, limited structural repair |
| Cold spray | Solid-state, mechanical/metallurgical | Up to mm or more | No HAZ | Ductile feedstocks, post-treatment may be needed |
| Electroplating (hard chrome) | Electrochemical | ~10 to 100 µm | None | Environmental restrictions on hexavalent chromium |

### Safety and Environmental Considerations

- **Laser safety**: Class 4 lasers require interlocked enclosures, appropriate eyewear, and controlled access.
- **Powder hazards**: fine metal powders can be combustible or explosive (especially Ti, Al, Mg), and reactive powders need inert handling and approved dust-control practices.
- **Fume and respiratory exposure**: Ni, Co, and Cr-containing fumes and powders require extraction and appropriate PPE.
- **Hot work**: preheat and post-heat steps create burn and fire risks.
- **Waste handling**: used powder, contaminated filters, and machining swarf must be handled according to local regulations.

### Standards and Guidance

The following documents are commonly referenced (verify the current edition and applicability before use):

- ASTM F3187: Guide for Directed Energy Deposition of Metals
- ISO/ASTM 52900: Additive manufacturing terminology
- AWS D20.1: Fabrication of metal components using additive manufacturing
- API 20S: Additively manufactured metallic components for petroleum and natural gas industries
- DNV-ST-B203: Additive manufacturing of metallic parts
- NASA-STD-6030: Additive manufacturing requirements for spaceflight systems
- BS 8887-220 and RIC 001.1: Guidance and specifications for remanufacturing processes
- Applicable corrosion and wear test standards (e.g., ASTM G48, ASTM G65) and customer or OEM repair specifications

### Best Practices Checklist

1. Identify the base material and its condition before selecting filler or process.
2. Remove all damage and confirm removal by NDT before depositing.
3. Design an open, radiused groove with accessible sidewalls.
4. Select a filler compatible with the base metal and the service environment, and use buttering layers where needed.
5. Calibrate bead geometry (width, height, dilution) on coupons before repairing the part.
6. Control preheat, interpass temperature, and cooling for crack-sensitive materials.
7. Use a balanced scan strategy and ramped start/stop to limit distortion and defects.
8. Include machining allowance and plan post-processing (stress relief, heat treatment, HIP, grinding).
9. Use in-process monitoring and rescan between layers for adaptive repair.
10. Validate against the actual acceptance criteria, including fatigue or fracture where relevant, and keep complete records for traceability.

Behavior varies with machine, material lot, geometry, and process settings. Parameter values and ranges in this material are illustrative, and procedure-specific qualification is required before service use.

**Conclusion**

DED-based repair, cladding, and remanufacturing extend the service life of high-value components by restoring geometry and upgrading surface functionality at lower cost and material use than replacement. Reliable results depend on integrating inspection, groove design, digital reconstruction, controlled deposition (dilution, overlap, thermal management), appropriate post-processing, and rigorous qualification. When these elements are controlled, DED provides a flexible, adaptive route to return worn parts to service, and in many cases to improve on the original.

**Related Topics**

- DED melt pool monitoring and closed-loop control
- Adaptive toolpath generation from 3D scan data
- Hybrid additive-subtractive manufacturing
- Residual stress measurement and mitigation in DED
- Hot isostatic pressing and heat treatment of repaired components
- Epitaxial repair of single-crystal and directionally solidified turbine blades
- Metal matrix composite and functionally graded cladding
- Cold spray repair
- Powder reuse, catchment efficiency, and feedstock qualification
- Process qualification and certification of AM repairs
- Life-cycle assessment and economics of remanufacturing
- Digital thread and traceability for repaired components