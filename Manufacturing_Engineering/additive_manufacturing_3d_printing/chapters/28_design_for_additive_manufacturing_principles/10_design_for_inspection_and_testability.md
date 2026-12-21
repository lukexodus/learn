## Design for Inspection and Testability


### Overview

**Design for Inspection and Testability (DFIT)** is the practice of shaping a part, its build layout, and its supporting features so that its geometry, integrity, and function can be verified at acceptable cost, with acceptable measurement uncertainty, and without destroying the part.

In Additive Manufacturing (AM), a family of processes that build parts layer by layer from 3D model data, DFIT carries more weight than in conventional manufacturing for three reasons:

- AM routinely produces internal channels, lattices, and fused assemblies that no probe or camera can reach.
- Volumetric flaws (porosity, lack of fusion, cracks, trapped powder) are intrinsic process risks rather than rare accidents.
- There is no fixed tooling history, so part quality depends on build-specific conditions that must be evidenced for each build or lot.

**Key Points**

- **Inspectability** is the ability of a verification method to physically reach, resolve, and interpret a feature.
- **Testability** is the ability to apply a load, pressure, flow, or signal to the part and measure a meaningful response.
- **Verification planning starts in design.** The inspection method decides what geometry is allowed, not the reverse.
- **Every critical requirement needs a named verification method**, a design provision enabling it, and a measurement capability sufficient for its tolerance.
- Typical values in this reference (roughness, tolerances, resolutions) are process-, material-, and machine-dependent and must be confirmed for the specific system.

### Why Additive Parts Are Hard to Inspect

| AM characteristic | Consequence for inspection and testing |
| --- | --- |
| Complex internal geometry (channels, cavities, lattices) | No line of sight for visual or tactile methods; volumetric methods or borescopes are required |
| High as-built surface roughness (for metal laser powder bed fusion, PBF-LB, often several to tens of µm Ra; varies by orientation and parameters) | Degrades ultrasonic coupling, traps penetrant, and adds uncertainty to optical and CT surface determination |
| Process-intrinsic volumetric defects | Surface inspection alone is insufficient; volumetric NDT (non-destructive testing) or in-situ evidence is needed |
| Anisotropic microstructure and properties | Ultrasonic attenuation varies with direction; mechanical coupons must match the build orientation of the part |
| Residual stress and distortion | Dimensional results change after plate removal, support removal, and heat treatment |
| Build-to-build and machine-to-machine variability | Requires witness coupons, build logs, and lot-level qualification evidence |
| Low volumes and high part value | Destructive sampling is expensive, which increases reliance on NDT and in-situ data |

### Defect Types and Detectability

| Defect | Typical character (process dependent) | Common detection routes |
| --- | --- | --- |
| Lack-of-fusion voids | Irregular, tens to hundreds of µm, often planar between layers | X-ray CT, in-situ monitoring, metallography on coupons |
| Gas and keyhole porosity | Near-spherical, roughly 10–100 µm | X-ray CT, Archimedes density, metallography |
| Cracks (solidification, strain-age, post-process) | Narrow opening, mm-scale length | Penetrant (surface-breaking), eddy current, ultrasonic, CT (limited by opening width) |
| Inclusions and foreign material | Contrast differs from the matrix | X-ray CT, radiography |
| Trapped or unfused powder in cavities | Volume-filling or partial | CT, mass check against a nominal model, borescope, flow test |
| Dimensional deviation and distortion | Systematic and local | Optical scanning, CMM, CT |
| Excess surface roughness, stair-stepping, adhered particles | Orientation-dependent | Profilometry, optical scanning, visual |

### Inspection and Test Method Landscape

| Method | What it evaluates | Geometric or access requirement | Design implication |
| --- | --- | --- | --- |
| Visual and borescope | Surface condition, support remnants, channel walls | Line of sight; probe diameter and bend radius | Provide straight or gently curved accessible paths and openings |
| Tactile CMM (coordinate measuring machine) | Dimensions and GD&T of accessible features | Stylus reach, stylus sphere smaller than the feature | Keep critical features reachable; provide datum pads |
| Structured-light and laser scanning | Full external geometry vs. CAD | Line of sight; matte or sprayed surface may be needed | Avoid deep, narrow pockets and shadowed regions |
| X-ray CT (computed tomography) | Internal and external geometry, porosity, inclusions | Limited X-ray path length; part must fit the field of view at the needed voxel size | Control wall thickness and size; design for ROI scans |
| Digital radiography | 2D projection of internal flaws | Access from at least two angles | Avoid overlapping thick sections hiding flaws |
| Ultrasonic testing (UT) | Subsurface flaws, thickness | Smooth coupling surface; known beam path | Provide machined, ideally parallel, scan surfaces |
| Eddy current (ET) | Surface and near-surface flaws in conductors | Probe access; limited penetration | Keep inspected surfaces smooth and accessible |
| Fluorescent penetrant (PT) | Surface-breaking flaws | Clean, open surface; low roughness | Plan machining or finishing of PT-critical surfaces |
| Magnetic particle (MT) | Surface and near-surface flaws | Ferromagnetic material only | Applicable to some steels; not to Ti or Ni alloys |
| Resonant ultrasound spectroscopy (RUS) | Whole-part vibration signature vs. a reference population | Part supported nearly freely | Part-to-part geometry consistency is required for meaningful comparison |
| Active thermography | Near-surface voids and delaminations | Surface access; thin sections | Keep inspected sections thin and uniform |
| Archimedes density | Bulk density of coupons or small parts | Part immersible, no surface-connected porosity trapping fluid | Use on witness coupons |
| Leak, pressure, flow tests | Containment, flow resistance | Ports and sealing surfaces | Build ports, seats, and fixtures into the design |
| Proof or mechanical tests | Strength, stiffness, fatigue | Grip, load, and fixture features | Provide load introduction features and extractable coupons |
| In-situ monitoring | Process signatures per layer | Sensor field of view over the build | Log part positions; align coordinate frames |

### Core Design Principles

#### Principle 1: Derive Inspection Requirements from Criticality

Classify each feature by consequence of failure and by what flaw size matters. For a surface flaw in a damage-tolerant design, linear elastic fracture mechanics gives a critical crack length:

$$a_c = \frac{1}{\pi}\left(\frac{K_{IC}}{Y\sigma}\right)^2$$

where $K_{IC}$ is the plane-strain fracture toughness, $\sigma$ is the applied stress, and $Y$ is a geometry factor. The inspection method must detect flaws much smaller than $a_c$ with demonstrated reliability. Fatigue-driven allowable flaw sizes are usually much smaller than $a_c$ and set the real detection target.

Reliability is expressed as **probability of detection (POD)**, the likelihood that a given method finds a flaw of size $a$. A common hit/miss model is:

$$\text{POD}(a) = \Phi\left(\frac{\ln a - \mu}{\sigma}\right)$$

where $\Phi$ is the standard normal cumulative distribution. The reported capability is often $a_{90/95}$, the flaw size detected with 90% probability at 95% confidence. If the required detectable size is below the method's $a_{90/95}$ for the geometry, the design must change (thinner section, machined surface, different method) or the part's criticality must be re-assessed.

#### Principle 2: Provide Physical Access

- **Line of sight:** Keep critical external features visible to scanners and reachable by CMM styli. Pockets with a depth-to-width ratio above roughly 3:1 commonly shadow optical systems (varies by sensor).
- **Probe access:** Check stylus length and shaft clearance against the feature. The stylus ball must be smaller than the smallest radius or hole to be measured.
- **Borescope access:** Internal channels intended for visual inspection need an opening larger than the scope diameter and bends gentle enough for the scope. Scope diameters range from sub-millimeter to several millimeters depending on the device.
- **Two-ended channels:** Prefer through-channels over blind dead ends. They allow borescope passes, flow and tracer-gas testing, and powder removal.

#### Principle 3: Build a Common Datum Strategy

A **datum** is a theoretical reference (plane, axis, point) from which dimensions are controlled. GD&T (Geometric Dimensioning and Tolerancing) uses datum reference frames, commonly constrained with a 3-2-1 scheme: three points define a primary plane, two a secondary line, and one a tertiary point, fixing six degrees of freedom.

- Use the **same datum scheme** for design, build orientation, post-machining, and final inspection so measurements are comparable across the chain.
- Place datum features on surfaces that will be machined (add stock), not on as-built downskin or support-contact surfaces.
- Add **fiducials**, such as precisely located spheres, cones, or flat pads, for scan and CT registration. Alignment by a reference point system (RPS) built on stable features is more repeatable than best-fit alignment on a distorted freeform surface.
- Keep fiducials on non-critical regions or on sacrificial tabs that are removed later.

#### Principle 4: Design Geometry for Volumetric Methods

For X-ray CT, the key constraint is attenuation. The Beer-Lambert law gives transmitted intensity through a homogeneous path of length $x$:

$$I = I_0 e^{-\mu x}$$

where $\mu$ is the linear attenuation coefficient, which depends on material and X-ray energy. Long paths through dense alloys (Ni, Ti, steel) cause photon starvation, beam hardening, and streak artifacts that hide small flaws.

- Limit the **maximum chord length** of critical regions. Where possible, reduce bulk (hollow, lightweight) in non-load-bearing zones.
- Avoid large differences in path length between rotation angles.
- Keep the critical region within the field of view at the target voxel size, or design for region-of-interest scanning.
- Add low-density, non-interfering fixturing features so the part can be mounted without overlapping the critical region.
- Where the part is too large to be penetrated, define cut-up coupons or reduced-scale features that experience the same build conditions.

CT geometry is summarized in the following diagram.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" role="img" aria-label="Cone-beam CT geometry (svg_diagram)">
<title>Cone-Beam CT Geometry (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" fill="currentColor">Cone-Beam CT Geometry (svg_diagram)</text>
<circle cx="70" cy="140" r="7" fill="currentColor" />
<text x="70" y="172" text-anchor="middle" font-size="12" fill="currentColor">X-ray source</text>
<line x1="70" y1="140" x2="570" y2="50" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="70" y1="140" x2="570" y2="230" stroke="currentColor" stroke-dasharray="4 3" />
<rect x="195" y="115" width="40" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="215" y="188" text-anchor="middle" font-size="12" fill="currentColor">Part (rotates)</text>
<rect x="570" y="40" width="10" height="200" fill="none" stroke="currentColor" stroke-width="2" />
<text x="575" y="260" text-anchor="middle" font-size="12" fill="currentColor">Detector</text>
<text x="400" y="145" text-anchor="middle" font-size="12" fill="currentColor">M = SDD / SOD, voxel ≈ p / M</text>
<line x1="70" y1="275" x2="215" y2="275" stroke="currentColor" />
<line x1="70" y1="268" x2="70" y2="282" stroke="currentColor" />
<line x1="215" y1="268" x2="215" y2="282" stroke="currentColor" />
<text x="142" y="268" text-anchor="middle" font-size="12" fill="currentColor">SOD</text>
<line x1="70" y1="298" x2="575" y2="298" stroke="currentColor" />
<line x1="70" y1="291" x2="70" y2="305" stroke="currentColor" />
<line x1="575" y1="291" x2="575" y2="305" stroke="currentColor" />
<text x="322" y="292" text-anchor="middle" font-size="12" fill="currentColor">SDD</text>
</svg>

Here SOD is the source-to-object distance, SDD is the source-to-detector distance, $M$ is geometric magnification, and $p$ is detector pixel pitch. The effective voxel size is approximately:

$$v \approx \frac{p}{M} = p\,\frac{\text{SOD}}{\text{SDD}}$$

A commonly cited rule of thumb is that a flaw should span roughly 2–3 voxels or more to be reliably detected. Actual detectability depends on contrast, noise, reconstruction, and flaw shape, so confirm it with a reference standard or a POD study.

#### Principle 5: Plan Surface Condition for Each Method

- **Ultrasonic:** Provide machined, flat or smoothly contoured coupling surfaces. A parallel back-wall greatly simplifies thickness and flaw interpretation.
- **Penetrant:** As-built roughness traps penetrant and produces false indications. Machining can also smear metal over tight cracks, so etching is sometimes specified afterward (confirm against the governing procedure).
- **Eddy current:** Penetration is limited by the electromagnetic skin depth:

$$\delta = \frac{1}{\sqrt{\pi f \mu \sigma}}$$

where $f$ is frequency, $\mu$ is magnetic permeability, and $\sigma$ is electrical conductivity. Lower frequency inspects deeper but with lower sensitivity to small surface flaws.

- **Optical and CT dimensional work:** Roughness and adhered particles make the surface definition threshold-dependent, which adds measurement uncertainty.
- Add **machining stock** to every surface that is critical for sealing, fatigue, or tight tolerance, and to every datum.

#### Principle 6: Internal Channels and Cavities

- Use self-supporting cross-sections (teardrop, diamond) to avoid internal supports that cannot be removed or inspected.
- Provide two or more openings and avoid blind pockets so powder can be removed and verified.
- Use **flow testing** as a functional acceptance check. For incompressible flow, the effective flow area is:

$$C_d A = \frac{\dot{m}}{\sqrt{2\rho\,\Delta P}}$$

where $\dot{m}$ is mass flow rate, $\rho$ is fluid density, and $\Delta P$ is pressure drop. Compare it to a qualified reference part to catch partial blockage, roughness shifts, and dimensional drift without needing line of sight.

- Use **pressure decay** for leak testing. For a constant-temperature volume $V$, the leak rate is approximately $Q \approx V\,\dfrac{\Delta P}{\Delta t}$.
- Where leak tightness is critical, design sealing faces and test-port seats that are machined after the build.

#### Principle 7: Lattices and Porous Structures

- Lattices are typically verifiable only by CT. Choose a voxel size giving at least several voxels across the strut diameter (commonly 3–5 or more; confirm with a reference artifact).
- As-built struts often deviate from nominal (partially fused particles, down-skin sag), so the measured effective strut diameter, not the CAD value, should be used to predict stiffness.
- Include lattice **test coupons** of identical unit-cell geometry for compression or fatigue testing in the same build.
- Keep an unlattice "skin" or frame in locations needed for datums and fixturing.

#### Principle 8: Powder Removal and Verification

- Provide drain and access holes sized for the powder and for the removal method (vibration, vacuum, compressed gas).
- Verify with a documented method: mass compared to the nominal mass from the model, CT, borescope, or flow test.
- For regulated applications, record the removal and verification evidence in the part traveler.

#### Principle 9: Witness Coupons and Test Artifacts

A **witness coupon** is a specimen built alongside the part to represent its material state. Plan these in the build layout:

- **Types:** density cubes, tensile bars, fatigue bars, metallography blocks, microstructure sections.
- **Orientation:** include the relevant orientations (e.g., X, Y, Z, and 45°), because anisotropy makes properties orientation-dependent.
- **Location:** distribute across the plate (near gas inlet, outlet, corners, center) to capture spatial variation.
- **Section similarity:** match the coupon's thickness and thermal history to the part's critical sections.
- **Attached coupons:** cut-off tabs or integral coupons on the part experience nearly identical conditions to the part. [Inference] They are generally more representative than plate-level coupons, but they add post-processing steps.

**Geometric test artifacts** (standardized shapes with known features) help verify system accuracy and resolution. ISO/ASTM 52902 addresses artifacts for geometric capability assessment.

#### Principle 10: Integral Test and Handling Features

- **Test ports:** tapped or sealing-seat ports for pressure and leak tests, designed to be machined after build.
- **Instrumentation features:** flats for strain gauges, wells for thermocouples, and clearance for sensor leads.
- **Load introduction features:** grip tabs, threaded bosses, or bearing pads that apply test loads without compromising the test section.
- **Fixture interfaces:** repeatable locating features (pins, flats) that match the inspection and test fixtures.

#### Principle 11: Marking and Traceability

- Add serial and build identifiers (alphanumeric or data-matrix codes) in non-critical, low-stress regions, with enough depth and contrast to survive finishing.
- Link each part to its build ID, plate position, powder lot, machine, parameter set, and post-process records.
- Preserve the plate position map, because in-situ monitoring and coupon results are only useful if they can be traced back to part locations.

#### Principle 12: Compatibility with In-Situ Monitoring

In-situ monitoring captures process signatures (melt pool emissions, layerwise optical images, thermal images, acoustic data) during the build.

- Store data in a coordinate frame registered to the part so flagged regions map to CAD and to CT results.
- Correlate in-situ anomalies with CT or destructive findings to set meaningful alarm thresholds.
- Features such as thin walls, sharp overhangs, and small islands often cause signature variation. Know where these are so reviewers can interpret anomalies.
- [Inference] In-situ monitoring is generally treated as complementary evidence rather than a replacement for post-build NDT unless the specific correlation has been validated for that material and defect type.

#### Principle 13: Tolerance and Measurement Capability

- Specify tolerances that the measurement system can verify. The **test uncertainty ratio** is:

$$\text{TUR} = \frac{T}{U}$$

where $T$ is the ± tolerance and $U$ is the expanded measurement uncertainty (commonly $k=2$). A ratio of 4:1 or better is a common target. For a ±0.10 mm tolerance, this implies $U \le 25$ µm.

- Distinguish **as-built tolerances** (commonly on the order of tenths of a millimeter for metal PBF, varying with size, material, and process) from **machined tolerances** achievable on datum and critical surfaces.
- Use process capability for repeated features:

$$C_{pk} = \min\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

where USL and LSL are the upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ the standard deviation.

- Embed inspection requirements in the digital model using model-based definition (PMI annotations in formats such as STEP AP242) and exchange results in a format such as QIF (Quality Information Framework).

### Inspection Sequencing Across the Process Chain

Part state changes at each post-process step, so the point of inspection matters:

- **After stress relief, before plate removal:** dimensional scan captures distortion before it is released by cutting.
- **After support removal:** verify support remnants and powder removal.
- **After HIP (hot isostatic pressing):** HIP closes internal voids not connected to the surface but does not close surface-connected pores, so volumetric inspection after HIP reflects the delivered state. [Inference] CT before HIP can still be useful for process feedback.
- **After final machining and finishing:** penetrant, eddy current, and critical dimensional checks, because machining and etching change surface condition.
- **Final functional tests:** leak, pressure, flow, and proof tests on the finished part.

```mermaid
flowchart TD
    A["Define criticality and flaw tolerance"] --> B["Select inspection methods per feature"]
    B --> C["Design access, datums, and test features"]
    C --> D["Plan witness coupons and build layout"]
    D --> E["Build with in-situ monitoring"]
    E --> F["Stress relief and dimensional scan"]
    F --> G["Plate removal and support removal"]
    G --> H["Powder removal verification"]
    H --> I["HIP and heat treatment"]
    I --> J["Machining of datums and critical surfaces"]
    J --> K["Final NDT, metrology, and functional tests"]
    K --> L{"Accept?"}
    L -- "Yes" --> M["Release with traceable record"]
    L -- "No" --> N["Disposition and design feedback"]
    N --> B
```

### Worked Examples

**Example 1: CT Planning for a Bracket**

Illustrative values; the real $\mu$ depends on material and X-ray spectrum.

Given an effective $\mu = 1.0\ \text{cm}^{-1}$, a 30 mm path gives:

$$\frac{I}{I_0} = e^{-1.0 \times 3} \approx 0.050$$

A 60 mm path gives:

$$\frac{I}{I_0} = e^{-1.0 \times 6} \approx 0.0025$$

Doubling the path length squares the attenuation factor, reducing transmitted signal twentyfold in this case. This is why oversized bulk in a CT-critical region causes severe artifacts.

Voxel and field-of-view check: detector pixel pitch $p = 0.2$ mm with 2000 pixels across (400 mm wide), SOD = 100 mm, SDD = 800 mm.

$$M = \frac{800}{100} = 8, \qquad v \approx \frac{0.2}{8} = 0.025\ \text{mm} = 25\ \mu\text{m}$$

The field of view at the part is about $400/8 = 50$ mm. Using the 2–3 voxel rule of thumb, detectable flaws are on the order of 50–75 µm. A 90 mm wide part would not fit at this voxel size without stitching, offset scanning, or a coarser voxel, so the design should either shrink the critical region or define a smaller coupon.

**Example 2: Flow Acceptance of an Internal-Channel Nozzle**

A reference nozzle passes water ($\rho = 1000\ \text{kg/m}^3$) at $\dot{m} = 0.05$ kg/s with $\Delta P = 200$ kPa:

$$C_d A = \frac{0.05}{\sqrt{2 \times 1000 \times 2\times10^{5}}} = \frac{0.05}{2\times10^{4}} = 2.5\times10^{-6}\ \text{m}^2 = 2.5\ \text{mm}^2$$

With a ±3% acceptance band, production parts must measure between 2.425 and 2.575 mm². Parts outside the band are dispositioned (e.g., CT or borescope review for blockage, roughness, or dimensional drift). This works only if the design includes inlet and outlet interfaces that seal repeatably during testing.

**Example 3: Eddy Current Skin Depth**

For a titanium alloy with conductivity $\sigma \approx 5.8\times10^{5}$ S/m, $\mu \approx \mu_0 = 4\pi\times10^{-7}$ H/m, and $f = 100$ kHz:

$$\delta = \frac{1}{\sqrt{\pi \times 10^{5} \times 4\pi\times10^{-7} \times 5.8\times10^{5}}} \approx 2.1\ \text{mm}$$

Flaws deeper than a few skin depths are poorly detected, so ET is suited to surface and near-surface flaws and must be paired with other methods for deeper regions.

**Example 4: Feature Verification Matrix**

| Feature | Requirement | Method | Design provision |
| --- | --- | --- | --- |
| Sealing face | Flatness 0.05 mm, no surface-breaking cracks | CMM, PT | Machining stock; accessible face; machined datum |
| Internal coolant channel | Unobstructed, ΔP within band | Flow test, CT sample | Through-channel; port seats |
| Lattice region | Effective strut size within tolerance | CT, compression coupons | Lattice coupons in same build; unlattice fixturing frame |
| Fatigue-critical fillet | Flaw below target size | CT after HIP, PT after machining | Fillet geometry reachable; CT chord limit |
| Part identity | Traceable serial | Visual or code reader | Marked on a low-stress pad |

### Design Review Checklist

- Is every critical requirement paired with a named verification method and acceptance criterion?
- Is the method's detectable flaw size (POD-based) below the required size for the geometry and surface condition?
- Are datums machined, accessible, and consistent across design, build, and inspection?
- Is the CT chord length, field of view, and fixturing compatible with the voxel size needed?
- Do all internal features have an inspection or functional-test route?
- Are powder removal paths provided and verifiable?
- Is stock allowance included for every surface that requires machining, PT, UT, or sealing?
- Are witness coupons planned for the relevant orientations, locations, and sections?
- Are test ports, load features, and fixture interfaces defined?
- Is traceability marking placed on a non-critical area?
- Is measurement uncertainty compatible with tolerance (TUR)?
- Is inspection sequenced after the process step that determines the delivered state?

### Common Pitfalls

- **Designing unverifiable internal features:** a feature that cannot be measured, imaged, or flow-tested cannot be qualified.
- **Assuming CT can see everything:** thick, dense sections degrade image quality, and small tight cracks may be invisible if their opening is below the voxel size.
- **Applying PT to as-built surfaces:** roughness causes false calls and masks real flaws.
- **Inspecting before the delivered state exists:** dimensions and defect populations change after stress relief, HIP, and machining.
- **Misplaced coupons:** coupons that do not share orientation, section thickness, or plate region with the part may not represent it.
- **Datum drift between processes:** different datum schemes in build, machining, and inspection cause apparent deviations.
- **Over-tolerancing:** specifying tolerances tighter than the measurement system can verify produces unresolved disputes.

### Relevant Standards and Documents

Verify scope and current editions before relying on any of these:

- ISO/ASTM 52900: AM terminology
- ISO/ASTM 52902: test artifacts for geometric capability assessment
- ISO/ASTM 52909: orientation and location dependence of mechanical properties for metal PBF
- ISO/ASTM 52920 and 52930: qualification of AM processes, quality requirements, and installation and operation qualification
- ASTM F3122: evaluating mechanical properties of metal AM materials
- ASTM E3166: NDE of metal AM aerospace parts after build
- ASTM E1441 and E1570: CT guidance and practice
- ANSI/DMSC QIF: quality information exchange format

### Conclusion

Design for Inspection and Testability treats verification as a design input. Criticality and detectable flaw size drive the choice of methods. Those methods drive the geometry through access, path length, surface condition, datums, ports, and coupons. Measurement capability and the point in the process chain at which a part is inspected determine whether the evidence actually represents the delivered part. Parts designed this way are cheaper to qualify, easier to accept, and produce data that feeds back into design and process improvement.

**Next Steps**

- Create a feature-level verification matrix for a current part.
- Run a CT feasibility check (path length, voxel size, field of view) on its critical region.
- Define a coupon layout and a datum scheme shared across build, machining, and inspection.

**Related Topics**

- Probability of Detection (POD) studies for AM NDT
- X-ray computed tomography parameter selection and artifact reduction
- In-situ process monitoring and defect correlation
- GD&T and datum strategy for additively manufactured parts
- Model-based definition and QIF for AM quality data
- Powder removal design and verification
- Lattice structure characterization
- Witness coupon design and mechanical property qualification
- Post-processing sequence design (stress relief, HIP, machining)
- Measurement uncertainty and gage capability for AM metrology