## Thin Walls, Small Features and Contour Optimization


### Overview

In metal Powder Bed Fusion (PBF), a laser or electron beam melts thin powder layers, typically 20–100 µm thick, track by track. The smallest geometry that can be produced reliably is limited by the beam spot size, the melt-pool width, the powder particle size, and the thermal and mechanical behavior of slender structures during the build. Thin walls, small holes, pins, fine lattice struts, and sharp corners sit close to these limits, so they are where dimensional accuracy, surface quality, and defect rates are most sensitive to parameter choices.

Key terms used in this reference:

- **Thin wall**: a wall whose thickness is only a few melt-pool widths or less. It is often scanned by contour passes alone, with no interior hatch (infill).
- **Small feature**: a pin, hole, slot, rib, strut, or corner whose size approaches the beam spot diameter or the melt-pool width.
- **Contour (border)**: a scan vector that follows the part boundary in each layer. It sets dimensional accuracy and the surface finish of vertical walls.
- **Hatch (infill)**: the parallel scan vectors that fill the interior of a layer cross-section.
- **Beam offset (beam compensation)**: a lateral shift of the contour path, inward from the nominal boundary, so that the melt pool's outer edge lands on the nominal dimension and not beyond it.
- **Melt-pool width $w$**: the width of the solidified track, which is typically larger than the nominal laser spot diameter.

Each of these features interacts with the same basic problem: the heat input of a track is large relative to the volume of the feature, so the feature heats up, overgrows, or distorts.

**Key Points**

- Minimum feature size is bounded below by melt-pool width, powder size, and spot size, and in practice by thermal accumulation and distortion in slender geometry.
- Contour scans define dimensional accuracy and vertical-wall roughness, and their parameters are tuned separately from the hatch (core) parameters.
- Beam offset compensation is required so the as-built boundary lands on the nominal dimension. Its value depends on melt-pool width and is calibrated empirically.
- Small features tend to be oversized (external) or undersized (holes, slots) because of adhered particles and melt-pool overgrowth, so compensation differs between external and internal boundaries.
- Thin walls are limited by recoater loads, thermal accumulation, and bending under residual stress, and need a minimum thickness validated per alloy and orientation.
- Numerical values in this reference are indicative starting points. Qualify them on the target machine, alloy, powder lot, and layer thickness.

### Physical Basis

#### Melt-Pool Width and Feature Resolution

The melt-pool width $w$ exceeds the laser spot diameter $d_s$ because heat conducts laterally in the substrate and powder. A simple conduction-mode scaling is:

$$w \approx d_s + 2\,\ell_{th}$$

where $\ell_{th}$ is an effective lateral heat-affected distance that grows with energy input and decreases with scan speed. Typical $w$ values in L-PBF are on the order of 80–200 µm for standard systems, with spot diameters of about 60–100 µm. This is an approximate relationship. The actual width depends on power, speed, absorptivity, material, and melt mode (conduction versus keyhole).

A wall built from a single track has a thickness close to $w$. A wall built from $n$ overlapping tracks with hatch spacing $h$ has an approximate thickness:

$$T_{wall}\approx w+(n-1)\,h$$

Because $w$ is typically larger than the spot diameter, the minimum reliably printable wall is generally on the order of one to two melt-pool widths, which is commonly a few tenths of a millimetre in standard L-PBF, and lower on fine-spot or micro-L-PBF systems [machine and alloy dependent].

**Example**

Compute the wall thickness produced by a given number of overlapping tracks and the hatch overlap, for an assumed melt-pool width and hatch spacing.

```python
w = 0.130   # assumed melt-pool width, mm
h = 0.090   # hatch spacing, mm

print("tracks  wall_thickness_mm  overlap_percent")
for n in range(1, 6):
    T = w + (n - 1) * h
    overlap = 100 * (w - h) / w if n > 1 else 0.0
    print(f"{n:6d}  {T:17.3f}  {overlap:15.1f}")
```

**Output**

```text
tracks  wall_thickness_mm  overlap_percent
     1              0.130              0.0
     2              0.220             30.8
     3              0.310             30.8
     4              0.400             30.8
     5              0.490             30.8
```

The wall thickness increases in steps of $h$ per added track, so a wall's thickness is quantized by the scan pattern. Walls whose nominal thickness falls between steps can be built with inconsistent track counts, which produces thickness variation. Software that fills the gap with an adaptive hatch or a gap-fill pass reduces this effect.

#### Thermal Accumulation in Small Cross-Sections

A thin or small cross-section has little solid volume to conduct heat down toward the baseplate. Successive layers add heat faster than it leaves, so the local temperature rises. Consequences include:

1. Larger melt pools, increased adhered particles, and rougher surfaces.
2. Overheating of pins and slender columns, which can bulge or distort.
3. Reduced cooling rates, which coarsen the microstructure locally [alloy dependent].
4. Increased risk of balling and spatter at very short scan vectors.

The ratio of heat input to conductive capacity can be screened by the **cross-section area per layer** $A_c$ and the layer time $t_{layer}$. A small $A_c$ with a short $t_{layer}$ (because the layer has few features to scan) gives little time for cooling between layers. Many build-preparation tools add **inter-layer dwell** or interleave small features with other parts so that each slender feature has cooling time. This is a machine- and software-specific technique.

#### Mechanical Behavior of Slender Features

Thin walls and pins are loaded during the build by recoater contact and by residual stress. For a vertical wall of height $H$ and thickness $T$ acting as a cantilever from the baseplate or from supports, a recoater force $F_r$ at height $H$ produces a bending stress at the base:

$$\sigma_b=\frac{6\,F_r\,H}{L\,T^{2}}$$

where $L$ is the wall length along the recoater-normal direction (the dimension over which the load is carried). The stress rises with the square of slenderness, and it shows why tall, thin walls oriented across the recoater path are the most vulnerable. This is an idealized elastic cantilever estimate that ignores the as-built strength of porous or partially fused thin walls, residual stress, and powder cushioning, so use it for scaling only.

Slender-feature distortion also follows from asymmetric residual stress through the thickness, which bends thin walls toward or away from the scanned side [behavior varies by scan strategy].

### Contour Scanning

#### Role of the Contour

The contour pass is a dedicated boundary scan. It serves three functions:

1. **Dimensional control**: it fixes the edge location, with the beam offset aligning the solidified boundary to the nominal CAD edge.
2. **Surface finish**: it melts a smooth, continuous boundary, which lowers side-wall roughness compared with letting hatch tracks end at the boundary.
3. **Edge densification**: it closes porosity at the interface between hatch tracks and the boundary.

Contour parameters (power, speed, focus, number of passes, offset) are normally different from core parameters. They usually use lower energy per unit length to limit melt-pool overgrowth at the edge, which gives a narrower track and a better-defined boundary [a general tendency; the direction of each parameter depends on alloy and machine].

#### Contour Variables

| Variable | Typical role | Effect |
| --- | --- | --- |
| Power $P_c$ | Sets melt-pool size at the edge | Higher power widens the pool and roughens the surface; too low causes lack of fusion at the edge |
| Speed $v_c$ | Sets dwell time | Higher speed narrows the track and reduces heat accumulation |
| Linear energy $E_l=P_c/v_c$ | Combined measure | Governs edge width, dross on downskin edges, and spatter |
| Focus offset | Spot size | Defocus widens the spot and can smooth the surface, but reduces energy density |
| Number of contour passes | Boundary build-up | Multiple passes can improve accuracy and finish, at a time cost |
| Beam offset | Position of contour path | Compensates for melt-pool half-width so the part is not oversized |
| Contour-hatch overlap (or gap) | Interface fusion | Insufficient overlap leaves a porous seam, and excess overlap overheats |
| Scan direction (clockwise vs. counterclockwise) | Edge consistency | Inner and outer contours may use opposite directions; affects spatter and edge quality |
| Contour sequencing (before or after hatch) | Dimensional behavior | Contour-last tends to give better boundary accuracy, contour-first can lock edge shape; depends on the machine and alloy |

The linear energy $E_l$ is the more relevant metric for contours. A screening ratio comparing contour to core linear energy is:

$$\rho_E=\frac{E_{l,contour}}{E_{l,core}}$$

In practice $\rho_E$ is often below 1, but systems differ and some deliberately use $\rho_E\ge 1$ with a high-speed, high-power combination to achieve a stable keyhole-free boundary [verify against machine documentation].

#### Beam Offset Compensation

Let $w_c$ be the as-built contour track width. If the contour is placed exactly on the nominal boundary, the melt pool extends roughly $w_c/2$ outside the nominal edge, so the part is oversized. Offsetting the contour inward by $\delta_o$ places the outer edge of the pool near the nominal boundary:

$$\delta_o\approx\frac{w_c}{2}-\varepsilon_{adh}$$

where $\varepsilon_{adh}$ is the contribution of partially fused, adhered particles, which adds a thin fuzzy layer to the outside and a small tolerance. In practice $\delta_o$ is **calibrated** from measured test parts and is not computed from this equation.

Offset must be set separately for external and internal boundaries:

| Boundary type | Typical behavior | Offset direction |
| --- | --- | --- |
| External (outer wall) | Part tends to be oversized | Offset the contour inward |
| Internal (hole, slot) | Hole tends to be undersized, because the melt pool grows into the void and adhered particles line it | Offset the contour away from the void center (into the material) |

The magnitude depends on whether the boundary is vertical, upskin, or downskin: vertical walls follow the equation above, whereas downskin boundaries add dross, so the net oversize is larger there.

**Example**

Estimate the beam offset and the as-built dimensions of a nominal external feature and a nominal hole for a calibrated set of parameters.

```python
w_c = 0.100        # contour track width, mm
eps_adh = 0.015    # estimated adhered-particle contribution per side, mm

offset = w_c / 2 - eps_adh            # inward shift per side, mm
nominal_boss = 2.000                  # external diameter, mm
nominal_hole = 1.000                  # hole diameter, mm

# Uncompensated: contour on nominal edge, pool half-width extends outward (boss) or into the void (hole)
boss_uncomp = nominal_boss + 2 * (w_c / 2)
hole_uncomp = nominal_hole - 2 * (w_c / 2)

# Compensated: shift contour by offset toward the material
boss_comp = nominal_boss + 2 * (w_c / 2 - offset)
hole_comp = nominal_hole - 2 * (w_c / 2 - offset)

print(f"offset per side   : {offset:.3f} mm")
print(f"boss  uncompensated: {boss_uncomp:.3f} mm,  compensated: {boss_comp:.3f} mm")
print(f"hole  uncompensated: {hole_uncomp:.3f} mm,  compensated: {hole_comp:.3f} mm")
```

**Output**

```text
offset per side   : 0.035 mm
boss  uncompensated: 2.100 mm,  compensated: 2.030 mm
hole  uncompensated: 0.900 mm,  compensated: 0.970 mm
```

The residual 0.030 mm per diameter is the adhered-particle layer ($2\varepsilon_{adh}$), which the offset formula deliberately leaves in so that the model matches the physical fuzz. In production, the offset is tuned iteratively from measured dimensions until the residual error is within tolerance. Small holes remain undersized because adhered particles and dross continue to reduce their diameter beyond what a simple offset removes.

#### Multiple Contours and Gap Fill

For walls thicker than one track but too thin for efficient hatching, software can fill the interior with additional offset contours (concentric tracks) in place of hatch. This avoids ending hatch vectors at an unstable boundary. Gap-fill or thin-wall strategies add a center-line track when the remaining gap is narrower than a hatch spacing, which prevents unmelted slivers. These behaviors are software specific and are often named differently by each vendor.

### Thin Walls

#### Failure Modes and Limits

| Issue | Cause | Mitigation |
| --- | --- | --- |
| Wall too thin to form, broken or missing sections | Thickness below one melt-pool width, or fewer than one track fits | Design above the validated minimum, use single-track wall parameters |
| Variable thickness along the wall | Quantized track count and gap-fill artifacts | Choose thicknesses that are integer multiples of the track pattern, enable gap fill |
| Wall bows or leans | Asymmetric residual stress and thermal gradient | Symmetric scanning, ribs, reorientation |
| Recoater collision and wall damage | Tall, thin wall oriented across the recoater path | Orient the wall parallel to the recoater, add ribs or sacrificial supports |
| Heat accumulation, bulging at the top | Low conductive path through slender wall | Inter-layer dwell, interleaved scanning, support or heat-sink fins |
| Surface roughness on both faces | Contour melt over partial powder, adhered particles | Tune contour parameters, add post-processing allowance |
| Lack of fusion within wall | Low energy, wall too thin for overlap | Adjust single-track parameters, check density by cross-section |
| Collapsed top of tall wall | Overheating of the narrow section | Reduce energy in upper layers, add dwell |

#### Orientation Effects

Thin walls are strongest and most accurate when built vertically and aligned parallel to the recoater travel direction and the gas-flow direction, because lateral recoater load and spatter shadowing are reduced. Walls inclined strongly toward the horizontal act as overhangs, and their thickness is further affected by downskin parameters. In general:

$$T_{eff}(\theta)\approx T_{wall}\sin\theta$$

for the thickness measured perpendicular to the wall surface when it is constructed from layers inclined at angle $\theta$ to the horizontal, assuming the wall is defined by a fixed horizontal width $T_{wall}$. This is a geometric relationship only and ignores downskin sag.

#### Thin-Wall Heuristics

Design guidelines in standards and vendor documents commonly quote minimum wall thicknesses on the order of 0.3–0.5 mm for standard L-PBF systems, with higher values recommended for tall, unsupported, or load-carrying walls, and aspect ratios (height to thickness) limited to roughly 10:1 to 20:1 without added stiffening [indicative only; verify with ISO/ASTM 52911-1 and the vendor's design guide]. These values vary widely with alloy, machine, and orientation.

### Small Features

#### Holes and Channels

Small holes are among the hardest features to control:

- **Vertical holes** shrink because the contour overgrows into the void and particles adhere to the wall. Compensate by enlarging the CAD diameter or by applying a negative internal beam offset, then ream or drill critical holes to final size.
- **Horizontal holes** have a downskin crown that sags and accumulates dross. Teardrop or diamond cross-sections remove the need for supports.
- **Small diameters** below about 0.5–1 mm often cannot be cleared of unmelted powder, and may close up entirely [indicative, verify by test builds].
- **Long channels** trap powder and are difficult to inspect, so access ports and generous diameters are advisable.

A useful quantity is the **circularity error** of a hole, defined as the radial deviation between the best-fit circle and the measured profile, normalized by nominal radius. Circularity error rises for horizontal holes and for small diameters.

#### Pins, Posts, and Struts

Slender vertical pins have little conduction area and so overheat. Fine lattice struts often use a single-track (one-pass) strategy, where the strut diameter is determined by melt-pool width and scan strategy, and the as-built diameter tends to exceed the nominal CAD diameter because of adhered particles. As-built strut diameter is typically calibrated against CT measurement and fed back into the lattice design as a compensation [empirical].

For a cylindrical strut with nominal diameter $d_n$, a first-order model of the as-built diameter is:

$$d_{b}\approx d_n+2\,\delta_{o}+2\,\varepsilon_{adh}$$

where $\delta_o$ is the (signed) contour offset applied to the strut and $\varepsilon_{adh}$ is the adhered-particle layer thickness. Using a negative $\delta_o$ (inward) reduces $d_b$ toward the nominal value. For small struts, the effective stiffness scales with the fourth power of the diameter, so even small dimensional errors matter:

$$\frac{K_b}{K_n}=\left(\frac{d_b}{d_n}\right)^{4}$$

**Example**

Estimate how an as-built oversize changes the stiffness of a lattice strut, and how much of the oversize an inward contour offset removes.

```python
d_n = 0.400      # nominal strut diameter, mm
eps_adh = 0.020  # adhered particle layer, mm per side

print("offset_mm  d_built_mm  oversize_pct  stiffness_ratio")
for offset in (0.000, -0.010, -0.020, -0.030):
    d_b = d_n + 2 * offset + 2 * eps_adh
    over = 100 * (d_b - d_n) / d_n
    k_ratio = (d_b / d_n) ** 4
    print(f"{offset:9.3f}  {d_b:10.3f}  {over:12.1f}  {k_ratio:15.3f}")
```

**Output**

```text
offset_mm  d_built_mm  oversize_pct  stiffness_ratio
    0.000       0.440          10.0            1.464
   -0.010       0.420           5.0            1.216
   -0.020       0.400           0.0            1.000
   -0.030       0.380          -5.0            0.815
```

A 10% diameter oversize raises the predicted axial-bending stiffness by about 46%. This is why lattice designs are compensated against measured as-built dimensions, and why struts below roughly 0.3–0.4 mm are difficult to control [indicative; depends on machine and alloy].

#### Sharp Corners and Edges

At sharp external corners, the scan direction changes abruptly, the beam decelerates, and heat accumulates, which rounds the corner and can cause local overheating. At sharp internal corners, the melt pool cannot reach the corner apex, which leaves a radius approximately equal to half the melt-pool width. Practical measures include:

- Use CAD fillets at least on the order of the melt-pool width, since sharp corners are rounded anyway and act as stress concentrators.
- Use corner-specific parameters or a **corner slowdown or power ramp** to maintain constant energy along the turn (machine-dependent feature).
- Add chamfers to external edges that will be machined.

A rough estimate of the as-built internal corner radius is:

$$r_{c}\gtrsim \frac{w}{2}$$

where $w$ is the melt-pool width. This is a geometric lower bound; the actual radius also depends on contour overlap and spatter.

### Contour Optimization

#### Optimization Objectives

| Objective | Metric |
| --- | --- |
| Dimensional accuracy | Deviation from CAD, bias and standard deviation (mm) |
| Surface quality of vertical walls | $R_a$, $S_a$ (µm) |
| Edge density | Porosity within about 0.2–0.5 mm of the boundary (CT or cross-section) |
| Corner fidelity | Corner radius, overshoot |
| Productivity | Added time per layer from contour passes |
| Consistency | Standard deviation across build plate positions |

#### Parameter Search

A practical optimization sequence:

1. **Fix the core (hatch) parameters** from a validated density window.
2. **Print a contour calibration artifact**: a set of walls of several thicknesses (for example 0.2 to 2 mm), holes and bosses of several diameters, and corners, ideally at several locations on the plate and in several orientations.
3. **Sweep contour power, speed, and focus** in a factorial or response-surface design, and a range of beam offsets.
4. **Measure** dimensions (CMM, optical, or CT), roughness (profilometer), and edge porosity (cross-section or CT).
5. **Fit response models** for bias versus offset and for roughness versus linear energy. Choose offsets that minimize dimensional bias for each boundary type.
6. **Validate** on a mixed benchmark part and a functional part.
7. **Document and lock** the parameter family against machine, powder lot, atmosphere, layer thickness, and software version.

A simple dimensional-bias model fitted from calibration builds is linear in offset near the optimum:

$$\Delta d(\delta_o)\approx\Delta d_0+k\,\delta_o,\qquad \delta_o^{*}=-\frac{\Delta d_0}{k}$$

where $\Delta d_0$ is the dimensional error with zero offset, $k$ is the sensitivity (approximately $\pm2$ for diameters, since offset acts on both sides), and $\delta_o^{*}$ is the offset that zeros the error. This linear fit is valid only near the operating point.

**Example**

Fit the linear bias model to calibration data and compute the optimal offset.

```python
import numpy as np

# Measured boss-diameter error (mm) at several inward offsets (mm, positive = inward)
offsets = np.array([0.000, 0.020, 0.040, 0.060])
errors  = np.array([0.095, 0.052, 0.008, -0.036])

k, d0 = np.polyfit(offsets, errors, 1)
opt = -d0 / k

print(f"slope k   = {k:.3f} (mm error per mm offset)")
print(f"intercept = {d0:.3f} mm")
print(f"optimal offset = {opt:.3f} mm")
```

**Output**

```text
slope k   = -2.188 (mm error per mm offset)
intercept = 0.096 mm
optimal offset = 0.044 mm
```

The slope is close to $-2$, as expected for a diameter affected on both sides by a single offset. The optimal inward offset is about 0.044 mm per side for this synthetic data set. Real calibration repeats the fit separately for external and internal features, for several part heights, and at several plate locations, because the offset depends on spatter, gas flow, and thermal conditions.

#### Position, Orientation, and Process Dependence

Contour results are not uniform across the build plate:

- **Gas flow and spatter**: features downstream of a part in the gas flow collect more spatter, which adds adhered material to the surface.
- **Laser incidence angle**: on multi-laser or galvo systems, spot shape and power density vary with position in the field, so edge dimensions can differ between plate regions. Many systems apply field calibration, but residual variation persists.
- **Scan direction relative to gas flow**: scanning against the flow reduces spatter redeposition [a commonly reported tendency; machine dependent].
- **Layer-to-layer rotation**: contours are not rotated like hatch, but the interface between hatch and contour is, so overlap parameters should be checked at several rotations.

#### Stripe, Island, and Contour Interaction

At the interface between contour and hatch, three variables matter:

| Variable | Effect |
| --- | --- |
| Hatch-to-contour distance | A gap leaves unmelted material, an excessive overlap overheats |
| Hatch end-point behavior | Hatch vectors that end abruptly at the contour produce spatter and uneven edge texture |
| Stripe overlap | Controls seams between stripes near the boundary |

Choosing the hatch-to-contour distance close to the contour track half-width plus a fraction of hatch spacing generally ensures fusion without excess overlap, but the value must be verified by cross-section.

### Material Considerations

| Alloy | Thin wall and small-feature behavior | Notes |
| --- | --- | --- |
| AlSi10Mg | High reflectivity and conductivity, strong curling tendency | Thin walls prone to distortion; high spatter fraction requires gas flow attention |
| Ti-6Al-4V | Low conductivity, heat accumulates in small sections | Overheating of pins and thin walls, alpha-case risk in post-processing |
| 316L | Ductile, forgiving parameter window | Good for fine lattices; still oversizes struts |
| IN718 / Ni superalloys | Low conductivity, crack-prone | Thin walls prone to cracking from residual stress; contours influence crack initiation at edges |
| Maraging steel | Moderate conductivity | Fine features accessible, aging changes dimensions slightly |
| Copper alloys | Very high conductivity and reflectivity | Small features hard to resolve due to wide melt pools and high required power |

This table is qualitative guidance only.

### Surface Finish and Post-Processing

- As-built vertical walls typically show $R_a$ values of several micrometres to roughly 10 µm, depending on alloy, layer thickness, and contour parameters, with downskin and sharply inclined surfaces rougher [indicative].
- Fine features such as internal channels and small lattices are difficult to finish mechanically. Chemical, electrochemical, or abrasive-flow polishing can reduce roughness, at the cost of removing material from thin features. Compensate by building thin features oversized by the expected removal.
- Critical holes are usually drilled, reamed, or wire-EDM finished.
- Thin-wall parts are sensitive to clamping and machining forces, so fixtures and cutting strategies must limit deflection.
- Heat treatment and HIP can alter dimensions slightly, and compensated geometry should be fitted to the post-processed state.

### Inspection

| Method | Use | Limitation |
| --- | --- | --- |
| Optical microscopy, cross-section | Wall thickness, edge porosity, corner radius | Destructive, local |
| CMM / tactile probe | Dimensions of accessible features | Cannot reach small internal features, probe contact with fine features |
| Optical or structured-light scanning | External geometry | Line-of-sight only |
| X-ray CT | Internal channels, wall thickness, strut diameter, pores | Resolution limited by part size and voxel size; surface thresholding affects results |
| Profilometry | Surface roughness | Accessible surfaces only |
| In-situ monitoring | Layer imaging, melt-pool signals for small features | Calibration needed to relate to defects |

### Workflow Diagram

```mermaid
flowchart TD
    A["Part geometry with thin walls and small features"] --> B["Identify feature classes: walls, holes, pins, corners"]
    B --> C["Check against validated minimum sizes and aspect ratios"]
    C --> D{"Within limits?"}
    D -- No --> E["Redesign: thicken, add ribs, enlarge holes, add fillets, reorient"]
    E --> B
    D -- Yes --> F["Assign contour, thin-wall and strut parameter sets"]
    F --> G["Apply beam offset: external vs internal boundaries"]
    G --> H["Set hatch-to-contour distance and gap-fill"]
    H --> I["Print calibration artifact and benchmark part"]
    I --> J["Measure: dimensions, roughness, edge porosity"]
    J --> K{"Bias, finish, and density within tolerance?"}
    K -- No --> L["Adjust power, speed, focus, offset, passes"]
    L --> G
    K -- Yes --> M["Lock parameter set for machine, alloy, powder lot, layer thickness"]
    M --> N["Plan post-processing allowance and inspection"]
```

### Best-Practice Checklist

- Qualify minimum wall thickness, hole diameter, and strut diameter for each alloy and orientation on the target machine, then design to those values with margin.
- Choose wall thicknesses that match the track pattern, and enable gap-fill or thin-wall strategies for in-between values.
- Orient thin, tall walls parallel to the recoater travel direction, and add ribs or sacrificial supports where they must be tall.
- Calibrate beam offset separately for external and internal boundaries, and re-check it for downskin and upskin edges.
- Compensate small holes and fine struts by enlarging or reducing the CAD size according to measured as-built bias.
- Tune contour power, speed, and focus using linear energy as the primary metric, and keep the hatch-to-contour distance validated by cross-section.
- Add inter-layer dwell or interleave slender features with other geometry to limit heat accumulation.
- Use fillets and teardrop or diamond shapes to avoid supports on small holes and to reduce stress concentration.
- Check feature quality at several plate positions and orientations to capture gas-flow and field-calibration effects.
- Allow machining or finishing stock on functionally critical small features, and plan access for finishing.
- Re-qualify the parameter family when powder lot, layer thickness, optics, or software version changes.

**Conclusion**

Thin walls, small features, and contours are governed by the relationship between melt-pool width and feature size, by heat accumulation in small cross-sections, and by the mechanical vulnerability of slender geometry during the build. Contour scans set dimensional accuracy and boundary quality, and beam offset compensation, calibrated separately for external and internal boundaries, converts melt-pool geometry into correct as-built dimensions. Effective practice combines design within validated size limits, parameter sets dedicated to contours and thin sections, orientation and thermal management for slender features, calibration artifacts with measured feedback, and post-processing planned for the rougher, oversized or undersized features that remain. All numerical values depend on the machine, alloy, powder, and layer thickness, so each parameter family must be qualified by test builds.

**Related Topics**

- Overhangs, downskin and upskin parameter sets
- Support design for thermal management, anchoring, and removability
- Melt-pool dynamics, keyhole and conduction modes, and balling
- Scan strategy optimization (stripe width, island size, layer rotation)
- Lattice and strut design for PBF, including as-built strut compensation
- Residual stress, distortion, and geometric compensation
- Spatter generation, gas flow, and redeposition effects
- Surface roughness, adhered particles, and finishing of internal channels
- Micro-L-PBF and small-spot systems for fine features
- X-ray CT-based dimensional metrology of additively manufactured parts