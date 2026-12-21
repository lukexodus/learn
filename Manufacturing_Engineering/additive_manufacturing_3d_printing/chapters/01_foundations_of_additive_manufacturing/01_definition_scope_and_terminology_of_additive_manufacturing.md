## Definition, Scope and Terminology of Additive Manufacturing


### Overview

**Additive Manufacturing (AM)** is the family of processes that fabricates physical objects directly from digital 3D model data by joining material, typically layer upon layer, in contrast to subtractive manufacturing (removing material from a solid stock) and formative manufacturing (shaping material with molds or dies, such as casting, forging, or injection molding).

The widely cited normative definition comes from ISO/ASTM 52900 (*Additive manufacturing — General principles — Fundamentals and vocabulary*), which defines additive manufacturing as the "process of joining materials to make parts from 3D model data, usually layer upon layer, as opposed to subtractive manufacturing and formative manufacturing methodologies." The term "3D printing" is used colloquially and, in ISO/ASTM 52900, is defined as fabrication of objects through the deposition of a material using a print head, nozzle, or another printer technology. In practice the two terms are often used interchangeably, although AM is the broader industrial and technical term.

**Key Points**

- AM is defined by *how* geometry is created: material is added, not removed or reshaped.
- The digital thread (CAD → tessellated model → sliced layers → machine instructions) is intrinsic to AM.
- "3D printing" is a subset or colloquial synonym; "AM" is the term of record in standards.
- AM spans polymers, metals, ceramics, composites, and biological materials.

### Manufacturing Paradigm Comparison

| Attribute | Subtractive | Formative | Additive |
| --- | --- | --- | --- |
| Geometry creation | Material removal | Material shaping via tooling | Material deposition or consolidation |
| Tooling dependency | Cutting tools, fixtures | Molds, dies (high upfront cost) | Typically none (tool-less) |
| Material waste | High (chips, swarf) | Low to moderate (flash, sprues) | Low (but supports and powder refresh) |
| Geometric freedom | Limited by tool access | Limited by draft, parting lines | High (internal channels, lattices) |
| Economics | Scales moderately | Excellent at high volume | Favorable at low volume and high complexity |
| Typical lead time (prototype) | Days | Weeks (tooling) | Hours to days |

```mermaid
flowchart LR
    M[Manufacturing Paradigms] --> S[Subtractive<br/>machining, EDM, grinding]
    M --> F[Formative<br/>casting, forging, molding]
    M --> A[Additive<br/>layer-wise joining]
    A --> P[Polymers]
    A --> Me[Metals]
    A --> C[Ceramics]
    A --> Co[Composites]
    A --> B[Bio-materials]
```

### The Generic AM Workflow

Regardless of process category, AM follows a common digital-to-physical chain. ASTM/ISO literature commonly describes it in roughly eight steps:

1. **CAD modeling or 3D scanning**: create a solid or surface model (or reverse-engineer via scanning/CT).
2. **Conversion to a tessellated format**: export to STL, 3MF, or AMF, which approximates surfaces with triangles.
3. **File verification and repair**: fix non-manifold edges, inverted normals, holes, and self-intersections.
4. **Build setup**: orient the part, add supports, nest multiple parts, assign process parameters.
5. **Slicing**: cut the model into layers and generate toolpaths (G-code or machine-specific formats).
6. **Machine build**: automated layer-wise fabrication.
7. **Removal and cleanup**: part extraction, depowdering, support removal.
8. **Post-processing and inspection**: heat treatment, HIP, machining, surface finishing, dimensional verification.

```mermaid
flowchart TD
    A[CAD / 3D Scan] --> B[Export to STL / 3MF / AMF]
    B --> C[Repair and Verify Mesh]
    C --> D[Orientation, Supports, Nesting]
    D --> E[Slicing and Toolpath Generation]
    E --> F[Machine Build]
    F --> G[Part Removal and Cleaning]
    G --> H[Post-Processing]
    H --> I[Inspection and Qualification]
```

**Example: minimal slicing concept**

A part of height $H$ built with a uniform layer thickness $t$ requires a layer count:

$$N = \left\lceil \frac{H}{t} \right\rceil$$

For $H = 60\ \text{mm}$ and $t = 0.2\ \text{mm}$, $N = 300$ layers. Halving the layer thickness doubles $N$ and, to first order, increases build time, while reducing the stair-step surface artifact.

### Scope of Additive Manufacturing

#### Technical Scope

AM covers the full chain from design to qualified part:

- **Design**: design for additive manufacturing (DfAM), topology optimization, lattice and generative design.
- **Materials**: thermoplastics, photopolymers, metal powders and wires, ceramic slurries, sand, composites, and bioinks.
- **Processes**: the seven ISO/ASTM 52900 categories (see below).
- **Post-processing**: thermal, mechanical, chemical, and surface treatments.
- **Qualification**: process monitoring, non-destructive testing, and standards compliance.

#### Application Scope

| Sector | Representative uses |
| --- | --- |
| Aerospace | Fuel nozzles, brackets, ducting, lightweight structures |
| Medical and dental | Patient-specific implants, surgical guides, aligners, prosthetics |
| Automotive | Prototyping, jigs and fixtures, low-volume performance parts |
| Tooling | Conformal-cooling injection mold inserts, assembly aids |
| Energy | Turbine components, heat exchangers |
| Construction | Extruded cementitious structures |
| Consumer goods | Footwear midsoles, eyewear, customized products |
| Education and research | Rapid experimentation, bio-fabrication |

#### Use-Case Tiers

- **Rapid prototyping**: visual and functional models for design validation.
- **Rapid tooling**: molds, jigs, fixtures, patterns.
- **Direct digital manufacturing / production parts**: end-use components.
- **Repair and remanufacturing**: material addition onto existing parts (notably Directed Energy Deposition).

### The Seven Process Categories (ISO/ASTM 52900)

| Category | Mechanism | Typical materials | Example technologies |
| --- | --- | --- | --- |
| Material Extrusion | Material selectively dispensed through a nozzle or orifice | Thermoplastics, composites, pastes | FDM/FFF |
| Vat Photopolymerization | Liquid photopolymer selectively cured by light | Photopolymer resins, ceramic-filled resins | SLA, DLP, LCD-MSLA |
| Powder Bed Fusion | Thermal energy selectively fuses regions of a powder bed | Polymers, metals | SLS, SLM/LPBF, EBM, MJF (fusing-agent based, commonly grouped here) |
| Material Jetting | Droplets of build material selectively deposited | Photopolymers, waxes | PolyJet, NPJ |
| Binder Jetting | Liquid bonding agent selectively deposited to join powder | Metals, sand, ceramics | Sand binder jetting, metal BJ |
| Directed Energy Deposition | Focused thermal energy fuses material as it is deposited | Metal wire or powder | LENS, WAAM, EBAM |
| Sheet Lamination | Sheets of material bonded and cut to form a part | Paper, metal foils, polymers | LOM, UAM |

**Key Points**

- Categorization is by *mechanism*, not by material or brand. Vendor trade names (for example, FDM is a Stratasys trademark; FFF is the generic equivalent) frequently differ from standard terminology.
- Some commercial technologies straddle categories or are debated in classification (for example, Multi Jet Fusion involves both a binder-like agent and thermal fusion; it is typically classified under Powder Bed Fusion). [Inference: classification of hybrid technologies may vary between authors and vendors.]

### Core Terminology

#### Historical and Umbrella Terms

| Term | Meaning |
| --- | --- |
| Rapid Prototyping (RP) | Early term (1980s–1990s) for fast physical model creation; now considered one application of AM |
| Solid Freeform Fabrication (SFF) | Academic term emphasizing tool-less fabrication of arbitrary shapes |
| Layered Manufacturing | Descriptive term for layer-wise fabrication |
| Direct Digital Manufacturing (DDM) | Production of end-use parts directly from digital data |
| Additive Fabrication / Additive Layer Manufacturing (ALM) | Regional or historical synonyms |
| 3D Printing | Colloquial synonym; in standards, associated with print-head-based deposition |
| Stereolithography | First commercialized AM process (1980s, Chuck Hull), now a vat photopolymerization method |

#### Build-Related Terms

- **Layer**: a single cross-sectional slice of material deposited or consolidated in one step.
- **Layer thickness ($t$)**: height of each layer along the build axis; also called Z-resolution.
- **Build direction / Z-axis**: axis along which layers are stacked.
- **Build platform / build plate**: surface on which the part is built.
- **Build volume / envelope**: maximum dimensions a machine can fabricate.
- **Build orientation**: how the part is positioned relative to the build axes; strongly affects mechanical properties, surface finish, support need, and time.
- **Support structures**: sacrificial material that anchors a part and supports overhangs (in some processes, such as powder bed polymer, the surrounding powder serves this role).
- **Raft**: a base layer under the part to improve adhesion or compensate for platform unevenness.
- **Infill**: internal fill pattern and density in extrusion processes.
- **Toolpath**: the machine's planned motion path for depositing or scanning material.
- **Slicer**: software that converts a 3D model into layer instructions.
- **Nesting**: packing multiple parts efficiently into a build volume.

#### Geometry and File Terms

- **STL (Stereolithography / Standard Tessellation Language)**: triangle-mesh format; lacks units, color, and materials.
- **AMF (Additive Manufacturing File Format)**: ISO/ASTM 52915; XML-based, supports units, color, materials, and lattices.
- **3MF (3D Manufacturing Format)**: modern, extensible format supporting meshes, materials, colors, and build metadata.
- **G-code**: numerical control instruction language used by many extrusion-based machines.
- **Manifold (watertight) mesh**: a mesh forming a closed volume with every edge shared by exactly two faces, which is required for reliable slicing.
- **Tessellation error / chordal deviation**: geometric deviation caused by approximating curved surfaces with flat triangles.

**Example: chordal deviation**

For a circular arc of radius $r$ approximated by a chord subtending angle $\theta$, the maximum deviation is:

$$\delta = r\left(1 - \cos\frac{\theta}{2}\right)$$

For $r = 10\ \text{mm}$ and $\theta = 5^\circ$, $\delta \approx 10 \times (1 - \cos 2.5^\circ) \approx 0.0095\ \text{mm}$, so a finer mesh (smaller $\theta$) reduces the STL approximation error.

#### Quality and Performance Terms

- **Anisotropy**: direction-dependent properties. Layered parts are commonly weaker across layers (Z-direction) than within layers (XY), especially in extrusion processes.
- **Stair-stepping**: surface artifact on sloped or curved surfaces caused by finite layer thickness.
- **Warping / curling**: distortion from differential thermal shrinkage.
- **Porosity**: internal voids; critical in metal AM for fatigue performance.
- **Residual stress**: locked-in stress from thermal gradients during building.
- **Dimensional accuracy vs. precision**: closeness to nominal dimensions vs. repeatability.
- **Resolution**: smallest feature or step the process can reproduce (XY resolution, Z resolution, and minimum feature size are distinct quantities).
- **Buy-to-fly ratio**: mass of raw material purchased versus mass of the final part; AM typically improves this ratio for aerospace metals.

#### Materials Terms

- **Feedstock**: raw material form (filament, powder, resin, wire, sheet, slurry).
- **Photopolymer**: resin that solidifies upon exposure to specific wavelengths.
- **Powder recycling / refresh ratio**: reuse strategy for unfused powder, important for cost and quality control.
- **Sintering vs. melting**: sintering fuses particles below full melting (solid-state or partial-liquid), while full melting produces a liquid pool that solidifies.
- **Composite / filled materials**: matrix materials reinforced with fibers or particles.

#### Post-Processing Terms

- **Depowdering**: removal of unfused powder from a part.
- **HIP (Hot Isostatic Pressing)**: high temperature and pressure treatment to close internal porosity.
- **Stress relief**: thermal cycle reducing residual stress, typically before removal from the plate for metal parts.
- **Support removal**: mechanical, chemical (dissolvable supports), or machining-based.
- **Surface finishing**: sanding, bead blasting, vapor smoothing, polishing, electroplating.
- **Curing (post-cure)**: additional UV or thermal exposure for photopolymer parts.

### Distinguishing Related Concepts

| Concept | Relation to AM |
| --- | --- |
| CNC machining | Subtractive; often combined with AM in hybrid manufacturing |
| Injection molding | Formative; competes with AM at high volumes, complements via AM-printed tooling |
| Hybrid manufacturing | Integrates additive and subtractive operations in one workflow or machine |
| 4D printing | AM of structures that change shape or property over time in response to stimuli [Inference: definitions vary among authors] |
| Bioprinting | AM using living cells and biomaterials (bioinks) |
| Cold spray / thermal spray | Material deposition methods sometimes discussed as AM-adjacent, depending on the use [Inference: classification is not uniform across sources] |
| Rapid tooling | Application of AM to produce tooling |

### Advantages and Limitations (Contextual Scope)

**Advantages**

- Geometric complexity with minimal added cost per feature.
- Part consolidation (multiple components merged into one).
- Mass customization and patient-specific products.
- Reduced tooling and lead time for low volumes.
- Potential material savings versus subtractive routes.

**Limitations**

- Build speed and cost per part at high volumes.
- Surface finish and dimensional accuracy often require post-processing.
- Anisotropy, porosity, and residual stress can affect performance.
- Limited material catalog compared with conventional processes.
- Qualification and certification burden in regulated industries.
- Build-volume constraints.

Actual performance depends on the specific process, machine, material, and parameters, and results may vary significantly between systems and operators.

### Standards Landscape

| Standard / Body | Focus |
| --- | --- |
| ISO/ASTM 52900 | Terminology and general principles |
| ISO/ASTM 52915 | AMF file format specification |
| ISO/ASTM 52901 | Requirements for purchased AM parts |
| ISO/ASTM 52903 | Material extrusion of plastics (feedstock and process series) |
| ASTM F2792 | Legacy terminology standard (superseded by ISO/ASTM 52900) |
| ASTM F42 / ISO TC 261 | Committees governing AM standards |
| VDI 3405 | German guideline series on AM |

[Unverified: exact standard numbers and revision years should be confirmed against the current ISO/ASTM catalog, as they are periodically revised or superseded.]

### Worked Example: Classifying a Technology

**Question:** A machine deposits metal wire into a melt pool created by an electric arc while a robotic arm moves the torch. What is it, and which terms apply?

1. Mechanism: energy melts feedstock as it is deposited, which places it in **Directed Energy Deposition (DED)**.
2. Common name: **WAAM** (Wire Arc Additive Manufacturing).
3. Feedstock: metal wire; energy source: electric arc.
4. Typical scope: large-format structures, repair, and cladding with relatively coarse resolution and high deposition rates.
5. Typical post-processing: machining of critical surfaces to achieve final tolerances.

**Conclusion**

Additive manufacturing is best understood as a *digitally driven, layer-wise material-joining paradigm* whose vocabulary is standardized by ISO/ASTM 52900. Mastery of the terminology (process categories, build parameters, file formats, and quality descriptors) is the prerequisite for interpreting machine specifications, selecting a process, and communicating unambiguously across design, engineering, and procurement.

**Related Topics**

- History and evolution of additive manufacturing
- The seven ISO/ASTM process categories in depth
- Material Extrusion (FDM/FFF) fundamentals
- Vat Photopolymerization (SLA, DLP, LCD) fundamentals
- Powder Bed Fusion for polymers and metals
- Design for Additive Manufacturing (DfAM)
- File formats and the STL/3MF/AMF pipeline
- Slicing algorithms and toolpath generation
- Post-processing techniques
- Standards, qualification, and certification in AM
- Economics and cost modeling of AM