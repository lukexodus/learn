## Additive versus Subtractive versus Formative Manufacturing


### Overview

Manufacturing processes are commonly classified by how they create geometry from raw material. ISO/ASTM 52900 frames additive manufacturing (AM) against two other paradigms:

- **Additive manufacturing**: joining material, usually layer upon layer, to make parts from 3D model data.
- **Subtractive manufacturing**: removing material from a larger stock (billet, bar, plate, block) to reach the final geometry, for example milling, turning, drilling, grinding, and electrical discharge machining (EDM).
- **Formative manufacturing** (also called *shaping* or *forming*): imposing shape on material through pressure, heat, or both, using a tool, mold, or die, with material volume approximately conserved, for example casting, forging, injection molding, stamping, and extrusion.

A fourth category is often added in practice: **joining** (welding, brazing, adhesive bonding, fastening), which assembles components rather than creating single-piece geometry. **Hybrid manufacturing** combines paradigms in one workflow or machine.

**Key Points**

- The classification is by *mechanism of geometry creation*, not by material, industry, or machine brand.
- The three paradigms are complementary, not mutually exclusive; most production parts pass through more than one.
- Selection depends on geometry, quantity, material, tolerance, surface finish, lead time, and cost structure.
- Tooling is the central economic differentiator: formative processes require part-specific tooling, subtractive processes require generic tooling plus programming and fixturing, and additive processes are largely tool-less.

```mermaid
flowchart TD
    M[Manufacturing Processes by Geometry Creation] --> S[Subtractive]
    M --> F[Formative]
    M --> A[Additive]
    M --> J[Joining]
    S --> S1[Milling / Turning / Drilling]
    S --> S2[Grinding / EDM / Laser cutting]
    F --> F1[Casting / Molding]
    F --> F2[Forging / Stamping / Extrusion]
    A --> A1[Material Extrusion / Vat Photopolymerization]
    A --> A2[Powder Bed Fusion / Directed Energy Deposition]
    A --> A3[Binder Jetting / Material Jetting / Sheet Lamination]
    J --> J1[Welding / Brazing / Adhesives / Fasteners]
```

### Additive Manufacturing

#### Principle

Material is added only where the part requires it. A digital model is sliced into layers and a machine deposits, cures, fuses, or bonds material according to the resulting toolpaths.

#### Characteristics

- **Tool-less**: no part-specific mold, die, or cutter is required (fixtures and build plates are generic).
- **Geometric freedom**: internal channels, lattices, undercuts, and organic shapes are feasible without added tooling cost, though process rules (overhang angle, minimum feature size, powder removal) still apply.
- **Anisotropy**: properties commonly differ between the in-layer (XY) and build (Z) directions.
- **Surface finish and accuracy**: layer-wise stair-stepping and process-dependent tolerances typically require post-processing for critical surfaces.
- **Material use**: near-net-shape, but supports, unfused powder refresh limits, and failed builds affect real material efficiency.

#### Typical Processes

The seven ISO/ASTM 52900 categories: material extrusion, vat photopolymerization, powder bed fusion, material jetting, binder jetting, directed energy deposition, and sheet lamination.

### Subtractive Manufacturing

#### Principle

Starting from stock larger than the part, material is removed by cutting, abrasion, erosion, or dissolution until the desired geometry remains. Computer numerical control (CNC) drives the tool path.

#### Characteristics

- **High accuracy and surface finish**: routinely achieves tight tolerances and smooth surfaces on accessible features.
- **Wide material range**: metals, plastics, wood, composites, and ceramics, often in fully dense wrought or certified stock with well-characterized properties.
- **Isotropy (relative)**: wrought stock properties are generally more uniform than layered builds, though grain flow in rolled or forged stock is directional.
- **Tool-access constraint**: geometry is limited by tool reach, tool diameter, and workholding; internal cavities and closed channels are typically unreachable.
- **Material waste**: chips and swarf can be substantial, though they are frequently recyclable.

#### Typical Processes

Milling, turning, drilling, boring, grinding, sawing, electrical discharge machining (EDM), laser and waterjet cutting, chemical milling, and ultrasonic machining.

### Formative Manufacturing

#### Principle

Material is forced into or against a shaped tool, taking the tool's geometry through plastic deformation, flow, or solidification. Material volume is approximately conserved.

#### Characteristics

- **High-volume economy**: once tooling exists, cycle times are short and per-part cost is low.
- **High upfront cost**: molds and dies are expensive and slow to produce, and design changes require tooling rework.
- **Design rules**: draft angles, uniform wall thickness, parting lines, and gating constraints apply (process-dependent).
- **Property advantages in some processes**: forging refines grain structure and aligns grain flow, which can improve strength and fatigue behavior.
- **Repeatability**: excellent part-to-part consistency in mature processes.

#### Typical Processes

Casting (sand, investment, die), injection molding, compression molding, blow molding, thermoforming, forging, stamping, deep drawing, rolling, extrusion, and powder metallurgy pressing and sintering.

### Side-by-Side Comparison

| Attribute | Additive | Subtractive | Formative |
| --- | --- | --- | --- |
| Geometry mechanism | Add material where needed | Remove material from stock | Shape material with a tool or mold |
| Part-specific tooling | Typically none | Fixtures, programs; generic cutters | Molds, dies, patterns (high cost) |
| Setup / NRE cost | Low | Low to moderate | High |
| Marginal cost per part | Roughly constant | Moderate, falls slowly with volume | Very low at high volume |
| Break-even volume | Favorable at low volume | Favorable at low to medium volume | Favorable at medium to high volume |
| Geometric freedom | Very high (internal features, lattices) | Limited by tool access | Limited by draft, parting lines, tool release |
| Typical tolerance and finish | Moderate; post-processing often needed | High | High to moderate (process-dependent) |
| Material property consistency | Process- and orientation-dependent | Stock-dependent, generally well characterized | Process-dependent, often excellent |
| Material waste | Low to moderate (supports, powder refresh) | Can be high (chips) | Low to moderate (flash, sprues, scrap) |
| Lead time (first part) | Hours to days | Days | Weeks to months (tooling) |
| Design-change flexibility | Very high | High | Low |
| Part consolidation | Excellent | Limited | Moderate |
| Typical maximum part size | Limited by build volume | Limited by machine travel | Limited by press or mold capacity |

Actual performance depends on the specific process, machine, material, and operator, and values vary between systems.

### Economic Comparison

#### Cost Model

A simplified per-part cost model for a production run of $N$ parts is:

$$C_{\text{unit}}(N) = \frac{C_{\text{fixed}}}{N} + C_{\text{variable}}$$

where $C_{\text{fixed}}$ captures tooling, programming, and setup, and $C_{\text{variable}}$ captures material, machine time, labor, and post-processing per part.

| Paradigm | $C_{\text{fixed}}$ | $C_{\text{variable}}$ |
| --- | --- | --- |
| Additive | Low | Relatively high, roughly constant |
| Subtractive | Low to moderate | Moderate |
| Formative | High | Low |

#### Break-Even Volume

The crossover between two processes A and B occurs where their unit costs are equal:

$$N^{*} = \frac{C_{\text{fixed,B}} - C_{\text{fixed,A}}}{C_{\text{variable,A}} - C_{\text{variable,B}}}$$

**Example**

Compare additive manufacturing (A) against injection molding (B) for a small polymer part.

| Parameter | Additive (A) | Injection molding (B) |
| --- | --- | --- |
| Fixed cost | $200 | $20,000 |
| Variable cost per part | $12.00 | $0.80 |

$$N^{*} = \frac{20{,}000 - 200}{12.00 - 0.80} = \frac{19{,}800}{11.20} \approx 1{,}768\ \text{parts}$$

**Output**

Below roughly 1,770 parts, additive manufacturing is cheaper in this simplified model; above it, injection molding is cheaper. The figures are illustrative assumptions. Real break-even points shift with part size, geometry complexity, material, machine utilization, post-processing, and quality requirements, and generally must be computed for each specific case.

### Material Efficiency

The **buy-to-fly ratio** compares the mass of raw material purchased to the mass of the finished part:

$$\text{BTF} = \frac{m_{\text{raw}}}{m_{\text{part}}}$$

| Route | Illustrative BTF behavior |
| --- | --- |
| Subtractive from billet | Can be high for complex aerospace structural parts (values from single digits to well above ten are cited in literature) |
| Forging plus finish machining | Lower than billet machining |
| Additive (metal) | Close to 1 for the part itself, higher when supports, powder losses, and rejected builds are included |

[Inference: BTF values cited in the literature vary widely by part, alloy, and source, so they should be verified for any specific case.]

### Geometric Capability Comparison

| Feature | Additive | Subtractive | Formative |
| --- | --- | --- | --- |
| Internal conformal cooling channels | Feasible | Generally not feasible as single channels (requires drilling, assembly, or brazing) | Not feasible in the formed part itself |
| Lattice / cellular structures | Feasible (within process limits) | Very difficult | Difficult |
| Undercuts | Feasible (support or orientation dependent) | Requires special tooling or multi-axis access | Requires slides, lifters, or cores |
| Thin deep pockets | Feasible (powder or support removal may limit) | Limited by tool aspect ratio | Limited by mold release and flow |
| Sharp internal corners | Feasible | Limited by tool radius | Limited by tool radius or flow |
| High-accuracy bores and mating faces | Usually requires post-machining | Native strength | Moderate, often finish machined |
| Part consolidation | High potential | Low | Moderate |

### Mechanical Property Considerations

- **Additive**: properties depend on process parameters, orientation, thermal history, and post-processing (for example, heat treatment and hot isostatic pressing for metals). Anisotropy and porosity affect fatigue performance. Behavior may vary between machines and builds.
- **Subtractive**: inherits the properties of wrought or cast stock, with additional influence from machining-induced residual stress and surface integrity.
- **Formative**: forging and rolling can improve strength and fatigue via grain refinement and flow alignment. Casting can exhibit porosity, shrinkage, and segregation depending on process control.

### Selecting a Process: Decision Framework

```mermaid
flowchart TD
    A[Start: Part requirements] --> B{Production volume}
    B -->|Very high| C[Formative<br/>molding, stamping, casting]
    B -->|Low to medium| D{Geometry complexity}
    D -->|Internal features, lattices,<br/>consolidated assemblies| E[Additive]
    D -->|Simple to moderate,<br/>accessible features| F[Subtractive]
    E --> G{Critical tolerances or finish?}
    F --> H{Material and property needs}
    G -->|Yes| I[Additive plus finish machining<br/>Hybrid workflow]
    G -->|No| J[Additive as-built or lightly finished]
    H -->|Certified wrought stock| K[CNC machining]
    H -->|Special alloy or ceramic| L[Evaluate other routes]
    C --> M{Tooling lead time acceptable?}
    M -->|No| N[Bridge with additive or rapid tooling]
    M -->|Yes| O[Proceed with tooling]
```

**Guidelines**

1. **Volume**: favor formative at high volume, additive at low volume, and subtractive across the low-to-medium range.
2. **Complexity**: favor additive when complexity is high and cost should not scale with it.
3. **Accuracy and finish**: favor subtractive, or hybrid additive-plus-machining, for tight tolerances.
4. **Lead time**: favor additive or subtractive when tooling lead time is unacceptable.
5. **Material**: check availability and qualification status for each route.
6. **Regulation**: aerospace, medical, and nuclear sectors may impose qualification requirements that favor established processes or require substantial validation for AM.

### Hybrid and Combined Workflows

| Combination | Description | Example |
| --- | --- | --- |
| Additive + subtractive (in-process) | A single machine alternates deposition and machining | DED heads on CNC machining centers |
| Additive + subtractive (sequential) | AM produces near-net shape, then machining finishes critical features | Metal PBF bracket with machined interfaces |
| Additive + formative | AM produces patterns, cores, or molds for casting or molding | 3D-printed sand molds, investment casting patterns, conformal-cooling mold inserts |
| Formative + additive | Add features to a forged or cast preform | DED cladding or feature addition onto a forged blank |
| Additive + joining | AM parts assembled or welded into larger structures | Segmented large components |

**Example: rapid tooling for a molded part**

1. Print a conformal-cooling mold insert in metal (additive).
2. Finish-machine the parting surfaces and cavity (subtractive).
3. Run production in an injection molding press (formative).

This combines geometric freedom and thermal performance from AM with surface quality from machining and volume economics from molding.

### Design Implications by Paradigm

| Paradigm | Design philosophy |
| --- | --- |
| Additive | Design for Additive Manufacturing (DfAM): topology optimization, lattices, part consolidation, self-supporting angles, orientation planning, depowdering access |
| Subtractive | Design for Machining: accessible features, standard tool radii, minimal setups, avoidance of deep narrow pockets |
| Formative | Design for Molding/Casting/Forging: draft angles, uniform wall thickness, radii for flow, parting-line placement |

A common pitfall is reusing a design optimized for one paradigm in another without adaptation, for example printing a design intended for machining, which forfeits the advantages of AM while inheriting its limitations.

### Common Misconceptions

- **"AM will replace conventional manufacturing."** AM competes in specific niches (low volume, high complexity, customization) and complements the other paradigms rather than replacing them.
- **"AM has no waste."** Supports, powder degradation, failed builds, and post-processing generate material and energy losses.
- **"Subtractive means inefficient."** For simple geometries and moderate volumes it is often the fastest and cheapest route.
- **"Formative processes cannot be flexible."** Rapid tooling and AM-produced molds and patterns can reduce lead time and cost for short runs.
- **"Complexity is free in AM."** Complexity is cheaper than in other processes but still affects build time, support removal, powder removal, inspection, and qualification.

### Worked Example: Selecting a Route for a Manifold

**Scenario:** A hydraulic manifold with internal curved flow channels, quantity 50, aluminum alloy.

1. **Subtractive**: straight drilled channels with plugged cross-holes, multiple setups, potential flow losses and leak paths.
2. **Formative**: casting with cores is possible but core tooling is costly for 50 units.
3. **Additive**: laser powder bed fusion can produce smooth curved internal channels and reduced part count. Depowdering, pressure testing, and finish machining of ports and sealing faces are required.
4. **Likely outcome (for this quantity and geometry)**: additive plus finish machining, provided the qualification and testing costs are acceptable. [Inference: the conclusion depends on cost data and certification requirements for the specific application.]

**Conclusion**

Additive, subtractive, and formative manufacturing represent three distinct strategies for creating geometry: adding, removing, or shaping material. Each has characteristic strengths in geometric freedom, accuracy, volume economics, and material properties. Effective manufacturing engineering treats them as complementary tools, often combining them within a single production chain, and selects among them using volume, complexity, tolerance, material, lead time, and qualification requirements rather than defaulting to any one paradigm.

**Related Topics**

- Definition, scope, and terminology of additive manufacturing
- The seven ISO/ASTM 52900 process categories
- Design for Additive Manufacturing (DfAM)
- Hybrid additive-subtractive manufacturing systems
- Economics and cost modeling of additive manufacturing
- Rapid tooling and additive-produced molds
- Post-processing and finishing of additive parts
- Material properties and anisotropy in additive parts
- Process selection methodologies
- Qualification and certification of additive parts