## Cytokinesis in Animal and Plant Cells

### Overview

Cytokinesis is the final stage of cell division, physically partitioning the cytoplasm of a single mitotic (or meiotic) cell into two separate daughter cells. Although it accomplishes the same fundamental outcome across eukaryotes, the mechanism differs substantially between animal cells, which lack a rigid cell wall and use an actomyosin contractile ring to pinch the cell in two, and plant cells, which possess a cell wall and instead build a new dividing membrane and wall from the inside outward via a phragmoplast-directed process.

**Key Points**

- Both mechanisms are spatially positioned by signals emanating from the anaphase mitotic spindle, ensuring the division plane bisects the segregated chromosome sets.
- Animal cytokinesis is centripetal (constriction inward from the cortex); plant cytokinesis is centrifugal (new wall material builds outward from the center).
- Both processes are coordinated with, but mechanistically distinct from, nuclear division (karyokinesis), and can in principle be uncoupled experimentally.

---

### Animal Cell Cytokinesis

#### Spatial Cue: Positioning the Division Plane

- The **central spindle** (also called the spindle midzone), composed of antiparallel interpolar microtubules bundled by the protein **PRC1**, forms between segregating chromosome sets during anaphase.
- The **centralspindlin complex** (MKLP1 kinesin + RacGAP1) localizes to the central spindle and, together with astral microtubule signals reaching the cortex, defines the equatorial cortical region where the contractile ring will assemble.
- **Astral microtubules** contacting the cell cortex also contribute positional cues, particularly in larger or flatter cells, ensuring the furrow forms midway between the two spindle poles.

#### Contractile Ring Assembly and Constriction

- **RhoA GTPase** is locally activated at the equatorial cortex via the RhoGEF **Ect2**, which is recruited by centralspindlin.
- Active RhoA-GTP drives:
  - Assembly of **actin filaments** (via formins, e.g., mDia2)
  - Activation of **non-muscle myosin II** (via Rho-kinase/ROCK-mediated phosphorylation of the myosin regulatory light chain)
- The resulting **actomyosin contractile ring** assembles just beneath the plasma membrane at the cell equator.
- Myosin II motor activity slides actin filaments past one another, progressively constricting the ring diameter.
- Constriction produces an inward indentation of the plasma membrane called the **cleavage furrow**, which deepens as the ring continues to constrict.

#### Abscission

- As the furrow ingresses fully, the two daughter cells remain connected by a thin cytoplasmic bridge containing the compacted remnants of the central spindle, termed the **midbody**.
- The **ESCRT-III** membrane-remodeling machinery is recruited to the midbody and mediates the final membrane scission event, termed **abscission**, physically separating the two daughter cells.
- Abscission timing is regulated and can be delayed (the "abscission checkpoint" / NoCut pathway) if chromatin or other structures remain trapped in the cytoplasmic bridge, preventing premature severing that would damage DNA.

---

### Plant Cell Cytokinesis

Plant cells face a distinct structural constraint: a rigid cellulose-based cell wall prevents furrow-based constriction. Instead, plant cytokinesis builds a new partition from within the cell outward.

#### The Phragmoplast

- Following anaphase, the central spindle remnant reorganizes into the **phragmoplast**, a plant-specific structure composed of two opposing sets of antiparallel microtubules (and associated actin filaments) with plus-ends overlapping at the equatorial midzone.
- The phragmoplast expands centrifugally (outward) from the center of the cell toward the parental cell wall as division proceeds.

#### Cell Plate Formation

- **Golgi-derived vesicles**, carrying cell wall precursor materials (polysaccharides, membrane lipids) and delivered along phragmoplast microtubules via kinesin motors, are trafficked to the equatorial midzone.
- Vesicles fuse with one another, mediated by tethering complexes and SNARE proteins (notably the syntaxin **KNOLLE**), forming a disk-shaped membranous structure called the **cell plate**.
- The cell plate expands outward, guided by continued phragmoplast growth at its leading edge, until it reaches and fuses with the parental plasma membrane and cell wall at the cell cortex.
- Upon fusion, the cell plate matures into a new cross wall, and cellulose is deposited to complete formation of a rigid **new cell wall** separating the two daughter cells.
- Plasmodesmata (cytoplasmic channels connecting adjacent plant cells) are established within the new cell plate during this process, derived from trapped tubules of endoplasmic reticulum.

**Example**

In a dividing plant meristem cell, the orientation of the future cell plate is predicted well before mitosis by the **preprophase band**, a transient cortical ring of microtubules and actin that marks the future division site during late $G_2$/early prophase and disassembles before metaphase. Even though this band is gone by the time the phragmoplast forms, the phragmoplast's outward expansion is guided to fuse precisely at the cortical site the preprophase band had marked, illustrating that plant division-plane selection is established well in advance of the actual cytokinetic machinery's assembly.

---

### Comparative Summary

| Feature | Animal Cells | Plant Cells |
| --- | --- | --- |
| Structural constraint | Flexible plasma membrane, no wall | Rigid cellulose cell wall |
| Division mechanism | Centripetal constriction (furrowing) | Centrifugal cell plate expansion |
| Key structure | Actomyosin contractile ring | Phragmoplast + cell plate |
| Positioning signal | Centralspindlin, RhoA/Ect2, astral MTs | Preprophase band (pre-mitotic), phragmoplast (post-anaphase) |
| Key motor/regulatory protein | Myosin II, RhoA GTPase | Kinesins (vesicle transport), KNOLLE syntaxin |
| Final separation event | Abscission (ESCRT-III mediated) | Cell plate fusion with parental wall |
| New material delivered by | N/A (existing membrane constricts) | Golgi-derived vesicles (wall precursors) |

---

### Diagram: Contractile Ring vs. Cell Plate Mechanisms (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Animal vs. Plant Cytokinesis (svg_diagram)</text>

<text x="150" y="50" font-size="13" text-anchor="middle" fill="#333" font-weight="bold">Animal Cell</text>

<ellipse cx="150" cy="150" rx="100" ry="70" fill="none" stroke="`#4a90d9`" stroke-width="2" />

<path d="M150,80 Q120,150 150,220" fill="none" stroke="`#c94f4f`" stroke-width="4" />

<path d="M150,80 Q180,150 150,220" fill="none" stroke="`#c94f4f`" stroke-width="4" />

<text x="150" y="255" font-size="11" text-anchor="middle" fill="#333">Contractile ring</text>

<text x="150" y="270" font-size="11" text-anchor="middle" fill="#333">constricts inward</text>

<text x="480" y="50" font-size="13" text-anchor="middle" fill="#333" font-weight="bold">Plant Cell</text>

<rect x="380" y="80" width="200" height="140" fill="none" stroke="`#4a90d9`" stroke-width="3" />

<line x1="480" y1="140" x2="480" y2="160" stroke="`#7ac36a`" stroke-width="6" />

<line x1="460" y1="150" x2="500" y2="150" stroke="`#7ac36a`" stroke-width="2" stroke-dasharray="3,2" />

<line x1="440" y1="150" x2="520" y2="150" stroke="`#7ac36a`" stroke-width="2" stroke-dasharray="3,2" />

<text x="480" y="255" font-size="11" text-anchor="middle" fill="#333">Cell plate expands</text>

<text x="480" y="270" font-size="11" text-anchor="middle" fill="#333">outward (phragmoplast)</text>

</svg>

---

### Diagram: Cytokinesis Pathway Logic

```mermaid
flowchart TD
    Anaphase[Anaphase: chromosomes segregate] --> Spindle[Central spindle/midzone forms]

    Spindle --> AnimalBranch[Animal Pathway]
    AnimalBranch --> Centralspindlin[Centralspindlin recruits Ect2]
    Centralspindlin --> RhoA[RhoA-GTP activated at equator]
    RhoA --> ActinMyosin[Actin + Myosin II contractile ring]
    ActinMyosin --> Furrow[Cleavage furrow ingresses]
    Furrow --> Midbody[Midbody forms]
    Midbody --> ESCRT[ESCRT-III mediated abscission]
    ESCRT --> DaughterA[Two daughter cells - Animal]

    Spindle --> PlantBranch[Plant Pathway]
    PlantBranch --> Phragmoplast[Phragmoplast forms from central spindle remnant]
    Phragmoplast --> Vesicles[Golgi vesicles trafficked to midzone]
    Vesicles --> CellPlate[Cell plate forms and expands centrifugally]
    CellPlate --> Fusion[Fuses with parental plasma membrane/wall]
    Fusion --> DaughterP[Two daughter cells - Plant]

    PPB[Preprophase band - pre-mitotic] -.marks future site.-> Fusion
```

---

### Clinical / Applied Relevance

- Failure of cytokinesis (e.g., abscission failure) can produce binucleate or polyploid cells; incomplete cytokinesis is exploited physiologically in specific contexts such as megakaryocyte development, where deliberate cytokinesis failure contributes to polyploidization [Unverified: confirm current mechanistic detail against recent hematopoiesis literature].
- Mutations affecting Rho-pathway or ESCRT components have been studied in relation to cytokinesis failure and resulting genomic instability in cancer contexts [Inference: specific causal contributions remain an active area of investigation].

---

**Next Steps**

- RhoA Signaling and Small GTPase Regulation in Mitosis
- ESCRT Machinery and Membrane Abscission Mechanisms
- The Preprophase Band and Division Plane Determination in Plants
- Polyploidy and Cytokinesis Failure in Development
- Meiotic Cytokinesis: Comparisons and Special Cases