## ISO/ASTM 52900 Process Classification


### Overview

ISO/ASTM 52900 is the foundational terminology standard for additive manufacturing (AM), jointly developed by ISO Technical Committee 261 (Additive Manufacturing) and ASTM International Committee F42 (Additive Manufacturing Technologies). Its current edition, ISO/ASTM 52900:2021, defines general AM terms and, most importantly for this topic, classifies all AM processes into **seven process categories**. The standard superseded ASTM F2792 (the earlier terminology standard that first introduced the seven categories) and the earlier ISO/ASTM 52900:2015 edition.

The classification is deliberately **technology-neutral and vendor-neutral**. It groups processes by the fundamental physical mechanism used to create and bond each layer or volume of material, rather than by brand names (for example, "FDM," "PolyJet," "MJF") or by feedstock alone. This makes it possible to compare, specify, and procure AM in a consistent way across industries and countries.

**Key Points**

- The standard defines **seven process categories**: material extrusion, vat photopolymerization, powder bed fusion, directed energy deposition, binder jetting, material jetting, and sheet lamination.
- Categories are defined by **how material is added and bonded**, not by machine brand, feedstock class, or application.
- Trade names such as FDM, SLA, SLS, and MJF are **technology or brand names** that sit inside categories; some are trademarks and are not used as generic terms in the standard.
- The standard also defines foundational vocabulary: *additive manufacturing*, *feedstock*, *build volume*, *build platform*, *support structure*, *part*, *build cycle*, *post-processing*, and many more.
- Related standards in the ISO/ASTM 52900 family and ASTM F42 / ISO TC 261 portfolio extend the terminology into design, qualification, materials, and process-specific requirements.

---

### Standard Scope and Purpose

The standard serves several practical functions:

- **Common language:** Engineers, buyers, regulators, and educators use identical definitions.
- **Specification clarity:** Purchase orders, drawings, and qualification documents can reference a category unambiguously.
- **Regulatory and certification alignment:** Aerospace, medical, and energy standards frequently build on these categories.
- **Education and curriculum design:** The categories form the backbone of most AM training programs.

The standard defines terminology; it does **not** prescribe process parameters, materials, or quality acceptance criteria. Those are handled by process-specific and material-specific standards.

---

### Definition of Additive Manufacturing

ISO/ASTM 52900 defines additive manufacturing as the process of joining materials to make parts from 3D model data, usually layer upon layer, as opposed to subtractive and formative manufacturing methodologies. (Paraphrased; consult the published standard for the normative wording.)

Three conceptual points follow from this definition:

1. **Digital origin:** Parts derive from 3D model data (a CAD model or scan-derived model).
2. **Material addition:** Material is added and joined, rather than removed (subtractive) or reshaped under force (formative, such as forging or injection molding).
3. **Layer-wise or incremental construction:** Most, though not all, processes build in layers; some directed energy deposition variants deposit along multi-axis paths.

---

### The Seven Process Categories

```mermaid
flowchart TD
    AM[ISO/ASTM 52900 Additive Manufacturing Processes]
    AM --> ME[Material Extrusion]
    AM --> VP[Vat Photopolymerization]
    AM --> PBF[Powder Bed Fusion]
    AM --> DED[Directed Energy Deposition]
    AM --> BJ[Binder Jetting]
    AM --> MJ[Material Jetting]
    AM --> SL[Sheet Lamination]
    ME --> ME1[FDM / FFF, pellet extrusion, large-format extrusion, concrete printing]
    VP --> VP1[SLA, DLP, LCD/MSLA, CLIP-type continuous processes]
    PBF --> PBF1[SLS, MJF, LPBF/SLM, EBM]
    DED --> DED1[LENS, WAAM, laser wire, electron beam wire]
    BJ --> BJ1[Sand, metal, ceramic, and polymer binder jetting]
    MJ --> MJ1[PolyJet, DoD wax, NanoParticle Jetting]
    SL --> SL1[LOM, UAM]
```

The examples on each branch are representative and not exhaustive; individual technologies may be classified differently by different sources when hybrid mechanisms are involved.

#### Summary Table

| Category | Core Mechanism | Typical Feedstock | Representative Technologies |
| --- | --- | --- | --- |
| Material extrusion | Material selectively dispensed through a nozzle or orifice | Thermoplastic filament, pellets, pastes, cementitious mixes | FDM/FFF, pellet extrusion, concrete extrusion |
| Vat photopolymerization | Liquid photopolymer in a vat selectively cured by light | Photopolymer resins | SLA, DLP, LCD/MSLA |
| Powder bed fusion | Thermal energy selectively fuses regions of a powder bed | Polymer and metal powders | SLS, MJF, LPBF, EBM |
| Directed energy deposition | Focused thermal energy fuses material as it is deposited | Metal wire or powder | LENS, WAAM, laser wire |
| Binder jetting | Liquid bonding agent selectively deposited to join powder | Sand, metal, ceramic powders | Sand casting molds, metal binder jetting |
| Material jetting | Droplets of build material selectively deposited | Photopolymers, waxes, metal or ceramic inks | PolyJet, wax DoD |
| Sheet lamination | Sheets of material bonded to form a part | Paper, plastic film, metal foil | LOM, UAM |

---

### Category 1: Material Extrusion

**Definition (paraphrased):** An AM process in which material is selectively dispensed through a nozzle or orifice.

**Mechanism:** A feedstock (commonly thermoplastic filament) is heated to a semi-molten state, pushed through a nozzle, deposited along a toolpath, and bonds to the previous layer as it cools.

**Common feedstocks:** PLA, ABS, PETG, nylon, polycarbonate, PEEK and PEI (high-temperature), fiber-filled composites, pastes, and cementitious materials.

**Strengths**

- Low equipment and material cost at the desktop level.
- Wide material availability.
- Scalable from desktop to very large-format systems.

**Limitations**

- Visible layer lines and anisotropic strength (weaker between layers).
- Support structures often needed for overhangs.
- Dimensional accuracy depends on thermal management.

**Typical applications:** Prototypes, jigs and fixtures, tooling, end-use polymer parts, architectural components.

**Example: simplified G-code excerpt for an extrusion move**

```gcode
G28            ; home all axes
M104 S210      ; set hotend temperature to 210 C
M140 S60       ; set bed temperature to 60 C
G1 Z0.2 F600   ; move to first layer height
G1 X50 Y50 E5 F1500 ; extrude 5 mm of filament while moving
```

Command semantics and temperatures vary by firmware and material.

---

### Category 2: Vat Photopolymerization

**Definition (paraphrased):** An AM process in which liquid photopolymer in a vat is selectively cured by light-activated polymerization.

**Mechanism:** A light source (laser, projector, or LCD mask with a UV backlight) cures a layer of resin. The build platform then moves, fresh resin flows over the surface, and the next layer is cured.

**Common feedstocks:** Acrylate- and epoxy-based photopolymer resins, castable resins, dental and biocompatible resins, ceramic-filled resins.

**Strengths**

- High resolution and smooth surface finish.
- Fine feature detail suitable for dental, jewelry, and microfluidics.

**Limitations**

- Resin handling requires gloves, ventilation, and proper disposal.
- Post-processing typically requires washing and post-curing.
- Many resins degrade over time under UV or heat.

**Typical applications:** Dental models and aligner molds, surgical guides, jewelry casting patterns, high-detail prototypes.

**Conceptual depth-of-cure relation** (Jacobs working curve):

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

where $C_d$ is cure depth, $D_p$ is resin penetration depth, $E$ is the applied exposure energy per unit area, and $E_c$ is the critical exposure energy required to initiate gelation. This model is a widely used first-order approximation; actual behavior depends on resin formulation, photoinitiator, and light source.

---

### Category 3: Powder Bed Fusion

**Definition (paraphrased):** An AM process in which thermal energy selectively fuses regions of a powder bed.

**Mechanism:** A thin layer of powder is spread across a build platform. A heat source (laser, electron beam, or infrared with fusing agents) selectively melts or sinters the powder in the cross-section of the part. The platform lowers, a new layer is spread, and the cycle repeats.

**Sub-technologies (illustrative):**

| Technology | Energy Source | Materials |
| --- | --- | --- |
| SLS (selective laser sintering) | CO2 or fiber laser | Nylon 11/12, TPU, filled polymers |
| MJF (multi jet fusion) | Infrared lamps plus fusing and detailing agents | Nylon 12, PP, TPU |
| LPBF / SLM / DMLS | Fiber laser | Titanium, stainless steel, aluminum, nickel superalloys, cobalt-chrome |
| EBM (electron beam melting) | Electron beam in vacuum | Titanium alloys, some nickel and copper alloys |

MJF is a vendor-specific technology that fuses powder using agents and infrared energy and is generally treated as powder bed fusion; classification details of hybrid processes can vary between sources.

**Strengths**

- Supports free geometry in polymer PBF because unfused powder supports the part.
- Metal PBF produces dense, high-performance parts.
- Well suited to production of complex, low-to-medium volume components.

**Limitations**

- Metal PBF requires support structures for thermal management and overhangs.
- Residual stress and distortion are common in metal parts.
- Powder handling has safety implications (combustible dust, inhalation hazards).
- Post-processing (depowdering, stress relief, plate removal, HIP, machining) can dominate cost.

**Volumetric energy density** (a common comparative indicator in laser PBF):

$$E_v = \frac{P}{v \cdot h \cdot t}$$

where $P$ is laser power (W), $v$ is scan speed (mm/s), $h$ is hatch spacing (mm), and $t$ is layer thickness (mm). It is a first-order descriptor; equal values do not guarantee equal part quality because melt pool dynamics, scan strategy, and machine-specific factors also matter.

---

### Category 4: Directed Energy Deposition

**Definition (paraphrased):** An AM process in which focused thermal energy is used to fuse materials by melting as they are being deposited.

**Mechanism:** A deposition head delivers metal powder or wire into a melt pool created by a laser, electron beam, or plasma/arc source. The head, often mounted on a robotic arm or gantry, moves along a path to build up material.

**Common feedstocks:** Titanium, nickel alloys, stainless steels, aluminum, and tool steels, in powder or wire form.

**Strengths**

- High deposition rates, especially for wire-arc variants.
- Ability to repair or add features to existing components.
- Suitable for large structures and multi-material or graded compositions.

**Limitations**

- Lower geometric resolution and rougher surfaces than powder bed fusion.
- Often requires machining to reach final tolerances.
- Thermal management and residual stress are significant considerations.

**Typical applications:** Repair of turbine blades and tooling, large near-net-shape preforms, cladding and hardfacing.

**Note on hybrid systems:** Some machines combine DED with CNC machining in a single platform; such hybrid systems are still classified by their additive mechanism.

---

### Category 5: Binder Jetting

**Definition (paraphrased):** An AM process in which a liquid bonding agent is selectively deposited to join powder materials.

**Mechanism:** A print head deposits binder onto a powder bed layer by layer. The result is a "green" part that is held together by binder only. Depending on material, the green part is cured, depowdered, and then further processed.

**Common feedstocks and downstream steps:**

| Feedstock | Typical Downstream Process |
| --- | --- |
| Foundry sand | Used directly as casting molds and cores |
| Metal powder | Debinding and sintering (with possible infiltration) |
| Ceramic powder | Debinding and sintering or firing |
| Polymer or full-color gypsum-type powders | Infiltration or coating |

**Strengths**

- No thermal stress during printing, so no support structures are needed for the powder bed to hold the part.
- High throughput potential via wide print heads and dense nesting.
- Sand binder jetting is well established for casting.

**Limitations**

- Green parts are fragile.
- Sintered metal parts shrink substantially and predictably compensating for that shrinkage is a core engineering task.
- Final density and properties depend heavily on sintering conditions.

---

### Category 6: Material Jetting

**Definition (paraphrased):** An AM process in which droplets of build material are selectively deposited.

**Mechanism:** Print heads, similar to those in inkjet printers, deposit droplets of photopolymer, wax, or particle-laden inks onto a build platform. Photopolymers are cured immediately with UV light; waxes solidify as they cool.

**Common feedstocks:** Photopolymers (rigid, flexible, transparent, multicolor), casting waxes, nanoparticle inks.

**Strengths**

- Very high resolution and smooth surfaces.
- Multi-material and full-color parts in a single build.
- Excellent for realistic prototypes and anatomical models.

**Limitations**

- Materials can be costly and may have limited long-term mechanical or UV stability.
- Support material must be removed (often a soluble or water-jet removable gel).
- Generally lower structural performance than other categories.

**Typical applications:** Medical anatomical models, visual and fit prototypes, jewelry patterns, overmolded multi-material prototypes.

---

### Category 7: Sheet Lamination

**Definition (paraphrased):** An AM process in which sheets of material are bonded to form a part.

**Mechanism:** Layers of sheet material are cut to shape and joined by adhesive, thermal bonding, or ultrasonic welding. Some variants cut each sheet after bonding and others before.

**Common feedstocks:** Paper, plastic film, metal foils, and composite prepregs.

**Sub-technologies (illustrative):**

- **LOM (laminated object manufacturing):** paper or plastic sheets bonded with adhesive and cut with a knife or laser.
- **UAM (ultrasonic additive manufacturing):** metal foils bonded by ultrasonic vibration, followed by CNC machining in the same platform; this can embed sensors or fibers between layers.

**Strengths**

- Low thermal impact for ultrasonic variants, enabling joining of dissimilar metals.
- Potential to embed components (sensors, cooling channels) during the build.
- Cost-effective for large, low-complexity parts in some variants.

**Limitations**

- Limited geometric freedom compared to most other categories.
- Material waste from cut-away regions.
- Lower adoption than other categories.

---

### Comparative Analysis

| Attribute | Material Extrusion | Vat Photopolymerization | Powder Bed Fusion | Directed Energy Deposition | Binder Jetting | Material Jetting | Sheet Lamination |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Typical materials | Thermoplastics | Resins | Polymers, metals | Metals | Sand, metals, ceramics | Photopolymers, waxes | Paper, foils |
| Resolution (relative) | Low to medium | High | Medium to high | Low | Medium | Very high | Low to medium |
| Surface finish (relative) | Rough to medium | Smooth | Grainy to medium | Rough | Grainy | Very smooth | Varies |
| Support needed | Often | Yes | Metal: yes, polymer: no | Depends on geometry | No (powder supports) | Yes (soluble or removable) | No (sheet stack) |
| Multi-material capability | Possible | Limited | Limited | Possible (graded) | Limited | Strong | Possible |
| Typical post-processing | Support removal, sanding | Wash, post-cure | Depowder, heat treat, machine | Machine, heat treat | Cure, sinter, infiltrate | Support removal | Machining, trimming |

These qualitative comparisons are general trends [Inference]; specific machines, materials, and settings can shift results considerably.

---

### Process Selection Decision Flow

```mermaid
flowchart TD
    Start[Define part requirements] --> Mat{Primary material class?}
    Mat -->|Thermoplastic| Poly{Need fine detail or smooth surface?}
    Mat -->|Photopolymer| PhotoDetail{Need multi-material or full color?}
    Mat -->|Metal| Metal{Size and feature detail?}
    Mat -->|Sand or ceramic| BJ[Binder Jetting]
    Poly -->|No, cost-sensitive| ME[Material Extrusion]
    Poly -->|Functional, no supports desired| PBFp[Polymer Powder Bed Fusion]
    Poly -->|Yes, high detail| VP1[Vat Photopolymerization]
    PhotoDetail -->|Yes| MJ[Material Jetting]
    PhotoDetail -->|No| VP2[Vat Photopolymerization]
    Metal -->|Small, complex, fine features| LPBF[Metal Powder Bed Fusion]
    Metal -->|Large, high deposition rate or repair| DED[Directed Energy Deposition]
    Metal -->|High volume, sintered parts| BJm[Metal Binder Jetting]
```

This flow is a simplified teaching aid. Real selection also weighs cost, lead time, required mechanical properties, regulatory requirements, and available suppliers.

---

### Related Terminology Defined in the Standard

The standard's vocabulary extends beyond the seven categories. Selected terms (paraphrased) include:

| Term | Concept |
| --- | --- |
| Feedstock | Bulk material supplied to the AM system to make parts |
| Build platform / build plate | Surface on which the part is built |
| Build volume | Maximum usable space within the machine for building parts |
| Build cycle | Single execution of the additive process producing one or more parts |
| Support structure | Material added to hold or anchor the part during the build and later removed |
| Post-processing | Steps performed after the build to reach final properties or geometry |
| Layer | Material laid down as a unit during the process |
| Part / component | Functional item produced by AM |
| Front-end (data preparation) | Digital steps that prepare geometry and build instructions |
| Orientation | Positioning of the part relative to the build coordinate system |

The standard also defines **feedstock forms** and **energy-source terminology**. For normative definitions, consult the current published edition since wording is revised over time.

---

### Relationship to Other Standards

```mermaid
flowchart LR
    T[ISO/ASTM 52900 Terminology and Categories] --> G[ISO/ASTM 52910 Design Guidelines]
    T --> F[ISO/ASTM 52915 AMF File Format]
    T --> C[ISO/ASTM 52920 Qualification Principles]
    T --> Q[ISO/ASTM 52930 Installation and Operation Qualification]
    T --> P[Process-specific and material-specific standards]
    P --> M1[ASTM F3001, F2924, F3184 and similar material specs]
    P --> A1[Application standards: aerospace, medical, and others]
```

Standard numbers, titles, and status change over time. Practitioners should confirm current versions through ISO, ASTM, or national standards bodies before citing them in specifications.

---

### Practical Application Examples

**Example 1: Writing a Specification**

A procurement drawing note could reference the category rather than a brand:

> "Part to be produced by powder bed fusion of metal (ISO/ASTM 52900 category) in Ti-6Al-4V, stress relieved and HIP'd, with surfaces A and B machined after build."

This wording lets the supplier choose a qualified machine (LPBF or EBM) as long as it meets the stated requirements.

**Example 2: Mapping a Trade Name to a Category**

| Trade or Common Name | ISO/ASTM 52900 Category |
| --- | --- |
| FDM / FFF | Material extrusion |
| SLA / DLP / LCD | Vat photopolymerization |
| SLS / MJF | Powder bed fusion |
| DMLS / SLM / LPBF / EBM | Powder bed fusion |
| LENS / WAAM | Directed energy deposition |
| PolyJet | Material jetting |
| LOM / UAM | Sheet lamination |

Some trade names are hybrids or evolving technologies, and different literature may classify them differently; the underlying physical mechanism is the deciding factor.

**Example 3: Classifying an Unfamiliar Machine**

Work through diagnostic questions:

1. Is material added as liquid resin cured by light? → Vat photopolymerization.
2. Is a powder bed spread and thermally fused? → Powder bed fusion.
3. Is a binder deposited onto powder without a primary heat source fusing the layer? → Binder jetting.
4. Is material melted as it is delivered through a head along a path? → Directed energy deposition.
5. Is material pushed through a nozzle or orifice? → Material extrusion.
6. Are discrete droplets of build material deposited and solidified? → Material jetting.
7. Are sheets cut and bonded? → Sheet lamination.

---

### Limitations of the Classification

- **Hybrid processes** can blur category boundaries (for example, processes combining extrusion with energy sources, or volumetric and tomographic photopolymerization approaches that do not build layer by layer).
- **Emerging technologies** (such as cold spray-based deposition, volumetric additive manufacturing, and certain bioprinting approaches) may not map cleanly onto the seven categories [Inference: classification of these is evolving and may differ between sources].
- **Terminology drift:** Industry marketing terms are not always consistent with the standard.
- **Not a quality ranking:** Category membership says nothing about part quality or suitability; that depends on process control, materials, and qualification.

---

### Common Pitfalls

- Treating brand names (FDM, PolyJet, MJF, DMLS) as universal category names.
- Assuming that all processes require support structures or that none do.
- Confusing *material jetting* (droplets of build material) with *binder jetting* (droplets of binder joining powder).
- Confusing *material extrusion* of thermoplastic with *directed energy deposition* of metal wire, since both feed material through a head; the distinguishing factor is the use of focused thermal energy to melt the feedstock at the deposition point in DED.
- Citing outdated standard versions in formal documents.

---

### Conclusion

ISO/ASTM 52900 provides the shared vocabulary and the seven-category taxonomy on which nearly all AM communication, qualification, and education rest. Mastering the categories, and the physical mechanisms that define them, enables practitioners to classify new machines quickly, write technology-neutral specifications, choose suitable processes for a given application, and navigate the wider family of AM standards. Because the standard is periodically revised, users should consult the current published edition for normative definitions.

---

**Related Topics**

- Material extrusion process parameters and material behavior
- Vat photopolymerization chemistry and cure kinetics
- Powder bed fusion process physics, defects, and qualification
- Directed energy deposition strategies and repair workflows
- Binder jetting shrinkage compensation and sintering
- Material jetting multi-material workflows
- Sheet lamination and ultrasonic additive manufacturing
- ISO/ASTM 52910 design guidelines and DfAM
- ISO/ASTM 52920 and 52930 qualification frameworks
- File formats for AM (STL, 3MF, AMF) and data preparation
- Emerging and hybrid processes outside the seven-category model