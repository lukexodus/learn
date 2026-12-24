## Receptor Tyrosine Kinases


### Overview

Receptor tyrosine kinases (RTKs) are a class of single-pass transmembrane cell surface receptors that possess intrinsic enzymatic activity, catalyzing the transfer of phosphate groups from ATP onto tyrosine residues of substrate proteins. They mediate cellular responses to growth factors, cytokines, and hormones, controlling fundamental processes including proliferation, differentiation, survival, and metabolism.

### Structural Architecture

**Key Points**

- Extracellular ligand-binding domain, structurally variable across RTK subfamilies (immunoglobulin-like domains, cysteine-rich regions, leucine-rich repeats, depending on family).
- Single transmembrane alpha-helix.
- Intracellular region containing the tyrosine kinase catalytic domain, flanked by juxtamembrane and C-terminal regulatory regions bearing multiple tyrosine residues subject to autophosphorylation.

**Major RTK Subfamilies**

| Family | Representative Members | Key Ligands |
| --- | --- | --- |
| EGFR family (ErbB) | EGFR (HER1), HER2, HER3, HER4 | EGF, TGF-alpha, neuregulins |
| Insulin receptor family | Insulin receptor, IGF-1 receptor | Insulin, IGF-1 |
| PDGFR family | PDGFR-alpha/beta, KIT, CSF1R | PDGF, stem cell factor |
| FGFR family | FGFR1–4 | Fibroblast growth factors |
| VEGFR family | VEGFR1–3 | VEGF-A, VEGF-C |
| Trk family | TrkA, TrkB, TrkC | NGF, BDNF, NT-3 |

### Activation Mechanism: Dimerization and Trans-Autophosphorylation

**Key Points**

- Most RTKs exist as monomers in the unliganded state (the insulin receptor family is a notable exception, existing as a pre-formed covalent dimer).
- Ligand binding induces or stabilizes receptor **dimerization** — either ligand-mediated (the growth factor itself bridges two receptor monomers, e.g., PDGF) or receptor-mediated (ligand binding induces a conformational change favoring receptor-receptor contact, e.g., EGFR).
- Dimerization juxtaposes the two intracellular kinase domains, enabling each to phosphorylate tyrosine residues on its partner — **trans-autophosphorylation** — rather than self-phosphorylation (autocatalysis in cis).
- Phosphorylated tyrosines serve two functions: (1) activation-loop phosphorylation increases intrinsic catalytic activity, and (2) phosphotyrosines outside the kinase domain create docking sites for downstream signaling proteins.

### Diagram: RTK Dimerization and Trans-Autophosphorylation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle">RTK Dimerization and Trans-Autophosphorylation (svg_diagram)</text>

<rect x="50" y="140" width="600" height="20" fill="#fdf3d8" stroke="#999" stroke-dasharray="4,2" />


<text x="150" y="60" font-size="12" font-weight="bold" text-anchor="middle">Unliganded (inactive)</text>

<rect x="140" y="70" width="20" height="70" rx="8" fill="`#a8d8ff`" stroke="black" />

<rect x="130" y="160" width="40" height="50" rx="6" fill="`#ffe0cc`" stroke="black" />

<text x="150" y="190" font-size="8" text-anchor="middle">Kinase</text>


<path d="M 220 175 Q 260 175 300 175" stroke="black" fill="none" marker-end="url(#arrowRTK)" />
<text x="260" y="160" font-size="10" text-anchor="middle">Ligand binds</text>
<text x="500" y="60" font-size="12" font-weight="bold" text-anchor="middle">Ligand-induced dimer (active)</text>

<ellipse cx="500" cy="90" rx="30" ry="15" fill="`#c9a8ff`" stroke="black" />

<text x="500" y="94" font-size="9" text-anchor="middle">Ligand</text>

<rect x="460" y="105" width="20" height="35" rx="6" fill="`#a8d8ff`" stroke="black" />

<rect x="520" y="105" width="20" height="35" rx="6" fill="`#a8d8ff`" stroke="black" />

<rect x="445" y="160" width="40" height="50" rx="6" fill="`#ffe0cc`" stroke="black" />

<text x="465" y="190" font-size="8" text-anchor="middle">Kinase</text>

<rect x="515" y="160" width="40" height="50" rx="6" fill="`#ffe0cc`" stroke="black" />

<text x="535" y="190" font-size="8" text-anchor="middle">Kinase</text>

<path d="M 485 175 L 513 175" stroke="black" stroke-width="2" marker-end="url(#arrowRTK)" marker-start="url(#arrowRTK)" />

<text x="500" y="230" font-size="9" text-anchor="middle">Trans-autophosphorylation</text>

<circle cx="465" cy="215" r="4" fill="red" />
<text x="465" y="228" font-size="7" text-anchor="middle">P</text>
<circle cx="535" cy="215" r="4" fill="red" />
<text x="535" y="228" font-size="7" text-anchor="middle">P</text>


<text x="500" y="260" font-size="9" text-anchor="middle">Phosphotyrosines recruit SH2/PTB-domain proteins</text>

<rect x="440" y="270" width="50" height="20" rx="4" fill="`#ffb3b3`" stroke="black" />

<text x="465" y="284" font-size="8" text-anchor="middle">GRB2</text>

<rect x="510" y="270" width="50" height="20" rx="4" fill="`#ffb3b3`" stroke="black" />

<text x="535" y="284" font-size="8" text-anchor="middle">PI3K</text>

<text x="350" y="350" font-size="10" text-anchor="middle" fill="gray">Kinase domains phosphorylate each other's tyrosines in trans upon dimer formation</text>

</svg>

### Downstream Signaling: SH2/PTB Domain Recruitment

Phosphotyrosine residues on activated RTKs are recognized by proteins containing **SH2 (Src homology 2)** or **PTB (phosphotyrosine-binding)** domains, which bind phosphotyrosine in a sequence-context-dependent manner. This recruitment nucleates several major downstream cascades:

**RAS-MAPK Pathway**

1. Adaptor protein **GRB2** (SH2 domain) binds a phosphotyrosine on the activated RTK.
2. GRB2's SH3 domains recruit **SOS**, a guanine nucleotide exchange factor (GEF).
3. SOS catalyzes GDP-to-GTP exchange on **RAS**, activating it.
4. RAS-GTP recruits and activates **RAF** (a MAP kinase kinase kinase).
5. RAF phosphorylates and activates **MEK** (MAP kinase kinase).
6. MEK phosphorylates and activates **ERK** (MAP kinase).
7. ERK translocates to the nucleus, phosphorylating transcription factors (e.g., Elk-1) that drive expression of genes controlling cell cycle progression.

**PI3K-AKT Pathway**

1. **PI3K** (phosphoinositide 3-kinase) is recruited to phosphotyrosines directly or via adaptor proteins.
2. PI3K phosphorylates PIP2 to generate **PIP3**.
3. PIP3 recruits PH-domain-containing proteins, including **AKT (PKB)** and **PDK1**, to the membrane.
4. PDK1 phosphorylates and activates AKT.
5. AKT phosphorylates numerous substrates promoting cell survival (inhibiting pro-apoptotic BAD), growth (activating mTOR), and metabolism (e.g., promoting GLUT4 translocation downstream of insulin receptor signaling).
6. The lipid phosphatase **PTEN** dephosphorylates PIP3 back to PIP2, acting as a critical negative regulator and tumor suppressor of this pathway.

**PLC-gamma Pathway**

RTK-recruited and activated PLCγ hydrolyzes PIP2 into IP3 and DAG, feeding into the same calcium/PKC signaling branch used by Gαq-coupled GPCRs.

### Mermaid Diagram: RTK Downstream Pathway Branching

```mermaid
flowchart TD
    A["Activated RTK (phosphotyrosines)"] --> B["GRB2-SOS"]
    B --> C["RAS-GTP"]
    C --> D["RAF"]
    D --> E["MEK"]
    E --> F["ERK"]
    F --> G["Transcription factor activation: proliferation genes"]

    A --> H["PI3K"]
    H --> I["PIP3 generation"]
    I --> J["AKT activation via PDK1"]
    J --> K["Cell survival / growth / metabolism"]
    PTEN["PTEN phosphatase"] -.->|"reverses"| I

    A --> L["PLC-gamma"]
    L --> M["IP3 and DAG"]
    M --> N["Calcium release / PKC activation"]
```

### Signal Termination

**Key Points**

- **Receptor internalization**: activated RTKs are ubiquitinated (notably via the E3 ligase Cbl) and internalized via clathrin-mediated endocytosis, terminating surface signaling and routing receptors toward lysosomal degradation or recycling.
- **Protein tyrosine phosphatases (PTPs)**: dephosphorylate RTK phosphotyrosines and downstream substrates, directly reversing kinase activity.
- **Negative feedback loops**: ERK-mediated phosphorylation of upstream components (e.g., SOS) can dampen further RAS activation.

### Comparison: RTK vs. GPCR Signaling

| Feature | RTK | GPCR |
| --- | --- | --- |
| Transmembrane passes | 1 | 7 |
| Catalytic activity | Intrinsic (kinase domain) | None (couples to separate G protein) |
| Primary activation mechanism | Ligand-induced dimerization | Conformational change, GEF activity toward Gα |
| Typical downstream effectors | RAS-MAPK, PI3K-AKT, PLC-gamma | Adenylyl cyclase, PLC-beta, ion channels |
| Common ligand types | Growth factors, insulin | Hormones, neurotransmitters, sensory stimuli |

### Clinical and Disease Relevance

- **Oncogenic RTK dysregulation**: gain-of-function mutations, gene amplification, or overexpression of RTKs (e.g., HER2 amplification in a subset of breast cancers, EGFR mutations in non-small cell lung cancer) drive constitutive downstream signaling and uncontrolled proliferation.
- **Targeted therapeutics**: monoclonal antibodies (e.g., trastuzumab targeting HER2, cetuximab targeting EGFR) and small-molecule tyrosine kinase inhibitors (e.g., gefitinib, imatinib targeting BCR-ABL/KIT) are designed to block RTK activity in cancer treatment.
- **Insulin resistance**: impaired insulin receptor signaling (including defects at the receptor, IRS adaptor, or PI3K-AKT axis level) is a central feature of type 2 diabetes pathophysiology. [Inference: insulin resistance is multifactorial, involving contributions beyond RTK signaling defects alone, such as inflammatory and lipid-mediated mechanisms]

**Related Topics**

- RAS-MAPK pathway regulation and oncogenic RAS mutations
- PI3K-AKT-mTOR pathway and its role in cell growth control
- Insulin signaling and glucose homeostasis
- Receptor endocytosis and ubiquitin-mediated degradation
- Tyrosine kinase inhibitors in targeted cancer therapy