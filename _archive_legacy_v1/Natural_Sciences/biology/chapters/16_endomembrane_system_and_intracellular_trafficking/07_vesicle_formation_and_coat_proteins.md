## Vesicle Formation and Coat Proteins


### Overview

Vesicular transport is the primary mechanism by which cargo — proteins, lipids, and other macromolecules — moves between membrane-bound compartments of the endomembrane system without requiring cargo to cross a lipid bilayer directly. This process depends on **coat protein complexes**, cytosolic protein assemblies that are recruited to a donor membrane, deform it into a curved bud, concentrate specific cargo, and pinch off a transport vesicle. Three major coat systems operate in eukaryotic cells — **COPII**, **COPI**, and **clathrin** — each defined by a distinct itinerary, cargo selection logic, and regulatory GTPase, together forming a modular toolkit that governs the directionality and specificity of nearly all intracellular vesicular traffic.

### General Principles of Coated Vesicle Formation

**Key Points**

- Vesicle budding proceeds through a broadly conserved sequence of steps regardless of which coat system is involved: **GTPase activation** at the donor membrane, **coat recruitment**, **cargo selection**, **membrane curvature generation**, and **scission (fission)** to release the vesicle
- Each coat system is regulated by a dedicated small GTPase that cycles between an inactive GDP-bound cytosolic form and an active, membrane-bound GTP-bound form; this **GTPase switch** provides the spatial and temporal control that restricts coat assembly to the correct membrane at the correct time
- Once formed, most coated vesicles undergo rapid **coat disassembly** (typically triggered by GTP hydrolysis on the regulatory GTPase) shortly after budding, exposing the underlying vesicle membrane and its associated fusion machinery (SNAREs, tethers) needed to dock and fuse with the target compartment
- Cargo selection is generally mediated by direct or adaptor-mediated recognition of short linear **sorting signals** (sequence motifs or, for lipids, headgroup structures) present in the cytoplasmic domains of transmembrane cargo proteins, ensuring that vesicles are loaded with the correct, itinerary-appropriate cargo rather than forming as indiscriminate membrane blebs

```mermaid
flowchart TD
    A[GDP-bound GTPase in cytosol] --> B[GEF-catalyzed GTP exchange<br/>at donor membrane]
    B --> C[GTP-bound GTPase<br/>membrane-anchored]
    C --> D[Coat protein recruitment]
    D --> E[Cargo selection via<br/>sorting signal recognition]
    E --> F[Membrane curvature generation]
    F --> G[Scission: vesicle released]
    G --> H[GTP hydrolysis:<br/>coat disassembly]
    H --> I[Vesicle fusion machinery exposed<br/>SNAREs, tethers]
```

### COPII: ER-to-Golgi Anterograde Transport

**Key Points**

- COPII vesicles mediate **anterograde (forward) transport from the ER to the Golgi**, budding from specialized regions of the ER membrane called **ER exit sites (ERES)**
- Regulated by the small GTPase **Sar1**, which is activated by its dedicated guanine nucleotide exchange factor **Sec12**, an ER-membrane-resident protein that restricts Sar1 activation specifically to ERES
- Activated, GTP-bound Sar1 inserts an N-terminal amphipathic helix into the ER membrane, initiating local curvature, and recruits the inner coat layer **Sec23/Sec24**, which directly binds cargo sorting signals in the cytoplasmic tails of transmembrane cargo proteins (Sec24 is the principal cargo-recognition subunit, with multiple distinct cargo-binding sites accommodating different sorting motifs)
- The outer coat layer, **Sec13/Sec31**, is recruited on top of the Sec23/24 layer, forming a cage-like lattice that further curves the membrane and drives vesicle scission
- Sar1's intrinsic GTP hydrolysis (stimulated by Sec23, which also acts as a GTPase-activating protein, GAP) triggers coat disassembly after budding, and is thought to also play a role in proofreading proper cargo loading before commitment to fission
- COPII vesicles frequently fuse with one another to form the **ER-Golgi intermediate compartment (ERGIC)** before reaching the cis-Golgi, particularly in vertebrate cells

```mermaid
flowchart TD
    A[Sec12 GEF activates Sar1<br/>at ER exit site] --> B[Sar1-GTP inserts<br/>amphipathic helix]
    B --> C[Sec23/Sec24 inner coat<br/>recruited, binds cargo]
    C --> D[Sec13/Sec31 outer coat<br/>cage assembly]
    D --> E[Membrane curvature + scission]
    E --> F[COPII vesicle released]
    F --> G[Sec23 GAP activity:<br/>Sar1 GTP hydrolysis]
    G --> H[Coat disassembly]
    F --> I[Fusion with ERGIC / cis-Golgi]
```

### COPI: Golgi-to-ER and Intra-Golgi Retrograde Transport

**Key Points**

- COPI vesicles mediate **retrograde transport from the Golgi back to the ER**, and also contribute to intra-Golgi retrograde transport of resident Golgi enzymes during cisternal maturation
- Regulated by the small GTPase **Arf1**, activated by Golgi-membrane-associated guanine nucleotide exchange factors (GBF1 among others), analogous in logic to Sar1's activation by Sec12 but operating at a different membrane and via a different GEF family
- Unlike the two-layer Sec23/24-Sec13/31 architecture of COPII, COPI coat assembly recruits a single, pre-assembled cytosolic heptameric complex called **coatomer**, which is recruited en bloc to the Arf1-GTP-decorated membrane
- COPI-mediated retrieval of ER-resident luminal proteins that escape to the Golgi depends on recognition of the C-terminal **KDEL sequence** by the KDEL receptor, which itself is captured into COPI vesicles for retrograde transport, along with its bound KDEL-tagged cargo
- COPI also retrieves type I membrane proteins bearing a **cytoplasmic KKXX or KXKX dibasic motif**, recognized directly by coatomer subunits, illustrating that COPI cargo selection operates through at least two mechanistically distinct sorting-signal recognition systems (direct dibasic motif binding versus receptor-mediated KDEL retrieval)

### Clathrin: Plasma Membrane Endocytosis and TGN-to-Endosome Transport

**Key Points**

- Clathrin-coated vesicles mediate two major, itinerary-distinct trafficking routes: **endocytosis from the plasma membrane** and **transport from the trans-Golgi network to endosomes/lysosomes**
- The **clathrin triskelion** — three clathrin heavy chains and three light chains arranged in a three-legged structure — self-assembles into a polyhedral lattice (a geodesic-like cage) that coats the cytosolic face of the budding membrane, providing the primary mechanical scaffold for curvature generation
- Unlike COPI and COPII, clathrin itself does not bind cargo or membrane lipids directly; this function is performed by dedicated **adaptor protein (AP) complexes**, which link clathrin to the membrane and to cargo sorting signals simultaneously:
  - **AP-2**: operates at the plasma membrane, mediating clathrin-dependent endocytosis
  - **AP-1**: operates at the trans-Golgi network, mediating transport toward endosomes/lysosomes (including the mannose-6-phosphate-tagged lysosomal enzyme route)
  - **AP-3**: mediates a related, partially clathrin-independent route to lysosomes and lysosome-related organelles
- Adaptor complexes recognize short linear cargo sorting motifs in cytoplasmic tails, most commonly **tyrosine-based motifs (YXXΦ, where Φ is a bulky hydrophobic residue)** and **dileucine-based motifs ([DE]XXXL[LI])**
- Vesicle scission at the plasma membrane is carried out by the large GTPase **dynamin**, which oligomerizes into a helical collar around the neck of the budding vesicle and uses GTP hydrolysis-driven conformational changes to constrict and sever the membrane neck
- After budding, the clathrin coat is rapidly disassembled by the chaperone **Hsc70**, working together with the cofactor **auxilin**, which recruits Hsc70 to the coat and stimulates its ATPase activity to drive triskelion release

```mermaid
flowchart TD
    A[Cargo with sorting motif<br/>YXXphi or dileucine] --> B{Location}
    B -->|Plasma membrane| C[AP-2 adaptor recruitment]
    B -->|trans-Golgi Network| D[AP-1 adaptor recruitment]
    C --> E[Clathrin triskelion lattice assembly]
    D --> E
    E --> F[Membrane curvature]
    F --> G[Dynamin oligomerizes<br/>at vesicle neck]
    G --> H[GTP hydrolysis:<br/>scission]
    H --> I[Clathrin-coated vesicle released]
    I --> J[Auxilin recruits Hsc70]
    J --> K[Coat disassembly]
```

### Comparative Summary of Coat Systems

| Feature | COPII | COPI | Clathrin |
| --- | --- | --- | --- |
| Primary route | ER to Golgi (anterograde) | Golgi to ER; intra-Golgi retrograde | Plasma membrane endocytosis; TGN to endosome |
| Regulatory GTPase | Sar1 | Arf1 | N/A (uses dynamin for scission) |
| GEF | Sec12 | GBF1 (and others) | N/A |
| Coat architecture | Two layers: Sec23/24 + Sec13/31 | Single heptameric coatomer complex | Triskelion lattice + adaptor complexes (AP-1, AP-2, AP-3) |
| Cargo recognition | Sec24 (direct) | Coatomer (direct, dibasic motifs); KDEL receptor (indirect) | Adaptor complexes (tyrosine/dileucine motifs) |
| Scission mechanism | Sec13/31 cage constriction | Coatomer-driven | Dynamin GTPase |

### Alternative and Non-Canonical Vesicle Formation Mechanisms

**Key Points**

- **Clathrin-independent endocytosis (CIE)**: several distinct pathways exist for internalizing plasma membrane cargo without clathrin, including caveolin-dependent endocytosis (using the cholesterol-binding protein caveolin to form flask-shaped membrane invaginations called caveolae) and other less-characterized clathrin-independent routes; these pathways are generally considered mechanistically diverse rather than representing a single unified alternative system
- **Retromer complex**: mediates a distinct, non-COP/non-clathrin-coated retrieval pathway from endosomes back to the trans-Golgi network or plasma membrane, using a different set of coat/cargo-recognition components (including sorting nexins) and illustrating that the three classical coat systems do not exhaustively cover all vesicular trafficking routes in the cell
- [Inference] The existence of multiple clathrin-independent and retromer-based pathways is generally cited as evidence that the "three coat systems" framework, while a useful organizing structure for the best-characterized routes, is a simplification of a more extensive and still-actively-mapped total vesicular trafficking network

### Coat Protein Dysfunction and Disease

**Key Points**

- Mutations affecting COPII components (e.g., SEC23A) are associated with **cranio-lenticulo-sutural dysplasia**, a skeletal disorder linked to defective collagen secretion, illustrating the physiological importance of efficient bulky-cargo COPII export
- Defects in AP-3 adaptor complex components are linked to **Hermansky-Pudlak syndrome**, affecting biogenesis of lysosome-related organelles (melanosomes, platelet dense granules), producing albinism and bleeding tendency phenotypes
- [Unverified] The full genetic and clinical spectrum of coat-protein-associated human diseases continues to expand as new cases are characterized, and specific disease-gene associations should be verified against current medical genetics literature

### Techniques for Studying Vesicle Formation

**Key Points**

- **Cell-free reconstitution assays**: purified coat components, GTPases, GEFs, and donor membranes (or synthetic liposomes) combined in vitro to reconstitute vesicle budding, allowing biochemical dissection of minimal machinery requirements — historically foundational to identifying the COPI, COPII, and clathrin systems
- **Cryo-electron microscopy and cryo-electron tomography**: resolve coat lattice architecture and budding intermediates at near-atomic to nanometer resolution, substantially advancing structural understanding of coat protein cage geometry in recent years
- **Live-cell TIRF (Total Internal Reflection Fluorescence) microscopy**: enables real-time visualization of individual clathrin-coated pit formation and dynamin-mediated scission events at the plasma membrane
- **GTPase-locked mutants (constitutively active or dominant-negative)**: used experimentally to trap coat assembly/disassembly at defined stages for mechanistic study
- [Unverified] As structural and live-imaging methodology in this area continues to advance rapidly, current best-practice protocols should be cross-checked against recent primary literature

### Related Topics

- Golgi apparatus structure and cisternal maturation
- Rough ER and cotranslational translocation
- Lysosome biogenesis and mannose-6-phosphate targeting
- SNARE proteins and membrane fusion specificity
- Endocytosis and receptor-mediated internalization
- Retromer complex and endosomal retrieval pathways
- Dynamin structure and mechanochemistry
- Hermansky-Pudlak syndrome and lysosome-related organelle biogenesis