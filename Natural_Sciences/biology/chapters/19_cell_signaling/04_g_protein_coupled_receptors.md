## G Protein Coupled Receptors


### Overview

G protein-coupled receptors (GPCRs) constitute the largest family of cell surface receptors in the human genome, comprising an estimated 800+ genes. They mediate cellular responses to an enormous diversity of extracellular stimuli — hormones, neurotransmitters, photons, odorants, and metabolites — by coupling ligand binding to intracellular heterotrimeric G protein activation, making them the target of a substantial fraction of clinically prescribed pharmaceuticals.

### Structural Architecture

**Key Points**

- All GPCRs share a conserved architecture: a single polypeptide chain traversing the plasma membrane **seven times** as alpha-helices, hence the alternative name **seven-transmembrane (7TM) receptors**.
- Extracellular N-terminus (often glycosylated, may contribute to ligand binding depending on class).
- Intracellular C-terminus (site of phosphorylation for desensitization and beta-arrestin recruitment).
- Three extracellular loops (ECL1–3) and three intracellular loops (ICL1–3) connecting the transmembrane helices.
- The third intracellular loop (ICL3) and C-terminal tail are primary determinants of G protein coupling specificity.

### GPCR Classification (GRAFS System)

| Class | Family Name | Representative Examples |
| --- | --- | --- |
| Class A | Rhodopsin-like | Beta-adrenergic receptors, rhodopsin, dopamine receptors, most olfactory receptors |
| Class B | Secretin receptor family | Glucagon receptor, PTH receptor, calcitonin receptor |
| Class C | Glutamate receptor family | Metabotropic glutamate receptors, GABA-B receptor, calcium-sensing receptor |
| Class F | Frizzled/Taste2 | Frizzled receptors (Wnt signaling), taste receptors |

Class A (rhodopsin-like) is by far the largest and most extensively studied class, characterized by a relatively short extracellular N-terminus and ligand binding typically within the transmembrane helical bundle.

### Diagram: GPCR Seven-Transmembrane Topology (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" font-family="sans-serif">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle">GPCR Seven-Transmembrane Topology (svg_diagram)</text>

<rect x="50" y="150" width="600" height="90" fill="#fdf3d8" stroke="none" />
<line x1="50" y1="150" x2="650" y2="150" stroke="#999" stroke-width="1" stroke-dasharray="4,2" />
<line x1="50" y1="240" x2="650" y2="240" stroke="#999" stroke-width="1" stroke-dasharray="4,2" />
<text x="660" y="155" font-size="9">Extracellular</text>
<text x="660" y="245" font-size="9">Intracellular</text>

<g>
<rect x="90" y="150" width="24" height="90" rx="10" fill="#a8d8ff" stroke="black" />
<text x="102" y="200" font-size="10" text-anchor="middle">1</text>
<rect x="160" y="150" width="24" height="90" rx="10" fill="#a8d8ff" stroke="black" />
<text x="172" y="200" font-size="10" text-anchor="middle">2</text>
<rect x="230" y="150" width="24" height="90" rx="10" fill="#a8d8ff" stroke="black" />
<text x="242" y="200" font-size="10" text-anchor="middle">3</text>
<rect x="300" y="150" width="24" height="90" rx="10" fill="#a8d8ff" stroke="black" />
<text x="312" y="200" font-size="10" text-anchor="middle">4</text>
<rect x="370" y="150" width="24" height="90" rx="10" fill="#a8d8ff" stroke="black" />
<text x="382" y="200" font-size="10" text-anchor="middle">5</text>
<rect x="440" y="150" width="24" height="90" rx="10" fill="#a8d8ff" stroke="black" />
<text x="452" y="200" font-size="10" text-anchor="middle">6</text>
<rect x="510" y="150" width="24" height="90" rx="10" fill="#a8d8ff" stroke="black" />
<text x="522" y="200" font-size="10" text-anchor="middle">7</text>
</g>

<path d="M 102 150 Q 80 110 70 90" stroke="black" fill="none" stroke-width="1.5" />
<text x="55" y="80" font-size="10">N-term</text>

<path d="M 114 150 Q 137 120 160 150" stroke="black" fill="none" stroke-width="1.5" />
<path d="M 184 240 Q 207 270 230 240" stroke="black" fill="none" stroke-width="1.5" />
<path d="M 254 150 Q 277 120 300 150" stroke="black" fill="none" stroke-width="1.5" />
<path d="M 324 240 Q 347 270 370 240" stroke="black" fill="none" stroke-width="1.5" />
<path d="M 394 150 Q 417 120 440 150" stroke="black" fill="none" stroke-width="1.5" />
<path d="M 464 240 Q 487 270 510 240" stroke="black" fill="none" stroke-width="1.5" />

<path d="M 522 240 Q 550 280 570 300" stroke="black" fill="none" stroke-width="1.5" />
<text x="575" y="315" font-size="10">C-term (ICL3-adjacent: G protein coupling)</text>

<ellipse cx="300" cy="320" rx="30" ry="18" fill="#c9a8ff" stroke="black" />
<text x="300" y="324" font-size="9" text-anchor="middle">Galpha</text>
<ellipse cx="350" cy="330" rx="20" ry="14" fill="#ffcf99" stroke="black" />
<text x="350" y="334" font-size="8" text-anchor="middle">Gbeta</text>
<ellipse cx="380" cy="345" rx="15" ry="10" fill="#ffb3b3" stroke="black" />
<text x="380" y="348" font-size="7" text-anchor="middle">Ggamma</text>

<text x="350" y="385" font-size="10" text-anchor="middle" fill="gray">Helices 3 and 6 movement upon activation opens intracellular G protein binding cavity</text>

</svg>

### The G Protein Activation Cycle

Heterotrimeric G proteins consist of three subunits: **Gα**, **Gβ**, and **Gγ** (the latter two form a stable, functionally inseparable Gβγ dimer).

**Activation sequence:**

1. Ligand binds the extracellular/transmembrane pocket of the GPCR, inducing a conformational change (notably, outward movement of TM helix 6).
2. The activated receptor acts as a **guanine nucleotide exchange factor (GEF)**, catalyzing GDP release from Gα and GTP binding.
3. GTP-bound Gα dissociates from Gβγ (or undergoes a significant conformational rearrangement, depending on model).
4. Both Gα-GTP and free Gβγ independently regulate downstream effector proteins.
5. Intrinsic GTPase activity of Gα hydrolyzes GTP to GDP (accelerated by RGS proteins — Regulators of G protein Signaling), terminating the signal and allowing heterotrimer reassembly.

### Mermaid Diagram: G Protein Activation Cycle

```mermaid
flowchart TD
    A["Ligand binds GPCR"] --> B["Receptor conformational change"]
    B --> C["GPCR acts as GEF on Galpha-GDP"]
    C --> D["GDP released, GTP binds Galpha"]
    D --> E["Galpha-GTP dissociates from Gbeta-gamma"]
    E --> F["Galpha-GTP regulates effector (e.g., adenylyl cyclase, PLC)"]
    E --> G["Gbeta-gamma regulates effector (e.g., ion channels, PI3K)"]
    F --> H["Intrinsic GTPase hydrolyzes GTP to GDP"]
    H --> I["Heterotrimer reassembles: signal terminated"]
    RGS["RGS proteins"] -.->|"accelerate GTP hydrolysis"| H
```

### Gα Subunit Families and Downstream Signaling

| Gα Family | Effector | Second Messenger Change | Example Receptor |
| --- | --- | --- | --- |
| Gαs | Adenylyl cyclase (stimulates) | cAMP ↑ | β-adrenergic receptor |
| Gαi/o | Adenylyl cyclase (inhibits) | cAMP ↓ | α2-adrenergic receptor, opioid receptors |
| Gαq/11 | Phospholipase C-β (PLCβ) | IP3 and DAG ↑ | α1-adrenergic receptor, M1 muscarinic receptor |
| Gα12/13 | RhoGEF | RhoA activation | Thromboxane A2 receptor |

### Downstream Second Messenger Cascades

**Gαs/Gαi pathway (cAMP)**

$$ATP \xrightarrow{\text{adenylyl cyclase}} cAMP + PP_i$$

cAMP activates **protein kinase A (PKA)**, which phosphorylates target proteins including CREB (transcription factor), ion channels, and metabolic enzymes (e.g., activating glycogen phosphorylase, inhibiting glycogen synthase).

**Gαq pathway (phosphoinositide signaling)**

PLCβ hydrolyzes phosphatidylinositol-4,5-bisphosphate (PIP2) into two second messengers:

$$PIP_2 \xrightarrow{\text{PLC}\beta} IP_3 + DAG$$

- **IP3** diffuses through the cytosol and binds IP3 receptors on the endoplasmic reticulum, triggering Ca²⁺ release.
- **DAG** remains membrane-associated and, together with elevated Ca²⁺, activates **protein kinase C (PKC)**.

### Receptor Desensitization and Downregulation

**Key Points**

- **GPCR kinases (GRKs)** phosphorylate activated (agonist-bound) receptors on intracellular serine/threonine residues, distinct from second-messenger-dependent kinase (PKA/PKC) phosphorylation which can act on both active and inactive receptors.
- Phosphorylated receptors recruit **β-arrestin**, which sterically blocks further G protein coupling (desensitization) and targets the receptor for clathrin-mediated endocytosis.
- Internalized receptors may be dephosphorylated and recycled to the membrane (resensitization) or trafficked to lysosomes for degradation (downregulation).
- β-arrestin also functions as a signaling scaffold independent of G proteins, activating pathways such as ERK1/2 MAP kinase — a phenomenon underlying the concept of **biased agonism**, where different ligands at the same receptor preferentially activate G protein- versus β-arrestin-mediated pathways.

### Pharmacological Relevance

**Example**

GPCRs are estimated to be the target of a substantial proportion of currently marketed pharmaceutical drugs, spanning beta-blockers (β-adrenergic antagonists for hypertension), antihistamines (H1 receptor antagonists), opioid analgesics (μ-opioid receptor agonists), and antipsychotics (dopamine D2 receptor antagonists). [Inference: the specific percentage figure commonly cited for GPCR-targeted drugs varies across sources depending on methodology and database used, so a precise number is avoided here]

**Ligand efficacy spectrum:**

- **Full agonist**: maximal receptor activation.
- **Partial agonist**: submaximal activation even at saturating concentration.
- **Antagonist**: blocks ligand binding without activating the receptor.
- **Inverse agonist**: reduces receptor activity below basal (constitutive) levels.
- **Allosteric modulator**: binds a site distinct from the orthosteric (primary) ligand-binding pocket, modulating receptor response.

### Sensory GPCR Examples

- **Rhodopsin**: photon absorption isomerizes 11-cis-retinal to all-trans-retinal, triggering conformational activation — the visual phototransduction cascade's initiating event.
- **Olfactory receptors**: the largest single GPCR gene family, each olfactory sensory neuron typically expressing one receptor type, enabling combinatorial odor discrimination.
- **Taste receptors**: Class C (umami, sweet — T1R family) and Class F/Taste2 (bitter — T2R family) GPCRs.

**Related Topics**

- cAMP/PKA signaling and CREB-mediated transcription
- Phosphoinositide signaling and calcium release from the ER
- Receptor tyrosine kinase signaling (contrast with GPCR mechanisms)
- Biased agonism and structure-based GPCR drug design
- Visual phototransduction cascade