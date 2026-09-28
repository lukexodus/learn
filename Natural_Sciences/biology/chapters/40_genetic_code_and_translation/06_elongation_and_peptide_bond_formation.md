## Elongation and Peptide Bond Formation


### Overview

Elongation is the cyclical, iterative phase of translation during which the ribosome adds amino acids one at a time to the growing polypeptide chain, reading the mRNA codon by codon in the 5'→3' direction. Each cycle consists of three core steps — aminoacyl-tRNA delivery and decoding, peptide bond formation, and translocation — repeated for every codon in the reading frame until a stop codon is reached. This phase is where the majority of the energetic cost and the majority of the time of protein synthesis is spent, and where the ribosome's decoding fidelity is most stringently tested.

### The Three-Step Elongation Cycle

**Key Points**

- **Step 1 — Decoding**: Aminoacyl-tRNA delivery to the A site and codon-anticodon proofreading
- **Step 2 — Peptide bond formation**: Peptidyl transfer catalyzed by the peptidyl transferase center (PTC)
- **Step 3 — Translocation**: Ribosome movement by one codon, with tRNA site shifts (A→P, P→E)

```mermaid
flowchart TD
    A[Empty A site, mRNA codon exposed] --> B[Aminoacyl-tRNA-EF-Tu/eEF1A-GTP<br/>ternary complex enters A site]
    B --> C[Codon-anticodon pairing checked<br/>at decoding center]
    C --> D[GTP hydrolysis by EF-Tu/eEF1A]
    D --> E[Correct tRNA accommodates<br/>into A site]
    E --> F[Peptidyl transfer:<br/>peptide bond formed at PTC]
    F --> G[Translocation:<br/>EF-G/eEF2-GTP hydrolysis]
    G --> H[A→P, P→E tRNA movement;<br/>ribosome advances one codon]
    H --> A
```

### Step 1: Aminoacyl-tRNA Delivery and Decoding

Aminoacyl-tRNAs do not enter the ribosome alone. They are delivered as a **ternary complex** with an elongation factor bound to GTP:

$$\text{Aminoacyl-tRNA} + \text{EF-Tu(or eEF1A)} \cdot \text{GTP} \rightarrow \text{Ternary Complex}$$

#### Codon-Anticodon Proofreading (Two-Step Fidelity Check)

1. **Initial selection**: The ternary complex samples the A site; the decoding center of the small subunit (using conserved 16S/18S rRNA bases, e.g., A1492/A1493 in bacteria) monitors Watson-Crick geometry of the codon-anticodon minor groove
2. **GTPase activation**: Correct pairing triggers a conformational change that activates GTP hydrolysis by EF-Tu/eEF1A
3. **Proofreading (kinetic proofreading)**: After GTP hydrolysis, EF-Tu-GDP dissociates, and the aminoacyl-tRNA must still be correctly accommodated into the A site before peptidyl transfer proceeds — providing a second, independent fidelity checkpoint. Incorrectly paired tRNAs are more likely to dissociate during this delay than to be accommodated

**[Inference]** This two-step kinetic proofreading mechanism, first formalized theoretically by Hopfield and Ninio, is broadly credited with elevating translational accuracy well beyond what simple thermodynamic codon-anticodon binding differences alone could achieve, though the precise quantitative contribution of each individual checkpoint can differ somewhat depending on the specific near-cognate tRNA and codon pair examined.

### Step 2: Peptide Bond Formation (Peptidyl Transfer)

Once the correct aminoacyl-tRNA is accommodated in the A site, the **peptidyl transferase center (PTC)**, composed entirely of ribosomal RNA (23S/28S rRNA), catalyzes peptide bond formation.

#### Mechanism

The α-amino group of the A-site aminoacyl-tRNA performs a nucleophilic attack on the carbonyl carbon of the ester bond linking the P-site peptidyl-tRNA to its growing chain:

$$\text{Peptidyl-tRNA (P site)} + \text{Aminoacyl-tRNA (A site)} \rightarrow \text{Peptidyl-tRNA (A site, chain +1)} + \text{Deacylated tRNA (P site)}$$

- This reaction proceeds without net ATP or GTP consumption at the chemical step itself — the energy for peptide bond formation was already invested during the earlier aminoacylation reaction (ATP-dependent tRNA charging)
- The PTC catalyzes primarily through **substrate positioning, entropic effects, and proper orientation** of reactive groups, rather than through direct acid-base catalysis contributed by ribosomal functional groups — a mechanism referred to as an "entropic catalyst" model
- After peptide bond formation, the growing polypeptide chain is now attached to the **A-site tRNA**, while the **P-site tRNA is deacylated** (no longer attached to any amino acid or peptide)

**Example**

For a dipeptide formation step (residues 2 and 3 of a growing chain):

$$\text{Peptidyl}_{1-2}\text{-tRNA}^{(P)} + \text{AA}_3\text{-tRNA}^{(A)} \xrightarrow{\text{PTC}} \text{Peptidyl}_{1-3}\text{-tRNA}^{(A)} + \text{tRNA}^{(P), \text{deacylated}}$$

### Step 3: Translocation

Following peptide bond formation, the ribosome must move exactly one codon (3 nucleotides) along the mRNA to expose the next codon in the A site, while simultaneously shifting the two tRNAs.

- **EF-G** (bacteria) / **eEF2** (eukaryotes), a GTPase, binds the ribosome and catalyzes translocation
- GTP hydrolysis by EF-G/eEF2 drives a large-scale conformational change, including **ratcheting** (rotation of the small subunit relative to the large subunit) and **head swiveling** of the small subunit
- Net result of translocation:
  - The peptidyl-tRNA moves from the **A site to the P site**
  - The deacylated tRNA moves from the **P site to the E site**
  - The mRNA advances by exactly one codon
  - The A site is now empty and positioned over the next codon, ready for the next ternary complex

```mermaid
flowchart LR
    A["Pre-translocation:<br/>A site = peptidyl-tRNA<br/>P site = deacylated tRNA"] --> B[EF-G/eEF2-GTP binds]
    B --> C[GTP hydrolysis drives<br/>ratcheting + head swivel]
    C --> D["Post-translocation:<br/>P site = peptidyl-tRNA<br/>E site = deacylated tRNA<br/>A site = empty"]
    D --> E[Deacylated tRNA released<br/>from E site]
```

### Elongation Factor Comparison: Prokaryotic vs. Eukaryotic

| Function | Bacterial Factor | Eukaryotic Factor |
| --- | --- | --- |
| Aminoacyl-tRNA delivery (GTPase) | EF-Tu | eEF1A |
| EF-Tu/eEF1A-GDP recycling (GEF) | EF-Ts | eEF1B |
| Translocation (GTPase) | EF-G | eEF2 |

### Recycling of EF-Tu (Bacterial Example)

After GTP hydrolysis and dissociation from the ribosome, EF-Tu-GDP has very low affinity for a new aminoacyl-tRNA and must be recharged:

$$\text{EF-Tu-GDP} \xrightarrow{\text{EF-Ts (GEF)}} \text{EF-Tu-GTP} \xrightarrow{\text{+ aminoacyl-tRNA}} \text{New ternary complex}$$

This GDP/GTP exchange cycle for translational GTPases parallels the general regulatory logic seen in other GTPase systems (e.g., Ras superfamily), where a guanine nucleotide exchange factor (GEF) is required to reactivate the GDP-bound form.

### Energetic Cost of Elongation

Each amino acid addition cycle consumes a substantial energetic investment:

| Step | Energy Consumed |
| --- | --- |
| Amino acid activation (aminoacylation) | 2 ATP-equivalents (ATP → AMP + 2 Pi) |
| Aminoacyl-tRNA delivery (EF-Tu/eEF1A) | 1 GTP |
| Translocation (EF-G/eEF2) | 1 GTP |
| **Total per peptide bond** | **~4 high-energy phosphate bonds** |

**[Inference]** This total energetic accounting is standard across most textbook treatments of translation, though exact ATP-equivalent costs can be presented slightly differently depending on whether pyrophosphate hydrolysis during aminoacylation is counted as one or two additional high-energy bond equivalents.

### Elongation Speed and Fidelity Trade-off

- Bacterial ribosomes typically elongate at rates on the order of **15–20 amino acids per second**; eukaryotic cytoplasmic ribosomes are generally slower, often in the range of **3–8 amino acids per second**, though rates vary by organism, gene, and physiological conditions
- Overall translational error rates are typically maintained around **1 misincorporation per 10,000 codons**, reflecting the combined stringency of initial selection and proofreading steps
- Codon usage and cognate tRNA abundance influence local elongation rate: rare codons matched to low-abundance tRNAs tend to slow local elongation, which can influence co-translational protein folding kinetics

### Antibiotics Targeting the Elongation Cycle

| Antibiotic | Step Targeted | Mechanism |
| --- | --- | --- |
| Tetracycline | Decoding | Blocks aminoacyl-tRNA binding to A site |
| Puromycin | Peptidyl transfer | Structural analog of aminoacyl-tRNA; causes premature chain termination |
| Chloramphenicol | Peptidyl transfer | Inhibits PTC catalytic activity |
| Fusidic acid | Translocation | Locks EF-G on the ribosome after GTP hydrolysis, preventing recycling |
| Cycloheximide | Translocation (eukaryotic) | Blocks eEF2-mediated translocation |

### Related Topics

- Ribosome structure: decoding center and peptidyl transferase center architecture
- Translation termination and stop codon recognition by release factors
- Co-translational protein folding and chaperone recruitment
- Codon usage bias and its effect on elongation kinetics
- Ribosome stalling, collision sensing, and quality control pathways
- Kinetic proofreading theory in molecular fidelity systems
- Antibiotic resistance mechanisms targeting the elongation cycle