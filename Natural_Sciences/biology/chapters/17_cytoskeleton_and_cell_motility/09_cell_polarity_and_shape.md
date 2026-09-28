## Cell Polarity and Shape


### Overview

Cell polarity refers to the asymmetric organization of cellular components — organelles, membrane domains, cytoskeletal structures, and signaling molecules — along one or more defined axes, underlying processes ranging from epithelial barrier function to directional migration and asymmetric cell division. Cell shape, closely intertwined with polarity, is determined by the coordinated mechanical output of the cytoskeleton (actin cortex, microtubules, intermediate filaments) acting against membrane tension and, where present, extracellular constraints. Rather than being a fixed property, both polarity and shape are actively and continuously maintained by conserved molecular modules that establish, reinforce, and, where needed, dynamically reorganize cellular asymmetry.

### Core Molecular Polarity Modules

**Key Points**

Across highly diverse polarized cell types (epithelia, migrating cells, neurons), a small number of evolutionarily conserved protein complexes recur as central organizers of polarity:

- **Par complex** (Par3-Par6-aPKC, atypical protein kinase C): originally identified in *C. elegans* embryo polarity, this complex localizes to specific membrane domains and phosphorylates target substrates to exclude opposing polarity determinants, a mechanism of **mutual antagonism** that sharpens and stabilizes boundaries between polarized domains.
- **Crumbs complex** (Crumbs-Pals1-PATJ): localizes to the apical membrane domain in epithelial cells, cooperating with the Par complex to define and maintain apical identity.
- **Scribble complex** (Scribble-Discs large-Lethal giant larvae): localizes to the basolateral membrane domain, antagonizing apical (Par/Crumbs) complex activity and thereby establishing a sharp apical-basolateral boundary through complex mutual exclusion.

These three modules, though originally characterized independently in different model organisms and contexts, are now understood as a broadly conserved core polarity network, with mutual antagonism between apical (Par/Crumbs) and basolateral (Scribble) modules being a recurring mechanistic theme across polarized cell types and species.

### Epithelial Apical-Basal Polarity

**Key Points**

Epithelial cells represent the most extensively characterized example of stable, long-term cell polarity:

- The **apical domain** faces the external environment or a luminal space and is typically specialized for absorption/secretion, often bearing microvilli (actin-bundle-supported, as in intestinal brush border cells) or cilia.
- The **basolateral domain** faces neighboring cells and the underlying basement membrane, mediating cell-cell and cell-matrix adhesion.
- **Tight junctions**, positioned at the apical-most point of the lateral membrane, form both a paracellular diffusion barrier and a "fence" that physically restricts the lateral diffusion of membrane lipids and proteins between the apical and basolateral domains, maintaining their distinct molecular compositions.
- The **cortical actin cytoskeleton**, anchored to junctional complexes (adherens junctions via cadherin-catenin complexes, tight junctions), together with the underlying microtubule network (in many epithelial cells, organized with minus ends apical and plus ends basal, a polarized arrangement distinct from the centrosome-radiating pattern typical of non-polarized cultured cells), provides the structural scaffold maintaining overall epithelial cell shape and supporting vesicular trafficking asymmetry (apical versus basolateral sorting).

### Establishment of Front-Rear Polarity in Migrating Cells

**Key Points**

Migrating cells establish a distinct polarity axis — front (leading edge) versus rear — that is dynamically generated and maintained rather than fixed, closely coordinated with the mesenchymal/amoeboid migration cycle:

- Rho-family GTPase signaling gradients are central: **Rac1 and Cdc42 activity concentrate at the leading edge**, promoting Arp2/3-driven actin polymerization and protrusion, while **RhoA activity concentrates toward the rear**, driving actomyosin contractility and retraction.
- The **microtubule-organizing center (MTOC/centrosome) and Golgi apparatus** typically reorient to face the direction of migration, positioning the secretory pathway to preferentially deliver membrane and adhesion components toward the leading edge — a polarized trafficking arrangement thought to reinforce and sustain directional persistence.
- **Positive feedback loops** reinforce polarity once initiated: for example, PIP3 accumulation at the front recruits further Rac1 activators, while Rac1-driven actin remodeling itself promotes further local PIP3 production, creating a self-amplifying asymmetry from initially small stochastic or signal-driven fluctuations — conceptually parallel to the PIP3-based directional sensing mechanism underlying chemotaxis.

### Cell Shape Determination: Cortical Mechanics

**Key Points**

Cell shape in many contexts (particularly non-adherent or rounded cells, and cells during mitosis) is dominated by the mechanical properties of the **cell cortex**, a thin (typically ~100-500 nm), dense, cross-linked meshwork of actin filaments, myosin II, and associated cross-linkers (filamin, spectrin) directly beneath the plasma membrane:

- **Cortical tension**, generated by myosin II-driven contraction of this actin meshwork, acts analogously to surface tension in a liquid droplet, favoring a spherical or rounded cell shape when unopposed by other forces (e.g., substrate adhesion, external confinement).
- During **mitotic cell rounding**, many adherent interphase cells transiently retract flattened protrusions and increase cortical tension (via increased myosin II activity and cortical actin density), adopting a more spherical geometry — thought to provide optimal geometric conditions for accurate mitotic spindle positioning and chromosome segregation.
- Local, transient reductions in cortical integrity or myosin-driven cortical flow can produce **membrane blebs** (as discussed under amoeboid migration), illustrating that cortical mechanics, not only polymerization-driven protrusion, is a significant determinant of instantaneous cell shape.

### Polarity Module Interaction Diagram

```mermaid
flowchart TD
    A["Apical determinants: Par3-Par6-aPKC + Crumbs-Pals1-PATJ"] -->|"Mutual antagonism"| B["Basolateral determinants: Scribble-Dlg-Lgl"]
    B -->|"Mutual antagonism"| A
    A --> C["Apical membrane domain: microvilli/cilia, secretion"]
    B --> D["Basolateral membrane domain: cell-cell/cell-matrix adhesion"]
    C --> E["Tight junction: diffusion fence between domains"]
    D --> E
    F["Rac1/Cdc42 (front)"] -->|"Antagonism in migrating cells"| G["RhoA (rear)"]
    G -->|"Antagonism"| F
    F --> H["Leading-edge protrusion (Arp2/3)"]
    G --> I["Rear contraction/retraction (myosin II)"]
```

### Asymmetric Cell Division

**Example**

Cell polarity mechanisms are directly harnessed during **asymmetric cell division**, in which a mother cell divides to produce two daughter cells with distinct fates — a process extensively studied in the *C. elegans* one-cell embryo and in *Drosophila* neuroblasts:

1. Polarity cues (often derived from a prior cell-cell contact or intrinsic asymmetric cue) establish an axis of polarity, positioning the Par complex asymmetrically at one cortical pole.
2. Cell-fate determinants (e.g., specific mRNAs, transcription factors, or signaling regulators) are localized asymmetrically within the cytoplasm, often via a combination of cortical anchoring cues and cytoskeletal (actin/microtubule-based) transport.
3. The mitotic spindle is actively repositioned and oriented along the established polarity axis, frequently through cortical dynein-dependent pulling forces acting on astral microtubules anchored at defined cortical sites.
4. Cytokinesis then partitions the asymmetrically localized determinants unequally between the two daughter cells, producing two cells with distinct developmental potential from a single mitotic division.

This illustrates a direct mechanistic link between the polarity-establishing molecular modules described above and a fundamental developmental outcome (generation of cell-fate diversity), rather than polarity serving a purely architectural or structural role.

### Schematic: Epithelial Apical-Basal Polarity (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Epithelial Apical-Basal Polarity (svg_diagram)</text>

<text x="350" y="55" font-size="11" text-anchor="middle" fill="`#1e3a8a`">Apical (lumen-facing)</text>

<rect x="100" y="65" width="500" height="40" fill="`#93c5fd`" stroke="`#1e3a8a`" stroke-width="1.5" />

<line x1="120" y1="65" x2="120" y2="45" stroke="`#1e3a8a`" stroke-width="2" />

<line x1="140" y1="65" x2="140" y2="45" stroke="`#1e3a8a`" stroke-width="2" />

<line x1="160" y1="65" x2="160" y2="45" stroke="`#1e3a8a`" stroke-width="2" />

<text x="150" y="38" font-size="8" fill="`#1e3a8a`">Microvilli</text>

<rect x="100" y="105" width="500" height="14" fill="#f97316" />
<text x="350" y="115" font-size="9" text-anchor="middle" fill="white">Tight junction (diffusion fence)</text>
<rect x="100" y="119" width="500" height="130" fill="#fef9c3" stroke="#92400e" stroke-width="1" />
<text x="350" y="140" font-size="10" text-anchor="middle" fill="#78350f">Basolateral domain</text>
<text x="350" y="160" font-size="9" text-anchor="middle" fill="#78350f">(cell-cell adhesion, Na+/K+-ATPase, Scribble complex)</text>
<line x1="150" y1="180" x2="150" y2="249" stroke="#16a34a" stroke-width="6" />
<text x="150" y="270" font-size="8" text-anchor="middle" fill="#166534">Adherens junction</text>
<rect x="100" y="249" width="500" height="16" fill="#a3a3a3" />
<text x="350" y="261" font-size="9" text-anchor="middle" fill="white">Basement membrane</text>

<text x="350" y="290" font-size="10" text-anchor="middle" fill="`#374151`">Basal (matrix-facing)</text>

<text x="60" y="90" font-size="9" text-anchor="end" fill="`#1e3a8a`">Par/Crumbs</text>

<text x="60" y="180" font-size="9" text-anchor="end" fill="`#78350f`">Scribble/Dlg/Lgl</text>

</svg>

### Cytoskeletal Contributions to Overall Cell Shape

**Key Points**

While the cortical actin/myosin network dominates fine-scale, dynamic shape control, the other two cytoskeletal systems make distinct, complementary contributions to overall cell architecture:

- **Microtubules**, radiating from the centrosome (or reorganized non-centrosomally in differentiated cells such as neurons and epithelia), resist compressive forces and organize the spatial positioning of organelles, helping to establish and maintain the overall three-dimensional shape and internal organization of the cell, particularly in cell types with elaborate or elongated morphology (e.g., neurons).
- **Intermediate filaments** provide tensile mechanical support distributed throughout the cytoplasm and, via junctional anchoring (desmosomes, hemidesmosomes), across cell-cell and cell-matrix contacts, contributing to a cell's and a tissue's overall mechanical resilience under stress rather than to rapid, dynamic shape change.
- The **spectrin-based membrane skeleton**, best characterized in erythrocytes but present in modified forms in many cell types, provides an additional layer of membrane-proximal mechanical support influencing overall cell shape stability and deformability.

[Inference] The relative quantitative contribution of each cytoskeletal system to overall cell shape varies substantially by cell type and mechanical context (e.g., cortical actomyosin dominates in rounded, non-adherent cells; microtubules and intermediate filaments contribute more prominently in elongated, highly differentiated cell types such as neurons), and a fully generalized, quantitative framework unifying these contributions across all cell types is not established.

### Related Topics

- Actin filament dynamics and cortical actomyosin mechanics
- Cell migration and amoeboid movement (front-rear polarity in motile cells)
- Tight junctions, adherens junctions, and epithelial barrier function
- Asymmetric cell division in *C. elegans* and *Drosophila* neuroblast models
- Planar cell polarity signaling (a distinct, tissue-level polarity axis)
- Microtubule organization in differentiated, non-centrosomal cell types
- Intermediate filaments and mechanical integration of the cytoskeleton
- Rho-family GTPase signaling networks in polarity and motility