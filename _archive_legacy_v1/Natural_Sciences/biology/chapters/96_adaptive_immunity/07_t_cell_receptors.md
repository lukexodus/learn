## T Cell Receptors

### Overview

The **T cell receptor (TCR)** is the antigen-specific recognition molecule expressed on the surface of T lymphocytes, responsible for detecting peptide fragments displayed on **major histocompatibility complex (MHC)** molecules. Unlike the B cell receptor, which can bind native antigen directly, the TCR is fundamentally restricted to recognizing processed peptide bound within an MHC groove — a property termed **MHC restriction** — making TCR recognition inherently a dual-recognition event involving both the peptide and the presenting MHC molecule simultaneously.

### Structural Classes of TCR

T cells express one of two structurally distinct TCR types, defined by their constituent chains:

**αβ TCR**

The majority (typically >90-95%) of peripheral T cells express a heterodimeric receptor composed of one **α chain** and one **β chain**, each anchored in the membrane and linked by a disulfide bond. αβ T cells constitute the conventional CD4+ helper and CD8+ cytotoxic T cell populations responsible for classical MHC-restricted adaptive immune responses.

**γδ TCR**

A smaller, functionally distinct T cell population expresses a heterodimeric receptor composed of **γ** and **δ** chains. γδ T cells:

- Are enriched at epithelial and mucosal surfaces (e.g., intraepithelial lymphocytes of the gut)
- Often recognize antigen in a manner less strictly dependent on conventional peptide-MHC presentation, including some non-classical MHC-like molecules and non-peptide antigens (e.g., phosphoantigens, in certain subsets)
- Bridge innate and adaptive immune functions, exhibiting some pattern-recognition-like antigen detection alongside somatically rearranged receptor diversity
- Represent a comparatively minor fraction of total peripheral T cells under normal circumstances, though tissue distribution varies substantially by anatomical site

### TCR Structural Architecture

Each TCR chain (α, β, γ, or δ) is a transmembrane glycoprotein consisting of:

- **Variable (V) domain**: Contains three hypervariable **complementarity-determining regions (CDR1, CDR2, CDR3)**, analogous in concept to immunoglobulin CDRs, forming the actual antigen (peptide-MHC) contact surface. CDR3, generated at the V(D)J or V(D)J-equivalent junction, shows the greatest diversity and typically contacts the presented peptide most directly, while CDR1 and CDR2 (encoded within germline V gene segments) predominantly contact the MHC molecule itself.
- **Constant (C) domain**: A single constant region per chain, contributing to overall receptor structure and membrane anchoring.
- **Transmembrane region**: Contains charged residues that mediate non-covalent association with the CD3 signaling complex (see below).
- **Short cytoplasmic tail**: The TCR chains themselves have minimal intracellular signaling capacity, necessitating association with dedicated signaling partners.

Unlike immunoglobulins, the TCR does not exist in a secreted form — it functions exclusively as a membrane-bound receptor.

```mermaid
flowchart TD
    A["alphabeta TCR (majority of T cells)"] --> B[Alpha Chain]
    A --> C[Beta Chain]
    B --> D["Variable Domain (CDR1, CDR2, CDR3)"]
    C --> E["Variable Domain (CDR1, CDR2, CDR3)"]
    B --> F[Constant Domain]
    C --> G[Constant Domain]
    D --> H[Peptide-MHC Contact Surface]
    E --> H
```

### The CD3 Complex: TCR Signal Transduction

Because the TCR α/β (or γ/δ) chains have minimal intrinsic signaling capability, antigen recognition is transduced into intracellular activation signals by an associated multiprotein complex, the **CD3 complex**, comprising:

- **CD3γε and CD3δε heterodimers**
- **CD3ζ (zeta) homodimer**

Each of these chains contains one or more **immunoreceptor tyrosine-based activation motifs (ITAMs)** in their cytoplasmic tails (the ζ chain alone contains three). Upon TCR engagement with peptide-MHC, these ITAMs become phosphorylated by Src-family kinases (notably **Lck**), recruiting and activating the kinase **ZAP-70**, which initiates a downstream signaling cascade (involving adaptor proteins, PLCγ1, and downstream pathways including calcium flux, RAS-MAPK, and NF-κB activation) ultimately driving T cell activation, proliferation, and effector differentiation.

$$\text{TCR-peptide-MHC engagement} \rightarrow \text{CD3 ITAM phosphorylation (Lck)} \rightarrow \text{ZAP-70 recruitment} \rightarrow \text{Downstream signaling cascade}$$

```mermaid
flowchart LR
    A["TCR alphabeta"] --- B[CD3 Complex]
    B --> C[CD3-gamma-epsilon]
    B --> D[CD3-delta-epsilon]
    B --> E[CD3-zeta-zeta]
    F[Peptide-MHC Engagement] --> A
    A --> G["Lck Phosphorylates ITAMs"]
    G --> H["ZAP-70 Recruitment and Activation"]
    H --> I[Downstream Signaling: PLC-gamma1, RAS-MAPK, Calcium Flux]
    I --> J[T Cell Activation, Proliferation, Differentiation]
```

### Co-Receptors: CD4 and CD8

**CD4** and **CD8** are not part of the antigen-recognition unit itself but function as **co-receptors** that bind non-polymorphic regions of MHC molecules, stabilizing the TCR-peptide-MHC interaction and contributing their own signaling input.

- **CD8**: Binds MHC class I; expressed on cytotoxic T lymphocytes, restricting their recognition to peptide-MHC class I complexes (found on virtually all nucleated cells).
- **CD4**: Binds MHC class II; expressed on helper T lymphocytes, restricting their recognition to peptide-MHC class II complexes (found predominantly on professional antigen-presenting cells).

Both CD4 and CD8 associate intracellularly with the kinase **Lck**, meaning co-receptor engagement helps localize this critical signaling kinase to the site of TCR engagement, substantially lowering the threshold for productive T cell activation — co-receptor engagement is not strictly an independent recognition event but rather an amplifying and stabilizing component of the overall TCR signaling complex.

### Generation of TCR Diversity

TCR diversity is generated through mechanisms directly analogous to immunoglobulin diversification during B cell development, occurring during thymocyte development:

- **V(D)J recombination**: RAG1/RAG2-mediated somatic recombination assembles the TCR β and δ chain genes from V, D, and J segments, and the α and γ chain genes from V and J segments (no D segments, analogous to immunoglobulin light chains).
- **Junctional diversity**: TdT-mediated N-nucleotide addition and P-nucleotide addition at recombination junctions, concentrated at CDR3, substantially amplify diversity beyond simple combinatorial gene segment selection.
- **Combinatorial chain pairing**: Independent pairing of rearranged α and β chains (or γ and δ chains) further multiplies the total possible receptor repertoire.

Critically, **TCR genes do not undergo somatic hypermutation or affinity maturation** after antigen encounter, unlike immunoglobulin genes in activated B cells. TCR diversity is therefore established entirely during thymic development and remains fixed for the lifetime of a given T cell clone and its descendants — a key mechanistic distinction from the B cell/antibody system, where post-activation receptor refinement is a central feature of the response.

| Feature | TCR | BCR/Antibody |
| --- | --- | --- |
| Antigen recognized | Processed peptide bound to MHC only | Native antigen directly (protein, carbohydrate, lipid, etc.) |
| Diversity generation | V(D)J recombination (thymus) | V(D)J recombination (bone marrow) |
| Post-activation diversification | None (no somatic hypermutation) | Somatic hypermutation and affinity maturation occur |
| Secreted form | No — membrane-bound only | Yes — secreted as antibody |
| Signal transduction partner | CD3 complex | Igα/Igβ (CD79a/CD79b) heterodimer |

### MHC Restriction: A Defining TCR Property

MHC restriction, first formally demonstrated experimentally by Zinkernagel and Doherty, describes the phenomenon whereby a given TCR recognizes a specific peptide only when presented on a specific, particular MHC allele — the same peptide presented on a different MHC molecule (even a different allele of the same MHC gene) is generally not recognized by that TCR. This property is established during thymic **positive selection**, in which developing thymocytes are tested for their capacity to engage self-MHC with appropriate low affinity, ensuring that only thymocytes bearing TCRs compatible with the individual's own MHC alleles survive to populate the peripheral repertoire.

### Superantigen Interaction: An Exception to Conventional TCR Engagement

As a notable exception to conventional, epitope-specific TCR engagement, **superantigens** (e.g., certain staphylococcal and streptococcal toxins) bind directly to the outer surface of the TCR β chain variable domain (specific Vβ families) and MHC class II simultaneously, entirely outside the conventional peptide-binding groove and independent of the TCR's actual antigen specificity. This allows non-specific activation of any T cell expressing a targeted Vβ segment, regardless of its normal peptide specificity, potentially activating a substantial fraction of the total T cell repertoire and driving the massive, dysregulated cytokine release characteristic of toxic shock syndrome.

### Worked Example: Interpreting a TCR-Peptide-MHC Interaction

**Scenario**: A CD8+ T cell bearing a specific αβ TCR is found to recognize a viral peptide presented on HLA-A*02:01 (an MHC class I allele) but shows no response when the identical peptide is presented on HLA-B*07:02 (a different MHC class I allele) in an in vitro assay.

**Key Points**

- The TCR's CDR1 and CDR2 loops, encoded by germline V gene segments, make direct contact with polymorphic residues of the MHC molecule itself, explaining why recognition is highly sensitive to which specific MHC allele is presenting the peptide.
- The CDR3 loop, generated through V(D)J junctional diversification, predominantly contacts the peptide itself, but productive recognition still requires the correct overall peptide-MHC conformation established by the specific presenting allele.
- The complete failure of recognition on the alternative MHC allele (HLA-B*07:02), despite identical peptide sequence, is a direct illustration of MHC restriction, established originally during this T cell's thymic positive selection on the individual's own HLA-A*02:01 (or a closely related) allele.
- This allele-specific restriction has direct practical relevance for vaccine and T cell-based immunotherapy design, since predicted or validated T cell epitopes are generally only relevant to individuals expressing the matching MHC/HLA allele.

**Related Topics**

- T Cell Development and Thymic Selection
- Antigen Presentation: MHC Class I and Class II Pathways
- Antibody Diversity and Class Switching
- T Cell Activation and Effector Differentiation
- Antigens and Epitopes
- Cytotoxic T Lymphocyte Effector Mechanisms
- Immunological Synapse Formation