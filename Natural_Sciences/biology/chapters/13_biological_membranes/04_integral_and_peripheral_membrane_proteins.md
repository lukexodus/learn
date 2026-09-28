## Integral and Peripheral Membrane Proteins


### Overview

Membrane proteins are functional and structural components embedded in or associated with the lipid bilayer, accounting for roughly 25–50% of membrane mass depending on membrane type. Based on the strength and mode of their association with the bilayer, membrane proteins are classified into two principal categories: **integral membrane proteins**, which are embedded within or span the hydrophobic core, and **peripheral membrane proteins**, which associate loosely with the membrane surface or with integral proteins. This classification underlies nearly all membrane functions, including transport, signaling, cell adhesion, and enzymatic catalysis.

### Classification Criteria

The defining distinction between integral and peripheral proteins is based on **extractability**:

| Criterion | Integral Proteins | Peripheral Proteins |
| --- | --- | --- |
| Bilayer association | Embedded within or spanning the hydrophobic core | Bound to membrane surface or to integral proteins |
| Extraction method | Requires detergents or organic solvents to disrupt hydrophobic interactions | Removed by mild treatments: high salt, pH changes, or chelating agents (e.g., EDTA) |
| Amphipathicity | Contains hydrophobic transmembrane domains | Generally hydrophilic; lacks embedded hydrophobic domains |
| Bond type | Hydrophobic interactions with the lipid core | Ionic and hydrogen bonds with lipid head groups or protein surfaces |

### Integral Membrane Proteins

#### Structural Subtypes

**1. Transmembrane Proteins**

Span the entire lipid bilayer one or more times, with domains exposed on both extracellular and cytoplasmic faces.

- **Single-pass (bitopic) proteins**: Cross the membrane once. Examples include glycophorin A and receptor tyrosine kinases.
- **Multi-pass (polytopic) proteins**: Cross the membrane multiple times. Examples include G protein-coupled receptors (7 transmembrane passes), ion channels, and transporters.

**2. Lipid-Anchored (Lipid-Linked) Proteins**

Covalently attached to lipid molecules embedded in one leaflet, without a transmembrane domain themselves. Though sometimes classified separately, they are functionally integral due to the strength of the lipid anchor.

- **GPI-anchored proteins**: Attached via a glycosylphosphatidylinositol anchor to the outer leaflet (e.g., alkaline phosphatase, Thy-1).
- **Prenylated proteins**: Modified with farnesyl or geranylgeranyl groups, anchoring to the cytoplasmic leaflet (e.g., Ras GTPases).
- **Palmitoylated/myristoylated proteins**: Fatty acid chains (palmitate, myristate) covalently attached to cysteine or glycine residues, anchoring proteins to the cytoplasmic face (e.g., Src-family kinases).

#### Structural Motifs Spanning the Bilayer

- **α-helical transmembrane domains**: The most common motif, typically 20–25 hydrophobic residues forming a single α-helix that satisfies the hydrogen-bonding requirements of the peptide backbone within the low-dielectric lipid environment. Found in most receptors, transporters, and channels.
- **β-barrel structures**: Composed of multiple antiparallel β-strands forming a cylindrical pore; characteristic of outer membrane proteins in Gram-negative bacteria, mitochondria, and chloroplasts (e.g., porins).

**Key Points**

- α-helices dominate plasma membrane transmembrane architecture because the helix backbone hydrogen bonds are fully satisfied internally, allowing hydrophobic side chains to face the lipid core.
- β-barrels are restricted to outer membranes of double-membrane organelles and bacteria because they require insertion machinery (e.g., the BAM complex) distinct from that used for α-helical proteins.

#### Determining Transmembrane Domains: Hydropathy Analysis

Transmembrane α-helices are predicted computationally using **hydropathy (Kyte-Doolittle) plots**, which assign each amino acid a hydrophobicity value and calculate a sliding window average across the sequence. A window of approximately 20 residues with a hydropathy index consistently above a threshold (commonly ~1.6–2.0) suggests a potential membrane-spanning helix.

$$\text{Hydropathy Score}_i = \frac{1}{n}\sum_{j=i}^{i+n-1} H_j$$

where $H_j$ is the hydrophobicity value of residue $j$ (Kyte-Doolittle scale) and $n$ is the window size (typically 19–21 residues).

**Example**

Bacteriorhodopsin, a seven-transmembrane light-driven proton pump, exhibits seven distinct hydrophobic peaks in its hydropathy plot, each corresponding to one of its membrane-spanning α-helices, consistent with structural data from X-ray crystallography and cryo-EM.

### Peripheral Membrane Proteins

#### Modes of Association

Peripheral proteins associate with membranes through non-covalent, generally reversible interactions:

- **Electrostatic interactions**: Binding to charged phospholipid head groups (e.g., phosphatidylserine, PIP2) via basic residue clusters (e.g., polybasic domains in MARCKS protein).
- **Protein-protein interactions**: Binding to the cytoplasmic or extracellular domains of integral membrane proteins (e.g., ankyrin binding to Band 3 in erythrocytes; G proteins associating with GPCRs).
- **Specific lipid-binding domains**: Modular domains that recognize particular phospholipids:
  - **PH domains** (pleckstrin homology) bind PIP2/PIP3.
  - **C1 domains** bind diacylglycerol.
  - **C2 domains** bind phospholipids in a Ca²⁺-dependent manner (e.g., in protein kinase C, synaptotagmin).
  - **FYVE domains** bind PI3P, important in endosomal trafficking.

#### Functional Roles

- **Cytoskeletal linkage**: Spectrin, ankyrin, and Band 4.1 form the membrane skeleton underlying the erythrocyte plasma membrane, providing mechanical stability and shape.
- **Enzymatic activity**: Many peripheral proteins are enzymes that act at the membrane surface (e.g., protein kinase C, phospholipase C).
- **Signal transduction**: Heterotrimeric G proteins (Gα, Gβγ subunits) are peripheral proteins that shuttle between membrane-bound and cytosolic states depending on nucleotide binding and lipid modification status.
- **Vesicle trafficking**: Coat proteins (e.g., clathrin, COPI, COPII) transiently associate with membranes to drive vesicle budding.

**Example**

The erythrocyte membrane skeleton illustrates the interplay between integral and peripheral proteins: the integral protein **Band 3** (anion exchanger) spans the membrane and connects, via the peripheral protein **ankyrin**, to the **spectrin** cytoskeletal lattice underlying the bilayer. This network confers the red blood cell's characteristic biconcave shape and deformability required to traverse narrow capillaries.

### Comparative Diagram

```mermaid
flowchart TB
    subgraph Extracellular["Extracellular Space"]
        E1["Peripheral protein<br/>(extracellular face)"]
    end
    subgraph Bilayer["Lipid Bilayer"]
        I1["Single-pass integral protein"]
        I2["Multi-pass integral protein<br/>(alpha-helical bundle)"]
        I3["Beta-barrel protein<br/>(porin-type)"]
        L1["GPI-anchored protein"]
    end
    subgraph Cytoplasm["Cytoplasmic Face"]
        P1["Peripheral protein<br/>(electrostatic binding)"]
        P2["Peripheral protein<br/>(bound to integral protein tail)"]
        P3["Lipid-anchored protein<br/>(prenylated, e.g. Ras)"]
    end
    I1 --- P2
    I2 --- Extracellular
    L1 --- Extracellular
    P1 -.PIP2 binding.- Bilayer
    P3 -.farnesyl anchor.- Bilayer
```

### Structural Schematic (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="20" y="20" font-size="14" font-weight="bold" fill="#222">Integral vs Peripheral Membrane Proteins (svg_diagram)</text>

<rect x="0" y="110" width="700" height="14" fill="#a0c4ff" />
<rect x="0" y="180" width="700" height="14" fill="#a0c4ff" />
<g stroke="#5588cc" stroke-width="2">
<line x1="30" y1="124" x2="30" y2="180" />
<line x1="70" y1="124" x2="70" y2="180" />
<line x1="150" y1="124" x2="150" y2="180" />
<line x1="190" y1="124" x2="190" y2="180" />
<line x1="500" y1="124" x2="500" y2="180" />
<line x1="540" y1="124" x2="540" y2="180" />
<line x1="620" y1="124" x2="620" y2="180" />
<line x1="660" y1="124" x2="660" y2="180" />
</g>

<rect x="105" y="90" width="16" height="120" rx="6" fill="#e63946" />
<text x="70" y="80" font-size="11" fill="#222">Single-pass integral</text>

<rect x="230" y="100" width="12" height="100" rx="5" fill="#06d6a0" />
<rect x="248" y="100" width="12" height="100" rx="5" fill="#06d6a0" />
<rect x="266" y="100" width="12" height="100" rx="5" fill="#06d6a0" />
<path d="M242,100 C255,85 255,85 248,100" stroke="#06d6a0" fill="none" stroke-width="3" />
<path d="M260,200 C255,215 255,215 266,200" stroke="#06d6a0" fill="none" stroke-width="3" />
<text x="220" y="80" font-size="11" fill="#222">Multi-pass (alpha-helical)</text>

<ellipse cx="360" cy="220" rx="30" ry="14" fill="#ffd166" />
<line x1="360" y1="206" x2="370" y2="182" stroke="#333" stroke-width="1.5" />
<text x="320" y="250" font-size="11" fill="#222">Peripheral (electrostatic)</text>

<ellipse cx="440" cy="80" rx="28" ry="13" fill="#ffd166" />
<text x="400" y="60" font-size="11" fill="#222">Peripheral (extracellular)</text>

<line x1="580" y1="180" x2="580" y2="230" stroke="#8338ec" stroke-width="3" />
<ellipse cx="580" cy="245" rx="22" ry="12" fill="#8338ec" />
<text x="540" y="270" font-size="11" fill="#222">Lipid-anchored (e.g. Ras)</text>
</svg>

### Membrane Protein Insertion and Biosynthesis

Most integral membrane proteins are co-translationally inserted into the endoplasmic reticulum membrane via the **signal recognition particle (SRP)** and the **translocon (Sec61 complex)**. The topology (orientation) of a transmembrane protein is determined by:

- **Signal sequences and stop-transfer sequences**: Hydrophobic signal sequences initiate insertion; stop-transfer sequences halt translocation, anchoring the protein in the membrane.
- **Positive-inside rule**: Cytoplasmic loops are typically enriched in positively charged residues (Lys, Arg) relative to extracellular/luminal loops, which helps determine and predict orientation.

Peripheral proteins, by contrast, are typically synthesized as soluble cytosolic proteins and recruited to the membrane post-translationally, often in response to signaling events (e.g., Ca²⁺ influx triggering C2 domain-mediated membrane binding).

### Functional Categories Across Both Classes

| Function | Integral Protein Examples | Peripheral Protein Examples |
| --- | --- | --- |
| Transport | Ion channels, aquaporins, GLUT transporters | — |
| Receptors | GPCRs, receptor tyrosine kinases | G proteins (partially peripheral) |
| Enzymes | ATP synthase (F0 component), cytochrome oxidase | Protein kinase C, phospholipase C |
| Cell adhesion | Cadherins, integrins | Catenins (link cadherins to cytoskeleton) |
| Structural | Band 3 (anion exchanger) | Spectrin, ankyrin |

### Extraction and Experimental Identification

- **Integral proteins**: Require detergents (e.g., Triton X-100, SDS, digitonin) or organic solvents to disrupt the hydrophobic interactions anchoring them in the bilayer; once solubilized, they typically require detergent micelles or reconstitution into liposomes/nanodiscs to maintain native folding for functional/structural study.
- **Peripheral proteins**: Removed from membranes using mild treatments such as high ionic strength buffers (disrupting electrostatic interactions), alkaline pH (pH 11, e.g., carbonate extraction—commonly used experimentally to strip peripheral and loosely-associated proteins from membrane vesicles), or chelating agents like EDTA (removing Ca²⁺ required for C2 domain binding).

**Key Points**

- The carbonate extraction technique (pH 11 treatment) is a standard biochemical method to operationally distinguish integral membrane proteins (which remain membrane-associated) from peripheral and lumenal proteins (which are released).
- Detergent choice affects downstream applications: mild detergents (digitonin, DDM) tend to preserve protein-protein interactions and native folding, while harsh detergents (SDS) fully denature proteins for applications like SDS-PAGE.

### Clinical and Physiological Relevance

- **Cystic fibrosis**: Caused by mutations in CFTR, a multi-pass integral membrane chloride channel; the common ΔF508 mutation causes misfolding and failure of ER quality control machinery to properly traffic the protein to the plasma membrane.
- **Hereditary spherocytosis**: Results from defects in peripheral membrane skeletal proteins (spectrin, ankyrin, Band 4.1) or their integral protein partners (Band 3), compromising red blood cell membrane stability and leading to spherical, fragile erythrocytes.
- **Familial hypercholesterolemia**: Involves defects in the LDL receptor, an integral membrane protein, affecting its trafficking or ligand-binding capacity.

**Conclusion**

The distinction between integral and peripheral membrane proteins reflects fundamentally different modes of membrane association—hydrophobic embedding versus surface-level, reversible binding—that underlie their distinct biological roles. Integral proteins, whether transmembrane or lipid-anchored, mediate transport, signal reception, and structural spanning of the bilayer, while peripheral proteins provide enzymatic, structural, and regulatory functions at the membrane interface. Together, these two classes cooperate extensively, as exemplified by cytoskeletal-membrane linkages and receptor-effector signaling complexes, to establish the full functional repertoire of biological membranes.

**Related Topics**

- Fluid mosaic model and membrane fluidity determinants
- Signal recognition particle (SRP) pathway and co-translational protein insertion
- G protein-coupled receptor (GPCR) signaling mechanisms
- Erythrocyte membrane skeleton (spectrin-ankyrin-Band 3 network)
- Post-translational lipid modifications (prenylation, palmitoylation, myristoylation)
- Membrane protein purification techniques (detergent solubilization, nanodiscs)
- Positive-inside rule and membrane protein topology prediction
- Cystic fibrosis and CFTR channel structure-function relationships
- Porins and β-barrel membrane protein architecture in bacteria and mitochondria
- Vesicular trafficking and coat protein complexes (clathrin, COPI, COPII)