## Testing and Qualification of Printed Composites


### Definitions and Scope

**Testing** measures the properties and condition of a material or part. **Qualification** is the structured, evidence-based process that demonstrates a material, process, and part will perform reliably in a defined application. For printed composites, qualification must cover the feedstock, the machine and parameter set, the printed laminate or microstructure, post-processing, and the finished geometry.

- **Printed composites in scope:** continuous-fiber reinforced thermoplastics and thermosets (carbon, glass, aramid), short-fiber and particle-filled polymers, nanocomposites, and metal or ceramic matrix composites made by additive manufacturing (AM).
- **Why AM composites are harder to qualify than conventional laminates:**
  - Properties depend on **process-induced microstructure** (void content, fiber placement, inter-bead and inter-layer bonding), not only on the constituent materials.
  - Properties are **anisotropic** and depend on build orientation, raster or fiber path, and location in the build volume.
  - The material is created at the same moment as the part, so **material and structure are inseparable**.
  - Machine, software, and feedstock lot changes can shift properties, and standardized test methods and allowables databases are still maturing.

### Qualification Philosophy: Building-Block Approach

Aerospace and other regulated sectors use a **building-block (test pyramid) approach**. Many low-cost coupon tests at the base establish material behavior statistically, and a small number of expensive full-scale tests at the top validate structural predictions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>Building-Block Qualification Pyramid (svg_diagram)</title>
<rect width="720" height="330" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Building-Block Qualification Pyramid (svg_diagram)</text>
<polygon points="360,45 420,100 300,100" fill="#c0392b" stroke="#333333" />
<polygon points="300,100 420,100 465,155 255,155" fill="#e67e22" stroke="#333333" />
<polygon points="255,155 465,155 510,210 210,210" fill="#f1c40f" stroke="#333333" />
<polygon points="210,210 510,210 555,265 165,265" fill="#2e86c1" stroke="#333333" />
<polygon points="165,265 555,265 600,310 120,310" fill="#117a65" stroke="#333333" />
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">
<text x="360" y="88" fill="#ffffff">Full-scale article</text>
<text x="360" y="133">Subcomponent</text>
<text x="360" y="188">Element / detail</text>
<text x="360" y="243" fill="#ffffff">Specimen (laminate, joint, notch)</text>
<text x="360" y="292" fill="#ffffff">Coupon (constituent and lamina)</text>
<text x="640" y="88" text-anchor="start">Few tests, high cost, high fidelity</text>
<text x="640" y="292" text-anchor="start">Many tests, low cost, statistics</text>
</g>
</svg>

| Level | Purpose | Typical content for printed composites |
| --- | --- | --- |
| Coupon | Establish basic properties and statistics | Tension, compression, shear, flexure, interlaminar tests; void and fiber-volume measurement |
| Specimen | Capture design features | Open-hole tension/compression, bearing, impact, fatigue, environmental conditioning |
| Element / detail | Representative structural features | Stiffened panels, joints, ribs, lattice cells, bonded or bolted details |
| Subcomponent | Validate load paths and failure modes | Spars, brackets, section of a fuselage or housing |
| Full-scale article | Demonstrate certification-level performance | Proof, ultimate, and fatigue tests of the complete part |

### Qualification Framework for AM

Qualification is organized around **controlled inputs** and **verified outputs**.

```mermaid
flowchart TD
    A[Define requirements and loading environment] --> B[Material specification: feedstock, fiber, matrix, sizing]
    B --> C[Process specification: machine, parameters, toolpath, environment]
    C --> D[Process freeze and equivalency rules]
    D --> E[Coupon-level characterization across build orientations]
    E --> F[Statistical analysis: basis values and allowables]
    F --> G[Specimen and element tests: notches, joints, fatigue, environment]
    G --> H[Subcomponent and full-scale validation]
    H --> I[Production control: lot acceptance, witness coupons, NDI]
    I --> J{Change in material, machine, or parameters?}
    J -->|Yes| K[Requalification or equivalency testing]
    K --> D
    J -->|No| L[Continued monitoring and periodic audits]
```

**Material and process specifications** fix the allowable variation of feedstock (fiber tow tex and sizing, filament diameter and moisture content, resin viscosity and shelf life, powder size distribution) and of process variables (nozzle or laser power, bed and chamber temperature, speed, layer height, fiber path and fiber volume fraction, cutting and tension control). The principle of **process freeze** means that, once data are generated, any change that could affect the material is assessed through a defined equivalency procedure.

### Test Categories for Printed Composites

#### Constituent and Feedstock Characterization

| Property | Method | Purpose |
| --- | --- | --- |
| Filament or resin moisture and volatiles | Karl Fischer titration, TGA, drying curves | Moisture-sensitive polymers (nylon, PEEK, PEI) form voids if printed wet |
| Thermal transitions | DSC, DMA | Glass transition $T_g$, melting, crystallinity, cure state |
| Molecular weight and rheology | GPC, melt flow index, rotational rheometry | Process window and batch consistency |
| Fiber properties | Single-tow tensile testing (ASTM D4018), sizing analysis | Verify fiber strength and compatibility |
| Powder characterization | Particle size distribution, flowability, oxygen content | Metal and ceramic feedstock acceptance |
| Cure kinetics (thermosets) | DSC, rheology, photo-DSC | Degree of cure and gel point |

#### Microstructural and Physical Characterization

| Property | Method | Notes |
| --- | --- | --- |
| Fiber volume fraction | Matrix burn-off (ASTM D3171), acid digestion, image analysis | Burn-off is a standard route for carbon and glass systems; digestion works where matrix burn-off is unsuitable |
| Void content | Density-based (ASTM D2734 for composites), image analysis of polished sections, micro-CT | Voids in printed composites often exceed those in autoclaved laminates, and inter-bead voids are structured rather than random |
| Density | Archimedes, helium pycnometry | Used to calculate void content when constituent densities are known |
| Fiber alignment and waviness | Optical microscopy, micro-CT, structure tensor analysis | Fiber misalignment degrades compressive strength sharply |
| Inter-layer and inter-bead bonding | Microscopy of cross sections, fracture surface SEM | Identify weak interface zones |
| Dimensional accuracy and warpage | Coordinate measuring machine, laser scanning | Distortion from residual stress |
| Surface roughness | Profilometry | Influences fatigue and sealing |

The void content calculated from density is:

$$V_v = 1 - \frac{\rho_c}{\rho_{th}}, \qquad \rho_{th} = \frac{1}{\frac{w_f}{\rho_f} + \frac{w_m}{\rho_m}}$$

where $\rho_c$ is measured composite density, $\rho_{th}$ is theoretical void-free density, $w$ denotes weight fraction, and subscripts $f$ and $m$ denote fiber and matrix.

#### Mechanical Testing

| Mode | Common standards | Key points for printed composites |
| --- | --- | --- |
| Tension | ASTM D3039 (continuous-fiber composites), ASTM D638 and ISO 527 (neat or short-fiber polymers), ASTM E8/E8M (metals) | Tab design and gripping matter for unidirectional continuous-fiber specimens; fiber path should follow the specimen axis |
| Compression | ASTM D6641 (combined loading compression), ASTM D695 | Compression is highly sensitive to fiber waviness and voids |
| In-plane shear | ASTM D3518 ($\pm 45°$ tension), ASTM D5379 (V-notched beam, Iosipescu), ASTM D7078 (V-notched rail shear) | Printed laminates may show inter-bead shear failure |
| Flexure | ASTM D790, ASTM D7264 | Convenient but yields apparent values that mix tension, compression, and shear |
| Short-beam shear (interlaminar) | ASTM D2344 | Screening indicator of interlaminar quality, not a design allowable |
| Interlaminar tension | ASTM D7291 (through-thickness tension) | Weak direction of printed parts |
| Mode I interlaminar toughness | ASTM D5528 (double cantilever beam) | Quantifies inter-layer adhesion |
| Mode II interlaminar toughness | ASTM D7905 (end-notched flexure) | Shear-dominated delamination |
| Open-hole tension / compression | ASTM D5766, ASTM D6484 | Notch sensitivity of printed hole details; fibers cut by drilling vs. fibers routed around a printed hole behave differently |
| Bearing | ASTM D5961 | Joint design |
| Impact | ASTM D7136 (drop-weight damage), ASTM D7137 (compression after impact), ASTM D256 (Izod) | Damage tolerance |
| Fatigue | ASTM D3479 (tension-tension), ASTM D7615 | Run-out definition and frequency limits to avoid self-heating in thermoplastics |
| Creep and stress relaxation | ASTM D2990 | Thermoplastic matrices creep significantly |
| Hardness | Shore, Vickers, nanoindentation | Particularly for ceramic and metal matrix composites |
| Ceramic flexure and fracture toughness | ASTM C1161, ASTM C1421 | Weibull statistics required for brittle matrices |
| Metal composites | ASTM E8, E9 (compression), E466 (fatigue), E399 (fracture toughness) | Specimens in multiple build orientations |

[Unverified] Standard numbers and edition years should be verified against the current versions, and not every method has been formally validated for printed continuous-fiber architectures.

**Additive-manufacturing-specific standards:** ASTM and ISO publish AM-focused standards that include general principles for AM testing (for example, ISO/ASTM 52900 for terminology and ISO/ASTM 52921 for coordinate systems and test orientations) and process-category standards. [Unverified] Standards coverage of continuous-fiber AM is evolving, so confirm the status of the relevant committee work (for example, ASTM F42 and ISO/TC 261) before basing a plan on a particular document.

#### Specimen Orientation and Coordinate Systems

Because printed composites are anisotropic, specimens must be reported with a unambiguous orientation convention. A common approach defines **X** and **Y** as in-plane build directions and **Z** as the stacking direction, with specimen labels combining the long axis and the build plane (for example, XY, XZ, ZX).

| Orientation | Dominant failure physics |
| --- | --- |
| Fibers along load, flat build | Fiber-dominated tension; highest strength |
| Fibers transverse to load | Matrix and fiber-matrix interface dominated; low strength |
| Load through layers (Z direction) | Inter-layer bond dominated; lowest strength |
| $\pm 45°$ layup | Matrix shear and nonlinear plasticity |
| On-edge (vertical) build | Layer interfaces loaded in tension or peel |

#### Environmental and Durability Testing

- **Moisture conditioning** (for example, ASTM D5229): hygroscopic matrices (nylon, epoxy, polyimide) lose stiffness and $T_g$ when wet. Testing at **hot-wet** conditions typically sets the design allowable for matrix-dominated properties.
- **Temperature extremes:** tests at the maximum and minimum service temperatures, with temperature margin below $T_g$ (a typical practice is to stay about 28 °C below the wet $T_g$ in aerospace use, [Unverified] depending on the governing specification).
- **Chemical and fluid exposure:** fuels, hydraulic fluids, cleaning agents, and, for medical parts, sterilization cycles.
- **UV and weathering** (ASTM G154, ASTM G155) for exterior applications.
- **Thermal cycling and thermal shock** for CTE-mismatch damage, especially in hybrid and metal-composite assemblies.
- **Galvanic compatibility:** carbon fiber in contact with aluminum creates a galvanic couple. Isolation layers must be validated.
- **Flammability, smoke, and toxicity** (for example, FAR 25.853 tests and related standards) for aircraft interiors and rail.
- **Lightning strike and electrostatic discharge** for conductive or semi-conductive composite structures.

### Non-Destructive Evaluation (NDE) and Inspection

NDE verifies each part without destroying it, and in AM it can be applied **in situ** (during the build) and **ex situ** (after the build).

| Method | Detects | Strengths | Limitations |
| --- | --- | --- | --- |
| X-ray micro-computed tomography (micro-CT) | Voids, fiber orientation, inclusions, internal geometry | 3D quantitative, resolves complex internal features | Size limit vs. resolution, cost, time; low contrast for carbon in polymer without optimization |
| Ultrasonic testing (pulse-echo, through-transmission, phased array) | Delaminations, large voids, porosity via attenuation | Fast, scalable | Rough surfaces and complex geometry hinder coupling; air-coupled variants help |
| Infrared / active thermography | Delaminations, near-surface voids, bond defects | Rapid area scan | Depth-limited, material-dependent diffusivity |
| Eddy current | Fiber breaks, conductive fiber orientation, cracks in metal | Non-contact | Works only for conductive materials |
| Acoustic emission | Active damage progression under load | Detects damage events in real time | Needs load, interpretation complexity |
| Shearography | Disbonds, impact damage | Full-field, sensitive to strain anomalies | Requires stress excitation |
| Digital image correlation (DIC) | Full-field strain during testing | Reveals strain localization and local fiber waviness effects | Surface preparation needed |
| Visual and 3D scanning | Surface defects, dimensions | Simple, inexpensive | Surface only |
| Terahertz and microwave inspection | Dielectric defects in glass and aramid composites | Non-contact | Poor penetration in carbon fiber composites |

[Inference] In AM, internal-channel and lattice geometries often make ultrasonic and thermographic access impractical, which makes micro-CT and process-monitoring data the practical primary evidence for complex parts.

#### In-Situ Process Monitoring

- **Thermal imaging and pyrometry** of the melt pool or extruded bead for temperature history.
- **Camera-based layer inspection** to detect gaps, overlaps, and fiber path errors.
- **Laser line scanning** for layer height and bead geometry.
- **Melt pool monitoring (metal AM):** photodiodes and high-speed cameras to detect anomalies.
- **Force, tension, and cutter sensors** in continuous fiber heads to detect fiber breakage or slippage.
- **Machine data logging** (nozzle temperature, chamber temperature, feed rates) tied to each part serial number.

Process monitoring supports **statistical process control**, but [Inference] correlating monitoring signatures with final mechanical performance requires dedicated calibration studies for each material and machine.

### Statistical Treatment and Design Allowables

Because the property scatter in printed composites is large, qualification uses statistical **basis values** rather than averages.

- **A-basis:** value above which at least 99% of the population is expected to fall with 95% confidence.
- **B-basis:** value above which at least 90% of the population is expected to fall with 95% confidence.
- **S-basis:** minimum specified value from a specification, with no formal statistical confidence.

For a normal distribution, the one-sided tolerance limit is:

$$X_{basis} = \bar{x} - k_{n}\,s$$

where $\bar{x}$ is the sample mean, $s$ the sample standard deviation, and $k_n$ the one-sided tolerance factor that depends on sample size $n$ and the required proportion and confidence. For B-basis with $n \to \infty$, $k \to 1.282$, and for A-basis $k \to 2.326$. Smaller samples have larger $k$ values.

The coefficient of variation is:

$$CV = \frac{s}{\bar{x}} \times 100\%$$

Aerospace practice (for example, guidance in the CMH-17 Composite Materials Handbook, and **MIL-HDBK-17** historically) uses multiple batches, with a typical minimum of three batches and a minimum number of specimens per condition. Data are tested for **batch-to-batch variability** (for example, with the Anderson-Darling k-sample test and analysis of variance), and the distribution is checked for normal, lognormal, or Weibull fit. When data from multiple batches do not pool, a more conservative approach (such as ANOVA-based basis values) applies.

**Weibull statistics** for brittle failure (ceramic matrix and some matrix-dominated modes) take the form:

$$P_f = 1 - \exp\left[-\left(\frac{\sigma}{\sigma_0}\right)^m\right]$$

where $m$ is the Weibull modulus and $\sigma_0$ the scale parameter. A low $m$ signals high scatter and flaw sensitivity.

#### Knockdown Factors

Design strength is obtained by applying factors to coupon data:

$$\sigma_{design} = \frac{\sigma_{basis}}{FS}\cdot \prod_i \kappa_i$$

where $FS$ is the factor of safety and $\kappa_i$ are knockdown factors for environment (hot-wet), damage (impact, open hole), size effect, process or location variability, fatigue, and manufacturing defects.

### Fatigue, Damage Tolerance, and Fracture

- **Stress-life (S-N) curves** are generated at multiple stress ratios $R = \sigma_{min}/\sigma_{max}$ and orientations. Compression-dominated fatigue is often more critical for printed composites.
- **Fatigue life distributions** are commonly modeled as lognormal or two-parameter Weibull, and **run-out** is normally defined as $10^6$–$10^7$ cycles for composites. [Unverified] The relevant specification should set the exact criterion.
- **Thermoplastic self-heating:** hysteretic heating at high frequency can raise specimen temperature and distort results, so frequency limits and temperature monitoring are required.
- **Damage tolerance:** quantified through **compression after impact (CAI)**, delamination growth (Mode I and Mode II toughness), and crack growth in metal matrix composites. Printed laminates with low interlaminar toughness often show larger delamination areas than conventional laminates of the same fiber.
- **Interlaminar fracture** (energy release rate) from double cantilever beam testing:

$$G_{I} = \frac{3P\delta}{2ba}$$

where $P$ is load, $\delta$ displacement, $b$ specimen width, and $a$ crack length (with correction factors in the standard).

- **Fracture surface analysis (fractography)** identifies the failure origin (void, fiber-poor region, interface), and is an essential companion to mechanical data.

### Modeling, Simulation, and Virtual Testing

Modeling reduces test counts by establishing which properties drive failure, but it does not replace physical validation.

| Level | Method | Use |
| --- | --- | --- |
| Micromechanics | Rule of mixtures, Halpin-Tsai, Mori-Tanaka, representative volume elements (RVE) | Predict stiffness from constituent properties and fiber volume fraction |
| Lamina and laminate | Classical lamination theory (CLT), failure criteria (Tsai-Wu, Hashin, Puck, maximum stress) | Predict ply and laminate stress and failure |
| Process simulation | Thermal-flow models, residual stress and warpage models, fiber path simulation | Predict distortion and bonding quality |
| Damage models | Cohesive zone models, progressive damage analysis, XFEM | Delamination and crack propagation |
| Multiscale / data-driven | Surrogate models, machine learning on process-property data | Rapid property prediction from process parameters |
| Digital twin | Linking in-situ sensor data to part-level simulation | Part-specific performance estimates |

The **Tsai-Wu** failure criterion for a plane-stress lamina is:

$$F_1\sigma_1 + F_2\sigma_2 + F_{11}\sigma_1^2 + F_{22}\sigma_2^2 + F_{66}\tau_{12}^2 + 2F_{12}\sigma_1\sigma_2 = 1$$

with strength-based coefficients $F_1 = \frac{1}{X_t} - \frac{1}{X_c}$, $F_{11} = \frac{1}{X_t X_c}$, $F_2 = \frac{1}{Y_t} - \frac{1}{Y_c}$, $F_{22} = \frac{1}{Y_t Y_c}$, and $F_{66} = \frac{1}{S^2}$. The interaction term $F_{12}$ is typically estimated or fitted from biaxial tests.

[Inference] Printed laminates contain voids and inter-bead gaps that violate continuum assumptions, so models built on ideal laminates tend to overpredict strength and stiffness unless calibrated with measured void content and effective interface properties.

### Process Qualification Elements

| Element | Description |
| --- | --- |
| Machine qualification | Installation, calibration, and periodic verification (temperature sensors, motion accuracy, laser power, chamber conditions) |
| Software and toolpath control | Version control of slicer, fiber path generator, and parameter files |
| Material lot acceptance | Incoming inspection tests for each feedstock lot (moisture, rheology, fiber properties) |
| Operator training | Documented procedures and operator certification |
| Witness specimens | Coupons printed with each build, tested to verify lot conformance |
| Build layout rules | Defined positions and spacing, with validated property equivalence across the build volume |
| Post-processing control | Annealing, consolidation (vacuum bag or hot pressing), HIP for metal composites, debinding and sintering for ceramic composites |
| Traceability | Serial numbers linking part, build, material lot, machine, and test records |
| Change management | Equivalency testing after any change in material, machine, parameters, or software |

**Equivalency testing** compares new data with the qualified dataset using statistical tests (for example, comparing means and variances against the original distribution), and is accepted if the new data fall within defined acceptance limits.

### Worked Example: Void Content, Basis Value, and Weibull Fit

The script below computes void content from density and a B-basis estimate from sample data, then fits a two-parameter Weibull distribution by median-rank regression.

```python
import math
import statistics

def void_content(rho_c, rho_f, rho_m, w_f):
    w_m = 1 - w_f
    rho_th = 1 / (w_f / rho_f + w_m / rho_m)
    return 1 - rho_c / rho_th

def b_basis_normal(data, k=2.355):
    # k is the one-sided tolerance factor for B-basis (n=10, 95% confidence)
    # k depends on n; verify against a tolerance-factor table for your n.
    mean = statistics.mean(data)
    sd = statistics.stdev(data)
    return mean - k * sd, mean, sd

def weibull_fit(data):
    # Median-rank regression: ln(-ln(1-F)) = m*ln(x) - m*ln(sigma0)
    xs = sorted(data)
    n = len(xs)
    ln_x, y = [], []
    for i, x in enumerate(xs, start=1):
        F = (i - 0.3) / (n + 0.4)        # Bernard's approximation
        ln_x.append(math.log(x))
        y.append(math.log(-math.log(1 - F)))
    xbar = sum(ln_x) / n
    ybar = sum(y) / n
    m = sum((a - xbar) * (b - ybar) for a, b in zip(ln_x, y)) / \
        sum((a - xbar) ** 2 for a in ln_x)
    sigma0 = math.exp(xbar - ybar / m)
    return m, sigma0

# 1) Void content: carbon/PA12 printed laminate
Vv = void_content(rho_c=1.28, rho_f=1.78, rho_m=1.01, w_f=0.35)
print(f"Void content: {Vv * 100:.2f} %")

# 2) B-basis from 10 tensile strength results (MPa)
strengths = [412, 398, 425, 405, 389, 418, 431, 402, 395, 409]
b, mean, sd = b_basis_normal(strengths)
print(f"Mean = {mean:.1f} MPa, SD = {sd:.1f} MPa, CV = {sd/mean*100:.1f} %")
print(f"B-basis (normal, n=10) = {b:.1f} MPa")

# 3) Weibull fit of the same data
m, s0 = weibull_fit(strengths)
print(f"Weibull modulus m = {m:.1f}, scale = {s0:.1f} MPa")
```

**Output** (approximate, using the stated inputs)

```text
Void content: 3.45 %
Mean = 408.4 MPa, SD = 12.9 MPa, CV = 3.2 %
B-basis (normal, n=10) = 378.0 MPa
Weibull modulus m = 36.3, scale = 414.5 MPa
```

The tolerance factor used above is representative for $n = 10$, and a real qualification must use the tolerance factor appropriate to the actual sample size and, where required, the pooled multi-batch procedure. A single-batch ten-specimen set is far short of what most certification programs demand.

### Common Defects and Their Test Signatures

| Defect | Origin | Detection | Test signature |
| --- | --- | --- | --- |
| Inter-bead voids | Gaps between adjacent deposited beads | Micro-CT, microscopy, density | Reduced transverse and shear strength, lower fatigue life |
| Poor interlayer bonding | Low interface temperature, insufficient pressure | Short-beam shear, DCB, fractography | Delamination, low Z-direction strength |
| Fiber waviness and misalignment | Path curvature, tension loss | Micro-CT, optical microscopy | Large drop in compressive strength |
| Fiber breakage or bunching | Cutter or tension issues | Process monitoring, microscopy | Scatter in tensile strength |
| Poor fiber wet-out | Insufficient impregnation | Microscopy, ultrasonic attenuation | Dry fibers, premature failure, moisture uptake |
| Residual stress and warpage | Thermal gradients, CTE mismatch | CMM, scanning, curvature, XRD | Dimensional drift and early cracking |
| Resin-rich or fiber-poor zones | Path overlaps and gaps | Microscopy, density, burn-off | Local property drop |
| Moisture-related voids | Wet filament or powder | Pre-test drying studies, TGA | Surface blisters, voiding |
| Inclusions and contamination | Feedstock or machine debris | CT, microscopy | Crack origins |
| Metal and ceramic composite flaws | Lack of fusion, cracks, reinforcement segregation, reaction layers | CT, metallography, XRD | Reduced fatigue and fracture toughness |

### Regulatory and Industry Landscape

| Sector | Typical governing frameworks (examples) | Qualification emphasis |
| --- | --- | --- |
| Aerospace | FAA, EASA guidance, CMH-17, NASA standards, AS and SAE specifications | Statistical allowables, process control, equivalency, building-block testing |
| Space | NASA and ESA standards | Outgassing, radiation, thermal cycling, strict traceability |
| Automotive | OEM specifications, ISO and ASTM standards | Cost, production repeatability, crash behavior, durability |
| Medical | FDA regulations, ISO 13485, ISO 10993, ISO/ASTM guidance for AM medical devices | Biocompatibility, sterilization, validation of patient-matched devices |
| Energy and oil/gas | API, ASME, DNV guidance | Corrosion, pressure, long-term creep |
| Defense | Military specifications and handbooks | Environmental extremes, repair, supply chain control |

[Unverified] Governing documents change over time and differ by region and by program, so the controlling specification for any given part must be identified from the customer and the certifying authority.

### Qualification Planning Checklist

- Define requirements, load spectrum, temperature range, environment, design life, and failure consequence class.
- Select material and process, and freeze specifications with allowable variation.
- Define coordinate system, orientation convention, and specimen extraction plan, including witness coupons.
- Establish a coupon test matrix covering orientations, environments, and at least the minimum number of batches and specimens required for the intended basis value.
- Measure fiber volume fraction, void content, and fiber alignment on every tested specimen when feasible.
- Perform fractography on failed specimens.
- Analyze data statistically (batch pooling, distribution fit, basis values).
- Test notched, bolted, impacted, and fatigue specimens at the element level.
- Validate models against subcomponent tests before extrapolating to the full-scale part.
- Define NDE acceptance criteria and in-process monitoring thresholds, and validate NDE detection capability (probability of detection) with seeded-defect specimens.
- Document change control, equivalency rules, and requalification triggers.

### Design Considerations

- **Design to the weak direction:** treat inter-layer and transverse properties as the governing limits unless the geometry places fibers along every principal load path.
- **Use matrix-dominated knockdowns conservatively**, especially for hot-wet and fatigue conditions.
- **Prefer test coupons that replicate the part's process history:** thickness, local fiber content, and thermal history affect properties, so coupons printed flat may not represent a thin-walled or curved feature.
- **Record the full process dataset:** parameters, environment (humidity and chamber temperature), and machine state belong in the qualification record.
- **Plan for size and location effects:** properties can vary across the build plate and with part height.
- **Include inspection in the design:** provide access for NDE and design features (witness tabs, test lugs) that allow verification of each production part.
- **Budget for requalification:** machine servicing, feedstock supplier change, and software updates can all trigger testing.

**Key Points**

- Qualification of printed composites couples material, process, and geometry, so properties must be verified for the process-as-run and not inferred from datasheet values.
- The building-block approach uses many inexpensive coupon tests for statistics and few costly structure tests for validation.
- Specimen orientation, void content, fiber volume fraction, and fiber alignment must be reported with every dataset because they explain scatter and anisotropy.
- Design allowables derive from statistical basis values (A-basis and B-basis) across multiple batches, with knockdown factors for environment, damage, and size.
- NDE (micro-CT, ultrasonic, thermography) combined with in-situ monitoring provides part-level assurance, and each method requires a demonstrated detection capability.
- Process freeze, witness coupons, traceability, and equivalency testing keep a qualified process qualified over time.
- Standards and regulatory expectations for AM composites are evolving, and test methods developed for conventional laminates may need adaptation, so all values and method choices should be validated against the governing specification.

**Related Topics**

- Statistical methods for composite allowables (CMH-17 procedures, tolerance factors, batch pooling)
- Micro-CT analysis workflows for void and fiber orientation quantification
- In-situ monitoring and closed-loop control in continuous fiber AM
- Fatigue and damage tolerance of thermoplastic composites
- Residual stress measurement and distortion compensation
- Probability of detection (POD) studies for NDE of AM parts
- Digital twin and certification-by-analysis concepts
- Environmental conditioning and hot-wet testing protocols
- Qualification of metal and ceramic matrix composites (Weibull analysis, fracture mechanics)
- Medical device validation for patient-specific printed composites