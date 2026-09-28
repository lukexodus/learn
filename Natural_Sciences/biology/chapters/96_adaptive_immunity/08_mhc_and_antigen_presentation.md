## MHC and Antigen Presentation


### Overview

The **major histocompatibility complex (MHC)** encodes cell-surface glycoproteins responsible for displaying peptide fragments to T lymphocytes, forming the molecular basis of T cell antigen recognition. Because T cell receptors cannot recognize native antigen directly, MHC-mediated peptide presentation is the essential link connecting intracellular and extracellular antigen sampling to the adaptive immune response. In humans, the MHC gene region is referred to as the **HLA (human leukocyte antigen)** complex, located on chromosome 6.

### MHC Class I and Class II: Structural and Functional Distinctions

| Feature | MHC Class I | MHC Class II |
| --- | --- | --- |
| Cellular expression | Virtually all nucleated cells | Predominantly professional antigen-presenting cells (dendritic cells, macrophages, B cells); inducible on some other cell types under inflammatory conditions |
| Structure | One polymorphic α chain (α1, α2, α3 domains) + non-polymorphic β2-microglobulin | Two polymorphic chains, α and β, each contributing to the peptide-binding groove |
| Peptide-binding groove | Closed at both ends; binds peptides of a relatively fixed length | Open at both ends; accommodates peptides of variable, generally longer length |
| Typical peptide length | ~8-10 amino acids | ~13-25 amino acids (variable) |
| Antigen source | Predominantly endogenous/cytosolic (e.g., viral, tumor-derived proteins) | Predominantly exogenous/extracellular (phagocytosed or endocytosed material) |
| Recognized by | CD8+ cytotoxic T lymphocytes | CD4+ helper T lymphocytes |
| Human gene loci | HLA-A, HLA-B, HLA-C | HLA-DP, HLA-DQ, HLA-DR |

### MHC Polygeny and Polymorphism

Two distinct genetic properties maximize the population- and individual-level breadth of peptide presentation:

- **Polygeny**: Each individual carries several distinct MHC class I genes (HLA-A, -B, -C) and class II genes (HLA-DP, -DQ, -DR), each with somewhat different peptide-binding specificities, so a single cell simultaneously expresses multiple different MHC molecules, broadening the range of peptides that can be displayed.
- **Polymorphism**: MHC genes are among the most polymorphic in the human genome, with hundreds to thousands of known allelic variants at each locus circulating in the population. Since most MHC genes are expressed **codominantly** (both maternal and paternal alleles expressed simultaneously), a typical individual expresses up to six different class I molecules and up to twelve or more different class II molecules (accounting for allelic combinations at each locus), further broadening peptide presentation capacity for a given individual.

Together, polygeny and polymorphism ensure that across a population, a very wide range of peptide sequences can be presented by at least some MHC alleles, reducing the likelihood that any single pathogen could evade MHC presentation entirely across an entire population — a defense against pathogen immune evasion at the population level, even though any single individual's MHC repertoire remains comparatively limited.

### The Peptide-Binding Groove and Anchor Residues

Both MHC classes form a groove, created by two α-helices resting atop a floor of β-pleated sheet, within which peptide binds. Peptide binding is stabilized by:

- **Hydrogen bonds** between the peptide backbone and conserved residues lining the groove (relatively independent of peptide sequence).
- **Anchor residues**: Specific peptide side chains that insert into complementary pockets within the groove, whose chemical properties are determined by the polymorphic MHC residues lining those pockets. This explains why each specific MHC allele preferentially binds peptides bearing a particular sequence motif at defined anchor positions, giving each allele a distinctive though somewhat degenerate peptide-binding preference.

### MHC Class I Pathway: Endogenous Antigen Presentation

The class I pathway presents peptides derived predominantly from proteins synthesized within the cytosol, allowing immune surveillance of intracellular contents (critical for detecting viral infection or malignant transformation, both of which involve aberrant intracellular protein production).

**Processing Steps**

1. **Proteasomal degradation**: Cytosolic proteins (including viral proteins, defective ribosomal products, and normal turnover of self-proteins) are ubiquitinated and degraded by the **proteasome** (often the **immunoproteasome**, an interferon-γ-inducible variant with altered cleavage specificity favoring MHC class I-compatible peptide generation) into short peptide fragments.
2. **TAP-mediated transport**: Peptides are transported from the cytosol into the endoplasmic reticulum lumen by the **transporter associated with antigen processing (TAP)**, an ATP-dependent transporter.
3. **Peptide loading**: Within the ER, peptides are loaded onto newly synthesized MHC class I molecules with the assistance of the **peptide-loading complex**, including chaperones such as **tapasin**, calreticulin, and ERp57, which stabilize the MHC class I molecule and facilitate optimal peptide selection/editing.
4. **Surface display**: The peptide-MHC class I complex is exported via the secretory pathway to the cell surface for presentation to CD8+ T cells.

```mermaid
flowchart TD
    A["Cytosolic Protein (e.g., viral protein)"] --> B[Ubiquitination]
    B --> C["Proteasomal Degradation (Immunoproteasome)"]
    C --> D[Cytosolic Peptide Fragments]
    D --> E["TAP-mediated Transport into ER"]
    E --> F["Peptide Loading onto MHC Class I (Tapasin, Calreticulin, ERp57)"]
    F --> G[Stable Peptide-MHC Class I Complex]
    G --> H[Transport via Golgi to Cell Surface]
    H --> I[Presentation to CD8+ T Cells]
```

### MHC Class II Pathway: Exogenous Antigen Presentation

The class II pathway presents peptides derived predominantly from extracellular material internalized by professional antigen-presenting cells, enabling immune surveillance of the extracellular environment and supporting the initiation of helper T cell-dependent immune responses.

**Processing Steps**

1. **Endocytosis/phagocytosis**: Antigen-presenting cells internalize extracellular material (pathogens, soluble antigen) via phagocytosis, macropinocytosis, or receptor-mediated endocytosis into endosomal compartments.
2. **Endosomal/lysosomal processing**: Internalized material progresses through increasingly acidic and protease-rich endosomal/lysosomal compartments, where proteolytic enzymes (notably **cathepsins**) degrade it into peptide fragments.
3. **Invariant chain and CLIP**: Newly synthesized MHC class II molecules, while still in the ER, associate with the **invariant chain (Ii, CD74)**, which occupies the peptide-binding groove (via a fragment called **CLIP**) to prevent premature, inappropriate peptide loading (e.g., from endogenous ER peptides) before the MHC II molecule reaches the appropriate endosomal compartment.
4. **CLIP removal and peptide exchange**: Within a specialized endosomal compartment (the **MIIC**), the invariant chain is progressively degraded, leaving CLIP in the groove; the non-classical MHC molecule **HLA-DM** then catalyzes CLIP removal and facilitates exchange for a higher-affinity antigenic peptide derived from the processed exogenous material.
5. **Surface display**: The stable peptide-MHC class II complex is transported to the cell surface for presentation to CD4+ T cells.

```mermaid
flowchart TD
    A[Extracellular Antigen] --> B["Endocytosis/Phagocytosis by APC"]
    B --> C["Endosomal/Lysosomal Processing (Cathepsins)"]
    C --> D[Peptide Fragments Generated]
    E[MHC Class II Synthesized in ER] --> F["Invariant Chain Binds Groove (CLIP)"]
    F --> G[Transported to MIIC Endosomal Compartment]
    D --> G
    G --> H["HLA-DM Catalyzes CLIP Removal"]
    H --> I[Peptide Exchange - Antigenic Peptide Loaded]
    I --> J[Stable Peptide-MHC Class II Complex]
    J --> K[Transport to Cell Surface]
    K --> L[Presentation to CD4+ T Cells]
```

### Cross-Presentation: An Important Exception

Certain specialized antigen-presenting cells, particularly a subset of **dendritic cells**, can present exogenously acquired antigen on **MHC class I** (rather than the expected class II pathway), a process termed **cross-presentation**. This allows priming of CD8+ cytotoxic T cell responses against antigens the presenting cell did not itself synthesize (e.g., tumor antigens from dying tumor cells, or antigens from pathogens that do not directly infect dendritic cells), which is particularly important for generating cytotoxic immunity in situations where the pathogen or tumor cell itself is a poor direct antigen presenter. [Inference: the precise intracellular trafficking pathways enabling cross-presentation are an active area of research, with multiple proposed mechanistic routes described in the literature rather than a single, fully unified model.]

### Non-Classical MHC Molecules

Beyond the classical, highly polymorphic class I and class II molecules, several non-classical MHC-like molecules perform specialized presentation functions:

- **CD1 family**: Present lipid and glycolipid antigens (rather than peptides) to specific T cell subsets, relevant particularly for defense against pathogens with lipid-rich cell envelopes (e.g., mycobacteria).
- **HLA-E, HLA-F, HLA-G**: Comparatively non-polymorphic class I-like molecules with specialized roles, including HLA-E's function in NK cell inhibitory receptor engagement (part of "missing self" surveillance) and HLA-G's role in maternal-fetal immune tolerance.

### Antigen Presentation and the Immunological Synapse

Stable peptide-MHC-TCR engagement, together with co-receptor (CD4/CD8) binding and co-stimulatory molecule interactions (e.g., CD28-B7), organizes into a specialized, structured contact interface between the antigen-presenting cell and T cell called the **immunological synapse**, which sustains and amplifies TCR signaling beyond what transient, unorganized contact would achieve, and is important for productive T cell activation rather than transient scanning contacts alone.

### Clinical and Biological Relevance of MHC Diversity

- **Transplant rejection**: MHC molecules were originally identified through their role in graft rejection (the origin of the term "histocompatibility"), since donor MHC molecules mismatched with recipient MHC are recognized as foreign, driving robust T cell-mediated rejection responses; HLA matching remains a central consideration in solid organ and hematopoietic stem cell transplantation.
- **Disease association**: Specific HLA alleles are statistically associated with altered susceptibility to certain autoimmune and infectious diseases (e.g., HLA-B27 with ankylosing spondylitis, various HLA-DR alleles with type 1 diabetes risk), though these associations generally reflect altered relative risk rather than deterministic causation. [Inference: the precise mechanistic basis for most HLA disease associations, beyond a few well-characterized examples, remains incompletely defined and is an active area of ongoing research.]
- **Epitope-based vaccine design**: Because T cell epitope recognition is MHC-restricted, vaccine antigen selection for T cell-targeted approaches must account for population HLA diversity to achieve broad coverage.

### Worked Example: Tracing an Intracellular Pathogen's Antigen Through Both Pathways

**Scenario**: A dendritic cell is infected by a virus, and separately phagocytoses debris from a neighboring virus-infected cell that has undergone cell death.

**Key Points**

- Viral proteins synthesized within the dendritic cell's own cytosol (from active infection) are processed via the proteasome, transported by TAP into the ER, and loaded onto MHC class I, ultimately presenting viral peptides to CD8+ T cells via the conventional endogenous pathway.
- Viral antigen acquired from phagocytosed debris of the neighboring dead cell would conventionally be expected to enter the MHC class II pathway (endosomal processing, HLA-DM-mediated loading, CD4+ T cell presentation), but dendritic cells are additionally capable of cross-presenting a portion of this exogenously acquired material on MHC class I, enabling CD8+ T cell priming against viral antigen the dendritic cell itself did not directly synthesize.
- This dual capacity — conventional class I presentation of self-synthesized viral antigen, plus cross-presentation of phagocytosed viral antigen — illustrates why dendritic cells are considered uniquely effective at priming robust CD8+ cytotoxic T cell responses even against pathogens that do not efficiently infect dendritic cells directly.

**Related Topics**

- T Cell Receptors
- T Cell Development and Thymic Selection
- Antigens and Epitopes
- Dendritic Cell Biology and Antigen Capture
- Transplant Immunology and HLA Matching
- Cross-Presentation Mechanisms
- Natural Killer Cell Recognition and Missing Self