## Eukaryotic Cell Organization


### Overview

Eukaryotic cells are distinguished from prokaryotic cells by extensive internal membrane-bound compartmentalization, most notably a true membrane-enclosed nucleus housing the genetic material. This compartmentalization allows spatial separation of specialized biochemical processes, enabling the greater structural and functional complexity characteristic of eukaryotic organisms (protists, fungi, plants, and animals).

### The Nucleus

#### Nuclear Envelope

- A double phospholipid bilayer (inner and outer nuclear membranes) that physically separates the nuclear contents from the cytoplasm
- The outer membrane is continuous with the endoplasmic reticulum, and the space between the two membranes (perinuclear space) is continuous with the ER lumen
- **Nuclear pore complexes**: Large, multi-protein channels embedded in the envelope that regulate selective bidirectional transport of molecules (RNA, ribosomal subunits out; proteins, nucleotides in) between nucleus and cytoplasm

#### Nuclear Contents

- **Chromatin**: DNA complexed with histone proteins, existing in two functionally distinct states: loosely packed euchromatin (transcriptionally active) and densely packed heterochromatin (transcriptionally silent)
- **Nucleolus**: A dense, non-membrane-bound subregion where ribosomal RNA (rRNA) is transcribed and assembled with proteins into pre-ribosomal subunits
- **Nuclear lamina**: A meshwork of intermediate filament proteins (lamins) lining the inner nuclear membrane, providing structural support and involved in chromatin organization

### The Endomembrane System

A functionally and often physically interconnected network of organelles responsible for protein synthesis, modification, sorting, and secretion.

#### Endoplasmic Reticulum (ER)

- **Rough ER**: Studded with ribosomes on its cytoplasmic surface; synthesizes and initially folds proteins destined for secretion, the plasma membrane, or other organelles; also performs initial glycosylation
- **Smooth ER**: Lacks surface ribosomes; site of lipid synthesis, steroid hormone synthesis, and detoxification of drugs/toxins (particularly abundant in liver cells); also sequesters calcium ions (especially in the sarcoplasmic reticulum of muscle cells)

#### Golgi Apparatus

- A stack of flattened, membrane-bound cisternae that further modifies, sorts, and packages proteins and lipids received from the ER
- Proteins move through the Golgi in a directional (cis-to-trans) manner, undergoing sequential modifications (e.g., glycosylation refinement, proteolytic processing)
- Sorts finished products into vesicles directed to their final destinations (plasma membrane, lysosomes, secretory vesicles)

#### Lysosomes

- Membrane-bound organelles containing acid hydrolases (proteases, nucleases, lipases, glycosidases) that function optimally at the lysosome's acidic internal pH (~4.5–5)
- Degrade macromolecules delivered via endocytosis, phagocytosis, or autophagy
- The acidic internal environment also protects the rest of the cell, since these hydrolases are far less active at cytosolic neutral pH if a lysosome ruptures

#### Vesicular Transport

Movement of material between endomembrane compartments occurs via membrane-bound vesicles that bud from one compartment and fuse with the target compartment, mediated by specific coat proteins (e.g., COPI, COPII, clathrin) and membrane-fusion machinery (SNARE proteins).

### Energy-Generating Organelles

#### Mitochondria

- Double-membrane-bound organelles: a relatively smooth outer membrane and a highly folded inner membrane (cristae) that increases surface area for oxidative phosphorylation
- Site of the citric acid (TCA) cycle (in the matrix) and the electron transport chain/ATP synthase (embedded in the inner membrane), generating the majority of cellular ATP in aerobic eukaryotes
- Contain their own circular DNA (mitochondrial DNA, mtDNA) and 70S-type ribosomes, structurally distinct from the cell's nuclear genome and cytoplasmic 80S ribosomes
- Consistent with **endosymbiotic theory**: mitochondria are believed to have originated from an engulfed alpha-proteobacterium that formed a stable, eventually obligate, symbiotic relationship with an ancestral host cell

#### Chloroplasts (plants and algae)

- Double-membrane-bound organelles (with an additional internal thylakoid membrane system) that carry out photosynthesis
- Thylakoid membranes (organized into stacked grana) house the light-dependent reactions; the surrounding stroma houses the light-independent (Calvin cycle) reactions
- Also contain their own circular DNA and 70S ribosomes, similarly explained by endosymbiotic theory (derived from an engulfed cyanobacterium)

### The Cytoskeleton

A dynamic network of protein filaments providing structural support, enabling cell shape maintenance, intracellular transport, and cell motility.

| Filament Type | Subunit Protein | Diameter | Primary Functions |
| --- | --- | --- | --- |
| Microfilaments (actin filaments) | Actin | ~7 nm | Cell shape, muscle contraction, cytokinesis, cell motility (lamellipodia) |
| Intermediate filaments | Varies (e.g., keratins, lamins, vimentin) | ~10 nm | Mechanical/tensile strength, nuclear lamina structure |
| Microtubules | Tubulin (α/β dimers) | ~25 nm | Intracellular transport (motor protein tracks), mitotic spindle, cilia/flagella structure |

- **Motor proteins**: Kinesins and dyneins move cargo along microtubules; myosins move along actin filaments
- **Centrosome/centrioles**: Microtubule-organizing center in animal cells, critical for mitotic spindle formation

### Other Organelles

- **Peroxisomes**: Single-membrane-bound organelles containing oxidative enzymes (e.g., catalase) that break down fatty acids (via beta-oxidation) and detoxify reactive oxygen species and other harmful compounds
- **Vacuoles**: Membrane-bound storage compartments; plant cells typically possess one large central vacuole that maintains turgor pressure, stores metabolites/waste, and contributes substantially to cell size regulation
- **Cell wall** (plants, fungi, many protists—absent in animal cells): Rigid extracellular structure providing mechanical support; composed of cellulose in plants, chitin in fungi

### Mermaid: Eukaryotic Cell Organelle Overview

```mermaid
flowchart TD
    A[Eukaryotic Cell] --> B[Nucleus]
    A --> C[Endomembrane System]
    A --> D[Energy Organelles]
    A --> E[Cytoskeleton]
    A --> F[Other Organelles]

    B --> B1[Nuclear envelope + pores]
    B --> B2[Chromatin]
    B --> B3[Nucleolus]

    C --> C1[Rough ER]
    C --> C2[Smooth ER]
    C --> C3[Golgi Apparatus]
    C --> C4[Lysosomes]

    D --> D1[Mitochondria]
    D --> D2[Chloroplasts - plants/algae]

    E --> E1[Microfilaments - actin]
    E --> E2[Intermediate filaments]
    E --> E3[Microtubules]

    F --> F1[Peroxisomes]
    F --> F2[Vacuoles]
    F --> F3[Cell wall - plants/fungi]
```

<svg_diagram_placeholder>

<svg width="700" height="420" viewBox="0 0 700 420" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold">Generalized Animal Cell Organization (svg_diagram)</text>
<ellipse cx="350" cy="230" rx="310" ry="170" fill="#f8f9fa" stroke="#333" stroke-width="2"/>
<text x="350" y="80" text-anchor="middle" font-size="11">Plasma Membrane</text>
<circle cx="280" cy="230" r="80" fill="#e8f0fe" stroke="#4285f4" stroke-width="2"/>
<text x="280" y="200" text-anchor="middle" font-size="11">Nucleus</text>
<circle cx="280" cy="245" r="22" fill="#c6dafc" stroke="#4285f4"/>
<text x="280" y="250" text-anchor="middle" font-size="8">Nucleolus</text>
<path d="M 420 150 Q 460 160, 450 190 Q 480 200, 460 230" fill="none" stroke="#fbbc04" stroke-width="10" stroke-linecap="round"/>
<text x="470" y="140" text-anchor="middle" font-size="9">Rough ER</text>
<g transform="translate(480,260)">
<ellipse cx="0" cy="0" rx="35" ry="10" fill="none" stroke="#34a853" stroke-width="3"/>
<ellipse cx="0" cy="12" rx="30" ry="9" fill="none" stroke="#34a853" stroke-width="3"/>
<ellipse cx="0" cy="24" rx="25" ry="8" fill="none" stroke="#34a853" stroke-width="3"/>
<text x="0" y="45" text-anchor="middle" font-size="9">Golgi</text>
</g>
<ellipse cx="200" cy="330" rx="35" ry="20" fill="#fce8e6" stroke="#ea4335" stroke-width="2"/>
<text x="200" y="335" text-anchor="middle" font-size="8">Mitochondrion</text>
<circle cx="400" cy="330" r="14" fill="#f3e8fd" stroke="#a142f4" stroke-width="2"/>
<text x="400" y="355" text-anchor="middle" font-size="8">Lysosome</text>
</svg>

### Structural and Functional Comparison: Plant vs. Animal Cells

| Feature | Animal Cell | Plant Cell |
| --- | --- | --- |
| Cell wall | Absent | Present (cellulose) |
| Chloroplasts | Absent | Present |
| Central vacuole | Absent (small vacuoles may be present) | Present (large, prominent) |
| Centrioles | Typically present | Typically absent |
| Lysosomes | Common | Less prominent (vacuole often performs analogous degradative functions) |

### Worked Example: Secretory Protein Pathway

Tracing a secreted protein illustrates the coordinated function of the endomembrane system:

1. mRNA is translated by ribosomes on the rough ER; the growing polypeptide is co-translationally translocated into the ER lumen.
2. Initial folding and glycosylation occur within the ER lumen; properly folded proteins are packaged into COPII-coated vesicles.
3. Vesicles fuse with the cis-face of the Golgi apparatus; the protein undergoes sequential modification while moving through Golgi cisternae toward the trans-face.
4. At the trans-Golgi network, the protein is sorted and packaged into a secretory vesicle.
5. The secretory vesicle traffics to the plasma membrane and fuses with it (exocytosis), releasing the protein extracellularly.

### Related Topics

- Prokaryotic Cell Organization
- Endosymbiotic Theory
- Cell Division and the Cell Cycle
- Protein Synthesis, Folding, and the Secretory Pathway
- Cytoskeletal Dynamics and Motor Proteins
- Development of Cell Theory