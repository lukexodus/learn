## Lattice Manufacturability, Powder Removal and Inspection


### Overview

Lattice structures (strut-based unit-cell arrays, triply periodic minimal surface (TPMS) networks and sheets, and stochastic foams) are some of the most demanding geometries in additive manufacturing (AM). Their features are fine, their overhangs are numerous, their surface-area-to-volume ratio is high, and their interior is a network of passages that is often hard to reach. A lattice that looks acceptable in CAD can still fail in production for three reasons:

1. **Manufacturability:** the process cannot reproduce the designed struts or walls faithfully. Struts thicken, sag, break, or are missing.
2. **Powder (or resin) removal:** unfused feedstock remains trapped in the cells, which affects mass, cleanliness, safety, and mechanical response.
3. **Inspection:** the interior geometry cannot be measured with conventional tools, so verification depends on volumetric methods such as micro-computed tomography (micro-CT) and on indirect methods such as weighing and flow testing.

This topic covers all three as one coupled workflow, focused on metal powder bed fusion (PBF), with notes for polymer powder processes and resin-based processes. Behavior varies with machine, material, parameter set, and part geometry. All numerical values are starting guidelines to be validated on the actual process chain.

**Key Points**

- Lattice fidelity is orientation-dependent. Struts at different angles to the build plate print with different diameters and surface quality.
- Small diameter errors become large property errors. A strut-diameter error of a few percent can change relative density by about twice that percentage and stiffness by several times it.
- Powder removal is a design requirement. It must be planned in the geometry (open cells, escape holes, no closed voids) and verified after the build.
- No single inspection method is sufficient. A tiered plan combining in-process monitoring, witness coupons, dimensional scanning, micro-CT, gravimetric checks, and mechanical testing is typical.
- Process validation covers the whole chain (powder, build parameters, orientation, thermal treatment, cleaning, surface treatment, inspection), not one step.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Unit cell | The smallest repeating geometric element of a lattice |
| Strut | A beam-like member connecting nodes in a strut-based lattice |
| Node | A junction where multiple struts meet |
| Sheet / wall (TPMS) | A thickened minimal-surface shell used as the load-bearing member |
| Pore window (throat) | The narrowest opening between adjacent cells |
| Relative density $\rho_r$ | Solid volume fraction of the lattice, equal to $1-\phi$ where $\phi$ is porosity |
| Down-skin | A surface facing the build plate, which is prone to dross and roughness |
| Dross | Excess material from melt pool sagging into powder below an overhang |
| Adhered (satellite) particles | Partially melted powder particles stuck to strut surfaces |
| Residual powder | Unfused feedstock remaining in or on the part after cleaning |
| Witness coupon | A sacrificial test specimen built alongside the part for inspection or testing |
| Voxel | The three-dimensional pixel of a CT reconstruction |

**Gibson–Ashby scaling refresher:** for a cellular solid, the effective modulus scales as $E^*/E_s \propto \rho_r^{\,n}$, with $n\approx 2$ for bending-dominated cells and $n\approx 1$ for stretch-dominated cells. $E_s$ is the modulus of the parent material. This scaling is used below to show how geometric errors propagate to stiffness.

---

### Manufacturability Fundamentals

#### Process Capabilities for Lattices

| Process | Feedstock | Typical lattice limits | Powder or resin removal concerns |
| --- | --- | --- | --- |
| Laser PBF (LB-PBF) of metals | Powder of roughly 15–45 µm | Finest metal lattices. Strut diameters of about 150–300 µm at the practical minimum, depending on machine and parameters | Loose powder plus semi-welded particles on surfaces. Fine cells can retain powder |
| Electron beam PBF (EB-PBF) | Powder of roughly 45–106 µm | Coarser features and rougher surfaces, so larger minimum struts | Powder is lightly sintered into a "cake" because of the hot powder bed, so blasting is needed for cleaning |
| Polymer PBF (SLS, multi-jet fusion) | Polyamide powder, tens of µm | Fine lattices possible, with cell-size limits set by cleaning | Powder packs into small cells. Bead blasting and compressed air are typical |
| Vat photopolymerization | Liquid photopolymer resin | Very fine features | Viscous uncured resin remains in cells. Solvent washing and drain paths are required |
| Binder jetting | Powder plus binder | Green parts are fragile | Depowdering must happen before sintering, with gentle air and brushing |
| Material extrusion | Filament or pellets | Coarse lattices | No loose powder, but support removal is an issue |

#### Feature and Geometry Guidelines (Metal PBF)

| Parameter | Typical guideline | Notes |
| --- | --- | --- |
| Minimum strut diameter | About 0.15–0.3 mm printable, about 0.3–0.5 mm more robust | Machine-, alloy-, and parameter-dependent. Test with coupon arrays |
| Self-supporting strut angle | Commonly at or above about 45° from the build plate | Lower angles risk dross and sagging. Some machines tolerate about 30–35° with degraded down-skin quality |
| Horizontal bridging | Short spans only | Longer spans sag or curl. Tilt struts or add sacrificial supports |
| Strut slenderness $L/d$ | Keep moderate | [Inference] Highly slender struts are more likely to break during handling and depowdering. Validate with handling trials |
| Sheet-TPMS wall thickness | Commonly a few hundred µm at minimum | [Inference] Depends on orientation and process. Verify with test samples |
| Pore window | Large compared with powder size | [Inference] Many designers keep windows around 10 or more times the powder D90 for cleanability. Confirm by cleaning trials |
| Node geometry | Add fillets or local thickening | Reduces stress concentration and supports reliable melting at junctions |
| Closed shells around lattice | Avoid, or add at least two escape holes | See the powder removal section |

#### Strut Angle and Overhang

The angle $\theta$ of a strut measured from the horizontal build plane is:

$$\theta = \arctan\left(\frac{\Delta z}{\Delta x_{xy}}\right)$$

Here $\Delta z$ is the strut's vertical extent and $\Delta x_{xy}$ is the length of its projection onto the horizontal plane.

For strut lattices whose cell axes are aligned with the build axis, the angle depends on the topology:

- **Simple cubic:** vertical struts at 90° and horizontal struts at 0°. The horizontal struts require support or bridging.
- **BCC and diamond (struts along $\langle 111\rangle$ directions):** $\theta=\arctan\left(1/\sqrt{2}\right)\approx 35.3^\circ$, which is below the common 45° guideline. This is why the cells are often rotated relative to the build axis, modified to include vertical struts, or supported.
- **Octet truss:** a mix of 45° and 90° struts and horizontal struts in some orientations.

Rotating the lattice relative to the build direction can move all struts above the angle limit, but it changes the elastic anisotropy of the part relative to the loading direction. Orientation must therefore be set together with the mechanical design.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 355" width="760" height="355" role="img">
<rect width="760" height="355" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Strut Angle and Printability in Powder Bed Fusion (svg_diagram)</text>
<line x1="25" y1="232" x2="25" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arrB)" />
<text x="10" y="85" font-family="Arial, sans-serif" font-size="11" fill="#333333">Build direction</text>
<line x1="40" y1="232" x2="750" y2="232" stroke="#999999" stroke-width="1" stroke-dasharray="5,4" />
<line x1="60" y1="232" x2="60" y2="112" stroke="#2e7d32" stroke-width="8" stroke-linecap="round" />
<line x1="170" y1="232" x2="230" y2="128" stroke="#2e7d32" stroke-width="8" stroke-linecap="round" />
<line x1="300" y1="232" x2="385" y2="147" stroke="#b7860b" stroke-width="8" stroke-linecap="round" />
<line x1="450" y1="232" x2="548" y2="163" stroke="#c26a12" stroke-width="8" stroke-linecap="round" />
<line x1="610" y1="232" x2="730" y2="232" stroke="#b03a2e" stroke-width="8" stroke-linecap="round" />
<rect x="10" y="250" width="740" height="14" fill="#5d6b79" stroke="#333333" />
<text x="380" y="261" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#ffffff">Build plate and previously fused layers</text>
<g font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="60" y="290">90° (vertical)</text>
<text x="200" y="290">60°</text>
<text x="342" y="290">45°</text>
<text x="500" y="290">35.3° (BCC, diamond)</text>
<text x="670" y="290">0° (horizontal)</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#444444" text-anchor="middle">
<text x="60" y="307">Best fidelity</text>
<text x="200" y="307">Self-supporting</text>
<text x="342" y="307">Common limit</text>
<text x="500" y="307">Dross risk</text>
<text x="670" y="307">Needs support</text>
</g>
<text x="380" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Angles measured from the horizontal plane. Thresholds are guidelines and vary with machine, alloy, and parameters.</text>
</svg>

#### Thermal Behavior and Residual Stress

- A lattice region is surrounded by loose powder, which has much lower thermal conductivity than fused metal. Heat leaves the region mainly through the thin struts, so lattice regions run hotter than bulk regions with the same parameters.
- Heat accumulation enlarges melt pools, which thickens struts, increases adhered particles, and worsens down-skin dross.
- Interfaces between dense and lattice regions concentrate residual stress. Curl at these interfaces can contact the recoater and cause build failures.
- Mitigations include lattice-specific parameter sets (lower energy per unit length), interlayer cooling time, graded transitions from solid to lattice, and stress relief heat treatment while the part is still attached to the build plate.

#### Parameter Strategy

A common first-order parameter for bulk PBF development is the volumetric energy density:

$$E_v = \frac{P}{v\,h\,t}$$

Here $P$ is laser power, $v$ is scan speed, $h$ is hatch spacing, and $t$ is layer thickness. For thin struts, which are often melted with one contour track or a few tracks, the linear energy density is more relevant:

$$E_l = \frac{P}{v}$$

Neither quantity predicts quality alone. Lattice struts usually need a dedicated parameter set rather than the bulk set, and the strut diameter is strongly tied to melt pool width. Typical levers are:

- Separate parameters for struts, nodes, and down-skin surfaces.
- Contour-only or point-exposure strategies for the finest struts.
- Beam offset or compensation set from measured test lattices.
- Reduced energy on down-skin surfaces to limit dross, balanced against lack-of-fusion risk.

#### Build Orientation, Supports, and Recoater Interaction

- Orient the part so that the largest possible fraction of struts is above the self-supporting angle, while keeping the loading direction consistent with the design intent.
- Supports inside lattice regions are nearly impossible to remove cleanly, so the design should not need them. Supports on the outer shell or a solid base are more practical.
- Thin vertical features projecting above the surrounding layer can be struck by the recoater. A tilted orientation reduces the contact area per layer, and a softer recoater material can reduce damage risk at the cost of powder-spreading quality.
- Leave sufficient distance to the plate and apply a stable base for removal by wire EDM or sawing so that lattice regions are not damaged during cutting.
- Plate position matters. Gas flow, spatter deposition, and laser incidence angle vary across the plate, so strut dimensions can drift with position. Place witness coupons at several positions.

#### Geometry Deviation and Compensation

Typical deviations of as-built PBF lattices from CAD include:

- **Strut thickening** from adhered particles and melt pool overbuild, most pronounced on down-skin surfaces.
- **Strut thinning or missing struts** when melt pool coverage is insufficient or struts break during removal.
- **Orientation dependence:** vertical, inclined, and horizontal struts of the same nominal diameter print with different effective diameters.
- **Surface roughness** of the order of several to tens of micrometres in Ra, which acts as a fatigue crack initiator.
- **Pore window reduction** from strut thickening, which also affects powder removal.

A simple offset model for compensation is:

$$d_{built}(\theta) = d_{CAD} + 2\,\delta(\theta)$$

Here $\delta(\theta)$ is the mean radial offset for struts at angle $\theta$. Inverting for a target diameter gives:

$$d_{CAD} = d_{target} - 2\,\delta(\theta)$$

A constant offset is only a first approximation, because the offset itself depends on diameter, orientation, location, and parameters. Practical compensation therefore iterates: print, measure by micro-CT, update $\delta(\theta)$, and reprint.

For slender-strut lattices, relative density scales with the square of the diameter, so a diameter error propagates as:

$$\frac{\Delta\rho_r}{\rho_r} \approx 2\,\frac{\Delta d}{d}, \qquad \frac{\Delta E^*}{E^*} \approx n\,\frac{\Delta\rho_r}{\rho_r}$$

For a bending-dominated lattice with $n=2$, this gives roughly $\Delta E^*/E^* \approx 4\,\Delta d/d$ to first order. For larger errors, use the exact power-law ratio, as in the worked example.

An important distinction is **geometric diameter** (including adhered particles, as measured by CT) versus **effective load-bearing diameter** (as inferred from mechanical tests). Adhered particles add measured volume without contributing equal stiffness or strength, so CT-based stiffness predictions tend to overestimate the real response [Inference: the magnitude varies with surface condition and treatment].

#### Design for Manufacturability Checklist

1. Choose cell types that are self-supporting in the planned orientation, or choose the orientation to suit the cell type.
2. Set minimum strut and wall dimensions with margin above the machine's demonstrated capability.
3. Apply fillets or smooth node transitions, or use TPMS geometry to avoid sharp junctions.
4. Grade the transition between solid and lattice regions smoothly.
5. Avoid fully enclosed cells, or provide escape paths.
6. Apply compensation based on measured coupons for the specific material, machine, and parameter set.
7. Plan the thermal treatment, powder removal, and surface finishing sequence at design time, since each changes final dimensions.

---

### Powder Removal

#### Why It Matters

Residual powder in a lattice is a defect with several consequences:

- **Mass and balance:** the added mass changes weight-sensitive parts and moving components.
- **Mechanical response:** loose or lightly sintered powder can stiffen or load unpredictably, and it may fall out later.
- **Cleanliness and biocompatibility:** for implants, loose particles are a particulate and contamination concern.
- **Thermal and fluid performance:** blocked passages degrade heat exchangers, filters, and flow-through structures.
- **Process safety:** reactive metal powders such as titanium and aluminium are combustible hazards if released uncontrolled.
- **Interference with later steps:** trapped powder can sinter during heat treatment and become permanently attached.

#### Quantifying the Trapped Powder Risk

The maximum mass of loose powder a fully filled void could contain is:

$$m_p = \phi_p\,\rho_s\,V_{void}$$

Here $\phi_p$ is the packing fraction of loose powder (apparent density divided by solid density, commonly around 0.4–0.6 for gas-atomized spherical metal powder), $\rho_s$ is the solid material density, and $V_{void}$ is the lattice void volume. Because $V_{void}$ grows with porosity, a highly porous lattice can hold more powder mass than the lattice itself weighs. Even partial filling is therefore significant.

#### Design for Powder Removal

- **Interconnected cells only.** Closed voids cannot be cleaned. Verify connectivity computationally on the CAD geometry, and again on the built part by CT.
- **Adequate pore windows.** The narrowest window sets the cleaning limit. After thickening, the as-built window must still be many times larger than the powder particle size.
- **Escape holes for shells.** Any shell or skin enclosing a lattice needs at least two openings, so that gas can flow through the cell network and powder can leave. Place openings at the lowest point for gravity drainage and at a high point for gas entry.
- **Opening size.** Escape holes are commonly specified at a few millimetres or more [Inference: vendor and design-guide values vary, so confirm with cleaning trials on the actual geometry].
- **Short, direct paths.** Avoid long, tortuous pathways, since the pressure drop and powder-bridging risk increase with path length.
- **Graded lattices:** place the smallest cells nearest to openings or on the outside, so that powder never needs to pass through fine regions to exit.
- **Avoid dead ends.** A cell with only one opening traps powder like a cup.
- **Fixturing:** include features for holding the part during vibration, rotation, or flushing without damaging struts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img">
<rect width="760" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Powder Escape Paths in a Shelled Lattice (svg_diagram)</text>
<rect x="250" y="80" width="260" height="160" fill="url(#gridP)" stroke="#333333" stroke-width="6" />
<rect x="300" y="74" width="40" height="12" fill="#ffffff" />
<rect x="420" y="234" width="40" height="12" fill="#ffffff" />
<line x1="320" y1="45" x2="320" y2="100" stroke="#1f5fa8" stroke-width="3" marker-end="url(#arrBlue)" />
<path d="M320 100 C 320 150, 440 150, 440 215" fill="none" stroke="#1f5fa8" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrBlue)" />
<line x1="440" y1="238" x2="440" y2="292" stroke="#b03a2e" stroke-width="3" marker-end="url(#arrRed)" />
<circle cx="350" cy="205" r="4" fill="#b03a2e" />
<circle cx="385" cy="215" r="4" fill="#b03a2e" />
<circle cx="405" cy="195" r="4" fill="#b03a2e" />
<circle cx="475" cy="160" r="4" fill="#b03a2e" />
<text x="335" y="52" font-family="Arial, sans-serif" font-size="12" fill="#1f5fa8">Gas inlet or vacuum port</text>
<text x="455" y="285" font-family="Arial, sans-serif" font-size="12" fill="#b03a2e">Powder exit</text>
<text x="20" y="130" font-family="Arial, sans-serif" font-size="12" fill="#111111">Shelled lattice block</text>
<text x="20" y="148" font-family="Arial, sans-serif" font-size="12" fill="#444444">Open, interconnected cells</text>
<text x="525" y="130" font-family="Arial, sans-serif" font-size="12" fill="#111111">Vibration or ultrasonic</text>
<text x="525" y="148" font-family="Arial, sans-serif" font-size="12" fill="#444444">assist loosens powder</text>
<text x="380" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Each closed shell needs at least two openings, with the exit at the lowest point for drainage.</text>
</svg>

#### Removal Methods

| Method | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Brushing and manual vacuuming | Surface sweeping and suction | Simple, low cost | Only reaches accessible surfaces |
| Compressed gas (dry air or inert gas) | Gas flow drives powder through pores | Fast, effective for open cells | Dust generation. Struts can be damaged by high pressure. Requires containment |
| Vibration or tapping on a table | Inertial release of packed powder | Gentle, reaches interior regions | Needs escape paths and sufficient amplitude |
| Ultrasonic cleaning in liquid | Cavitation and agitation dislodge particles | Reaches fine cells and removes adhered particles | Liquid residue and drying are concerns. Cavitation can erode fragile struts [Inference: depends on frequency and power] |
| Liquid flushing or recirculation | Fluid flow through the structure | Good for channels and internal passages | Needs inlet and outlet. Drying and waste handling required |
| Abrasive or powder blasting | Impact removes sintered cake and adhered particles | Standard for EB-PBF sinter cake | Can round, thin, or damage fine struts. Residual abrasive risk |
| Rotation or tumbling in fixtures | Gravity moves powder through paths | Gentle, repeatable | Needs open exits and a controlled environment |
| Chemical etching | Dissolves surface layer and adhered particles | Also refines strut surface | Reduces strut diameter, which must be included in design compensation |
| Automated depowdering stations | Combined gas, vibration, and rotation | Repeatable and traceable | Equipment cost and parameter development |

Methods are usually combined: coarse removal by vibration and gas, then liquid or ultrasonic cleaning, then final rinsing and drying.

#### Process-Specific Notes

**LB-PBF (metals)**

- Most loose powder is removed by gas, vacuum, and vibration. The part is typically removed from the build plate after stress relief, and fine-feature cleaning follows.
- Semi-welded particles on strut surfaces are not loose powder. They are removed only by etching, electropolishing, or abrasive methods.

**EB-PBF**

- The elevated powder bed temperature partially sinters the powder into a cake, so parts are cleaned in a powder recovery system that blasts the part with feedstock powder.
- Lattice regions are cleaned this way, so fine struts must be strong enough to withstand blasting. This is one reason EB-PBF lattices use larger struts and cells.

**Polymer PBF (SLS and multi-jet fusion)**

- Unfused polymer powder packs into small cells. Bead blasting, compressed air, and tumbling are typical.
- Powder reuse ratios and aging affect surface quality and caking, so keep the powder condition consistent.

**Vat photopolymerization**

- Uncured resin must be drained and washed with an appropriate solvent, often with agitation or ultrasonic assistance, before final curing. Resin trapped in closed cells cures into an unintended mass or leaches later.
- Orient the part so that cells drain, and add drain holes in closed volumes.

**Binder jetting**

- Parts are depowdered in the fragile green state. Excess powder left in the cells will sinter onto the part. Removal must be gentle and complete before sintering.

#### Sequence With Thermal and Surface Treatment

A typical metal PBF sequence is:

1. Remove bulk powder around the part while it is still on the plate.
2. Stress relief heat treatment on the plate.
3. Cut the part from the plate.
4. Detailed powder removal.
5. Hot isostatic pressing (HIP) if specified.
6. Surface treatment such as chemical etching, electropolishing, or blasting.
7. Final cleaning, drying, and inspection.

Practical considerations:

- Residual powder remaining in a lattice before heat treatment can sinter to struts and become impossible to remove. Cleaning thoroughly before thermal steps reduces this risk.
- HIP densifies internal closed porosity but does not close defects connected to the surface. Powder trapped in a sealed cavity would be compacted rather than removed, which is another reason to avoid closed voids.
- Etching and electropolishing remove material from strut surfaces. The diameter reduction must be included in compensation, and fresh cleaning cycles follow them.

#### Safety and Handling

- Fine metal powders (especially titanium, aluminium, and magnesium alloys) are potential combustible dust hazards. Relevant guidance includes NFPA 484 (combustible metals) and NFPA 652 (combustible dust fundamentals). Follow site and regional regulations.
- Use grounded, spark-resistant tools and equipment, local exhaust ventilation with approved collectors, and appropriate respiratory and skin protection.
- Segregate powder streams by alloy to prevent cross-contamination, and control recovered powder before reuse.
- Collected cleaning liquids may contain metal fines and need proper disposal.

#### Verifying Powder Removal

| Method | Principle | Comments |
| --- | --- | --- |
| Cleaning to constant mass | Weigh after each cleaning cycle until the change falls below a set threshold | Simple and sensitive to small changes. Requires a stable balance and a dry part |
| Gravimetric comparison to predicted mass | Compare measured mass to $\rho_s V$ from CT or CAD | Limited by volume uncertainty (see inspection section) |
| X-ray radiography | 2D projection shows dense accumulations | Fast screening. Overlapping features hide small amounts |
| Micro-CT | 3D detection of residual powder in cells | Most direct. Resolution must suit the cell size |
| Flow or pressure-drop test | Compare measured pressure drop to a clean reference | Detects blockage along flow paths. Sensitive to restriction rather than isolated particles |
| Particle extraction and counting | Flush or ultrasonically extract and count or weigh particles | Used in cleanliness validation of implants |
| Visual and borescope | Direct viewing of accessible interiors | Limited to visible regions |

---

### Inspection and Quality Assurance

#### Inspection Hierarchy

| Level | Method | Purpose |
| --- | --- | --- |
| In-process | Melt pool or layer imaging, powder bed imaging, build logs | Detect anomalies as they occur and flag layers for review |
| Witness samples | Coupons for CT, metallography, mechanical tests | Verify build quality on destructive tests without sacrificing the part |
| Post-build non-destructive | Visual, weight, optical or structured-light scanning, radiography, micro-CT | Verify geometry, defects, and cleanliness on the part itself |
| Functional | Flow, pressure drop, stiffness check, proof test | Confirm performance relative to a reference |
| Destructive (sampling) | Compression, tension, fatigue, metallography | Qualify the process and confirm batch quality |

The depth of each level depends on risk class. Critical applications (implants, flight hardware) typically combine all of them, with volumetric CT of a defined sample fraction or of every part.

#### Dimensional Inspection Methods

| Method | What it measures | Limitations for lattices |
| --- | --- | --- |
| Calipers and CMM (tactile) | Outer envelope, datums | Cannot access interior struts |
| Structured-light or laser scanning | External surfaces | Line of sight only. Interior and shadowed struts missing |
| Optical or focus-variation microscopy | Strut diameter, surface roughness on accessible features | Small field of view. Surfaces in shadow unreachable |
| SEM | High-resolution surface morphology, adhered particles, fracture surfaces | Small areas. Often destructive for sectioned samples |
| Metallographic cross-section | Strut cross-section, internal porosity, microstructure | Destructive and 2D |
| Micro-CT | Full 3D internal and external geometry | Resolution, size, and artifact trade-offs |
| Gravimetric (Archimedes or direct) | Bulk mass and porosity | Bulk value only. Immersion can be difficult for open-cell structures |

#### Micro-CT in Detail

Micro-CT is the principal tool for lattice verification because it measures hidden geometry, defects, and trapped powder without destroying the part.

**Resolution and sample size**

The voxel size is set by the detector pixel pitch $p$ and the geometric magnification $M$:

$$v_{voxel} = \frac{p}{M}, \qquad M = \frac{SDD}{SOD}$$

Here $SDD$ is the source-to-detector distance and $SOD$ is the source-to-object distance. The sample must fit within the detector field of view, so approximately:

$$D_{sample} \lesssim N_{det}\,v_{voxel}$$

where $N_{det}$ is the number of detector pixels across. Large parts therefore force coarser voxels, and small voxels force small samples or sectioning. Common practice:

- Use enough voxels across the smallest feature to be measured. A rule of thumb is at least about 3–5 voxels across a strut or wall for reliable segmentation, and more where accurate dimensions are required [Inference: guidance varies by application and measurement uncertainty requirements].
- To resolve individual powder particles (tens of micrometres), voxels need to be a few micrometres. At coarser voxels, powder-filled regions can still be recognized as intermediate-density regions through partial-volume effects.

**Segmentation and measurement uncertainty**

- A global grey-level threshold (for example, from Otsu's method) or a local adaptive method separates material from air. The chosen threshold shifts the surface position by a fraction of a voxel.
- Because struts are thin, a half-voxel shift per side changes the diameter by one voxel. With a 300 µm strut and a 20 µm voxel, this gives about 6.7 % uncertainty in diameter, and roughly twice that (about 13 %) in volume to first order.
- Calibrate with reference artefacts of known dimensions scanned under the same conditions, and report measurement uncertainty alongside results.

**Artefacts**

- **Beam hardening** (strong for dense alloys such as titanium and cobalt-chromium) causes edge brightening and cupping. Mitigate with physical pre-filters, correction algorithms, and appropriate energy.
- **Scatter and metal streaks** appear near dense, long path lengths.
- **Ring artefacts** come from detector irregularities.
- **Partial-volume effects** blur the thinnest features.

**Metrics typically extracted from CT**

| Metric | Use |
| --- | --- |
| Strut or wall thickness distribution | Compare to CAD and compensation targets |
| Porosity and relative density | Compare to design and to gravimetric values |
| Pore and throat size distribution | Check biological or flow requirements and cleanability |
| Connectivity of the pore network | Confirm open paths |
| Surface deviation map to CAD | Locate over- and under-built regions |
| Internal porosity and cracks inside struts | Defect screening |
| Trapped powder or debris | Cleanliness check |
| Missing or broken struts | Structural integrity |

**Deviation analysis**

After registering the CT surface to the CAD model (for example, by best-fit alignment or datum-based alignment), compute signed distances $d_i$ from sampled scan points to the CAD surface. The root-mean-square deviation is:

$$\text{RMS} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} d_i^{\,2}}$$

Also report the mean signed deviation, since it reveals systematic thickening or thinning that RMS alone hides, and map deviation by strut orientation and plate location.

#### Gravimetric and Flow Checks

- **Mass check:** compare the measured part mass with the expected value $\rho_s V_{CT}$ from the segmented solid volume. Because of the volume uncertainty described above, this check detects only gross powder retention or large dimensional errors. Cleaning-to-constant-mass is more sensitive to small residual amounts.
- **Pressure-drop or permeability test:** pass gas or liquid through the lattice at a controlled rate and compare the pressure drop to a validated reference part or to a computational fluid dynamics prediction. A higher pressure drop signals blockage or undersized as-built windows. Darcy's law relates flux to the pressure gradient, which can be used to compute apparent permeability.

#### Mechanical Verification

- **Quasi-static compression** of lattice samples (ISO 13314 is a standard for porous and cellular metals) gives effective modulus and plateau or yield strength to compare with design assumptions.
- **Fatigue testing** on finished, post-processed lattices is essential for load-bearing parts. Fatigue life depends on surface condition, node geometry, and defects, so solid-material data cannot substitute.
- **Proof or functional tests** on production parts are used for critical applications when allowed by the design.

#### Defect Catalogue

| Defect | Typical cause | Detection | Mitigation |
| --- | --- | --- | --- |
| Strut thickening, adhered particles | Partial melting of surrounding powder, especially at down-skin | CT, SEM | Compensation, parameter tuning, chemical or electrochemical finishing |
| Strut thinning or missing struts | Insufficient melt coverage, recoater damage, breakage in handling | CT, visual | Larger struts, parameter adjustment, gentler cleaning |
| Dross and sagging | Heat accumulation and low support angle | CT, optical | Higher strut angle, reduced down-skin energy, orientation change |
| Warpage and curl | Residual stress | Scanning, build-log review | Stress-relief on plate, orientation, graded transitions |
| Internal porosity in struts | Gas entrapment, keyhole or lack-of-fusion pores | High-resolution CT, metallography | Parameter optimization, HIP for dense regions |
| Cracks | Residual stress at nodes or dense–lattice interfaces | CT, dye penetrant on accessible surfaces, microscopy | Fillets, grading, stress relief |
| Residual powder | Blocked or closed cells, inadequate cleaning | CT, constant-mass test, flow test | Open-cell design, escape holes, validated cleaning |
| Cross-contamination or oxidized powder | Powder handling errors | Chemical analysis of powder and part | Controlled powder lifecycle, segregation |
| Position-dependent dimensional drift | Gas flow and laser incidence variation across plate | Coupons at multiple positions | Position-specific compensation, restricted usable build area |
| Support residue | Supports in or next to lattice | Visual, CT | Avoid supports in lattice regions |

#### Acceptance Criteria and Sampling

Acceptance criteria are set from a risk analysis of the application and must be justified by testing. Example criteria, shown for illustration only and not as universal limits:

| Characteristic | Illustrative criterion |
| --- | --- |
| Mean strut diameter versus nominal | Within a defined tolerance band (for example, a few percent to about 10 %) |
| Porosity versus design | Within a defined number of percentage points |
| Missing or broken struts | None in critical regions, with a stated allowance elsewhere |
| Residual powder | Below the detection limit of the specified method |
| Pressure drop versus reference (flow parts) | Within a defined band |
| Cleanliness (implants) | Meets the specified particulate or residue limits |

Sampling plans typically combine 100 % non-destructive screening with lower-frequency CT, plus destructive tests on witness coupons for each build or lot. Frequencies are set by the quality system and regulatory requirements.

#### Relevant Standards and Guidance

Check the current edition of each document before use, since revisions occur.

| Document | Topic |
| --- | --- |
| ISO/ASTM 52900 | AM terminology |
| ISO/ASTM 52907 | Metal powder feedstock characterization |
| ISO/ASTM 52904 | Metal PBF process practice for critical applications |
| ISO/ASTM 52941 | Acceptance tests for laser PBF systems |
| ASTM F2924, ASTM F3001 | Ti-6Al-4V and Ti-6Al-4V ELI by PBF |
| ASTM F3122 | Evaluating mechanical properties of AM metals |
| ASTM F3301 | Thermal post-processing of metal PBF parts |
| ISO 13314 | Compression testing of porous and cellular metals |
| ASTM E1441, E1570, E1695 | Computed tomography guide, examination practice, and system performance |
| ISO 15708 series | Radiation methods and CT |
| ISO 19227 | Cleanliness of orthopedic implants |
| ISO 10993 series | Biological evaluation of medical devices |
| NFPA 484, NFPA 652 | Combustible metals and combustible dust safety |
| FDA guidance on technical considerations for AM medical devices | Design, process validation, cleaning, and testing for medical devices |

---

### Integrated Workflow

```mermaid
flowchart TD
    A["Lattice design and requirements"] --> B["DfAM check: angles, strut size, connectivity, escape holes"]
    B --> C["Apply compensation from coupon data"]
    C --> D["Build preparation: orientation, supports, coupons, plate layout"]
    D --> E["Build with in-process monitoring"]
    E --> F["Bulk powder removal on plate"]
    F --> G["Stress relief on plate"]
    G --> H["Part removal from plate"]
    H --> I["Detailed powder removal"]
    I --> J{"Constant mass reached?"}
    J -- "No" --> I
    J -- "Yes" --> K["HIP and surface treatment as specified"]
    K --> L["Final cleaning and drying"]
    L --> M["Inspection: scan, weight, CT, flow"]
    M --> N{"Within acceptance criteria?"}
    N -- "Yes" --> O["Release and document"]
    N -- "No" --> P["Disposition: rework, scrap, or deviation review"]
    P --> Q["Update compensation and DfAM rules"]
    Q --> B
```

---

### Worked Example

**Example**

Two calculations support lattice process planning for a Ti-6Al-4V part.

1. **Trapped powder risk.** A 20 mm cube lattice block has relative density 0.25. Estimate the maximum loose powder mass if the voids were fully filled, and the smallest filled fraction a 0.01 g balance can detect.
2. **Compensation and sensitivity.** A simple cubic-style lattice is designed with a 1.0 mm cell and 0.30 mm nominal struts. Micro-CT of a test coupon shows an average built diameter of 0.36 mm. Compute the compensated CAD diameter, the effect on relative density and stiffness, and the cleanability margin against a powder D90 of 45 µm.

```python
import math

# --- Part 1: maximum trapped powder mass ---
RHO_S = 4.43         # g/cm^3, approximate Ti-6Al-4V density
PACK = 0.55          # assumed loose powder packing fraction
REL_DENSITY = 0.25
EDGE = 2.0           # cm
BALANCE_RES = 0.01   # g

v_total = EDGE**3
v_solid = v_total * REL_DENSITY
v_void = v_total - v_solid
m_part = v_solid * RHO_S
m_powder = v_void * PACK * RHO_S

print(f"Total volume: {v_total:.3f} cm3")
print(f"Part mass: {m_part:.2f} g")
print(f"Max loose-powder mass if fully filled: {m_powder:.2f} g")
print(f"Powder-to-part mass ratio: {m_powder / m_part:.2f}")
print(f"Min detectable filled fraction at {BALANCE_RES} g resolution: "
      f"{100 * BALANCE_RES / m_powder:.3f} %")

# --- Part 2: compensation and sensitivity ---
A = 1.0        # mm, cell size
D_NOM = 0.30   # mm, target strut diameter
D_MEAS = 0.36  # mm, CT-measured built diameter
D90 = 0.045    # mm, powder D90

delta = (D_MEAS - D_NOM) / 2
d_cad = D_NOM - 2 * delta
rho_nom = 3 * math.pi * (D_NOM / 2) ** 2 / A**2   # slender-strut approximation
rho_meas = 3 * math.pi * (D_MEAS / 2) ** 2 / A**2
win_nom = A - D_NOM
win_built = A - D_MEAS

print()
print(f"Radial offset per side: {delta * 1000:.0f} um")
print(f"Compensated CAD diameter: {d_cad:.2f} mm")
print(f"Nominal relative density (slender-strut approx.): {rho_nom:.3f}")
print(f"Uncompensated as-built relative density: {rho_meas:.3f}")
print(f"Relative density increase: {100 * (rho_meas / rho_nom - 1):.1f} %")
print(f"Stiffness increase if E* scales with rho_r^2: "
      f"{100 * ((rho_meas / rho_nom) ** 2 - 1):.0f} %")
print(f"Pore window nominal / as-built: {win_nom:.2f} / {win_built:.2f} mm")
print(f"As-built window / D90: {win_built / D90:.1f}")
```

**Output**

```text
Total volume: 8.000 cm3
Part mass: 8.86 g
Max loose-powder mass if fully filled: 14.62 g
Powder-to-part mass ratio: 1.65
Min detectable filled fraction at 0.01 g resolution: 0.068 %

Radial offset per side: 30 um
Compensated CAD diameter: 0.24 mm
Nominal relative density (slender-strut approx.): 0.212
Uncompensated as-built relative density: 0.305
Relative density increase: 44.0 %
Stiffness increase if E* scales with rho_r^2: 107 %
Pore window nominal / as-built: 0.70 / 0.64 mm
As-built window / D90: 14.2
```

**Interpretation**

- If fully filled, the voids could hold about 1.65 times the mass of the lattice itself, so powder retention is a first-order effect on part mass, not a minor residual. A 0.01 g balance can detect a very small filled fraction through the change in mass, which supports cleaning-to-constant-mass as a sensitive verification method.
- A 0.06 mm diameter overbuild (20 %) raises relative density by 44 % and, for a bending-dominated lattice with $n=2$, nearly doubles the predicted stiffness. Uncompensated lattices therefore behave very differently from the design.
- Compensating the CAD strut diameter to 0.24 mm is a first iteration. The offset can depend on diameter, orientation, and location, so a second coupon build and CT measurement are needed to confirm the target.
- The slender-strut density formula neglects node overlap and overestimates density at higher volume fractions. It is used here only to show sensitivity, and CT-based measurements should be used for acceptance.
- The pore window shrinks as struts thicken, but the as-built window is still about 14 times the D90, which is consistent with a cleanable design under the heuristic given earlier. This margin must still be confirmed by cleaning trials, since cell tortuosity and powder bridging also matter.

---

### Application-Specific Considerations

| Application | Emphasis |
| --- | --- |
| Orthopedic and dental implants | Particulate cleanliness, pore size for bone ingrowth, fatigue of finished lattices, validated cleaning and sterilization, regulatory documentation |
| Aerospace lightweight structures | Volumetric CT acceptance, fatigue and damage tolerance, powder lifecycle control, traceability |
| Heat exchangers and flow components | Open flow passages, pressure-drop acceptance, internal surface roughness, blockage detection |
| Energy-absorbing structures (helmets, padding, impact parts) | Consistent cell geometry for repeatable crush response, powder-free cells in polymer lattices |
| Filters and porous media | Pore size distribution and permeability verification |
| Tooling and conformal-cooled inserts | Depowdering of internal channels and verification of unobstructed flow |

---

### Common Pitfalls and Best Practices

1. Do not assume the CAD lattice is the printed lattice. Print and measure coupons with the actual machine, alloy, and parameters, and use them to set compensation.
2. Design powder escape paths at the start. Adding holes late can alter stiffness, fixation, and fatigue behavior.
3. Clean before thermal treatment where possible, so powder does not sinter to struts.
4. Control cleaning energy. Compressed gas, blasting, and ultrasonics can all damage fine struts, so qualify settings on sacrificial samples.
5. Match CT voxel size to the feature being measured, and report segmentation method and uncertainty with every result.
6. Measure at several plate positions and orientations, since drift with position and strut angle is common.
7. Verify cleanliness quantitatively (constant mass, CT, flow) rather than by visual inspection alone.
8. Keep records that link the part to its powder lot, build file, parameters, post-processing record, and inspection data.
9. Feed inspection findings back into design rules and compensation tables so that each production cycle improves the next.

---

**Conclusion**

Lattice manufacturability, powder removal, and inspection form a closed loop. Design rules reduce the number of unprintable features, compensation brings as-built geometry closer to the design intent, planned escape paths and validated cleaning remove unfused feedstock, and tiered inspection (especially micro-CT, gravimetric checks, and functional tests) confirms that the delivered part matches the model. Because small geometric errors translate into large property errors, and because powder retention can add more mass than the lattice itself, each step needs quantitative control and documented validation for the specific material, machine, and application.

**Related Topics**

- Strut and TPMS lattice generation with implicit modeling
- Compensation and calibration methods for as-built lattice geometry
- Powder bed fusion parameter development for thin features
- Micro-CT image processing, segmentation, and measurement uncertainty
- Fatigue of additively manufactured lattice structures
- Surface finishing of lattices (chemical etching, electropolishing, abrasive flow)
- Cleaning validation and cleanliness standards for medical implants
- In-process monitoring and machine learning for defect detection in PBF
- Powder lifecycle management and reuse strategies
- Combustible metal powder safety and facility design