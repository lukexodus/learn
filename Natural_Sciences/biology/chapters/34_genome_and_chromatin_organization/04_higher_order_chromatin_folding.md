## Higher Order Chromatin Folding

### Overview

Higher order chromatin folding refers to the successive levels of compaction beyond the individual nucleosome that organize chromatin into progressively larger structures — from short-range fiber-like arrangements to genome-wide spatial compartments. This organization is not merely passive packaging; it plays an active regulatory role in gene expression, replication timing, and genome stability by controlling which genomic regions are brought into physical proximity.

### Key Points

- Beyond the "beads-on-a-string" nucleosome array, chromatin folds into increasingly complex structures: fibers, loops, **topologically associating domains (TADs)**, compartments, and **chromosome territories**.
- The classical **30 nm fiber** is a long-standing structural model whose existence and prevalence in vivo is now debated.
- **Loop extrusion**, driven by the **cohesin** complex and anchored by **CTCF**, is the leading mechanistic model for chromatin loop and TAD formation.
- The genome partitions into **A compartments** (active/euchromatic) and **B compartments** (inactive/heterochromatic), detectable via Hi-C as a checkerboard contact pattern.
- Each chromosome occupies a largely distinct nuclear region called a **chromosome territory** during interphase.
- Higher order folding is dynamic — it changes during the cell cycle, differentiation, and in response to signaling.

### Hierarchy of Chromatin Organization

```mermaid
flowchart TD
    A["Nucleosome array (~10 nm 'beads on a string')"] --> B["30 nm fiber (solenoid/zigzag - contested in vivo)"]
    B --> C["Chromatin loops (anchored by CTCF/cohesin)"]
    C --> D["Topologically Associating Domains (TADs)"]
    D --> E["A/B Compartments (active vs inactive)"]
    E --> F["Chromosome Territories"]
    F --> G["Nuclear architecture (lamina-associated domains, nucleolus-associated domains)"]
```

### The 30 nm Fiber Debate

Historically, chromatin was thought to fold from the 10 nm nucleosome array into a discrete **30 nm fiber**, proposed under two competing structural models:

- **Solenoid model**: nucleosomes arranged in a single helical stack, with sequential nucleosomes interacting with each other.
- **Zigzag (two-start helix) model**: alternating nucleosomes interact across the fiber, with linker DNA crossing between them.

[Inference] More recent evidence from cryo-electron microscopy, electron spectroscopy, and super-resolution imaging of intact nuclei suggests that the 30 nm fiber may be rare or largely absent in vivo, particularly in actively transcribing regions, and that chromatin instead exists predominantly as a more disordered, flexible, and heterogeneously folded 10 nm fiber ("polymer melt" model). This remains an active area of investigation, and the 30 nm fiber may still form transiently or in specific contexts (e.g., highly condensed heterochromatin, mitotic chromosomes, or in vitro reconstitution with linker histone H1).

**Factors influencing fiber compaction (where formed):**

- Linker histone H1 occupancy
- Nucleosome repeat length
- Divalent cation concentration (e.g., Mg²⁺) in experimental/in vitro settings
- Presence of specific histone PTMs (e.g., H4K16ac disrupts fiber-fiber interactions)

### Chromatin Loops and Loop Extrusion

Chromatin loops bring distant genomic elements — such as enhancers and promoters — into physical proximity, and are a fundamental structural feature revealed by chromosome conformation capture technologies.

**Loop extrusion model:**

The **cohesin** complex, a ring-shaped ATPase, is thought to actively extrude DNA to form progressively larger loops until it encounters boundary elements.

```mermaid
flowchart LR
    A["Cohesin loads onto chromatin"] --> B["Cohesin extrudes DNA bidirectionally, growing a loop"]
    B --> C["Extrusion halted at convergent CTCF binding sites"]
    C --> D["Stable chromatin loop formed"]
    D --> E["Loop released by cohesin unloading (WAPL-dependent)"]
```

- **CTCF (CCCTC-binding factor)**: a zinc-finger DNA-binding protein that binds specific sequence motifs; acts as a boundary/anchor element. CTCF sites at loop anchors are typically in a **convergent orientation** (arrows pointing toward each other).
- **Cohesin complex** (SMC1, SMC3, RAD21, STAG1/2): ring-shaped complex that topologically encircles DNA and drives loop extrusion using ATP hydrolysis.
- **WAPL**: releases cohesin from chromatin, limiting loop size and turnover.
- **NIPBL/MAU2**: cohesin loading complex.

### Topologically Associating Domains (TADs)

TADs are self-interacting chromosomal regions (typically ~100 kb to several Mb) within which genomic sequences contact each other more frequently than sequences outside the domain.

**Key features:**

- TAD boundaries are frequently enriched for **CTCF binding sites**, housekeeping genes, and transfer RNA genes.
- TADs help constrain enhancer-promoter interactions largely within a domain, though not absolutely.
- Disruption of TAD boundaries (e.g., by structural variants or CTCF site deletion) can cause **enhancer hijacking**, leading to aberrant gene activation implicated in developmental disorders and cancer.
- TADs are largely conserved across cell types, though the loops and interactions within them can vary.

**Hi-C contact map (conceptual schematic):**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400">
<text x="200" y="20" text-anchor="middle" font-size="14" font-weight="bold">Hi-C Contact Map: TADs (svg_diagram)</text>
<rect x="50" y="50" width="300" height="300" fill="#fff" stroke="#000" stroke-width="1" />
<rect x="50" y="50" width="100" height="100" fill="#2b6cb0" opacity="0.6" />
<rect x="150" y="150" width="100" height="100" fill="#c53030" opacity="0.6" />
<rect x="250" y="250" width="100" height="100" fill="#2f855a" opacity="0.6" />
<line x1="50" y1="50" x2="350" y2="350" stroke="#000" stroke-width="1" stroke-dasharray="3,3" />
<text x="90" y="105" font-size="10" fill="#fff">TAD 1</text>
<text x="185" y="205" font-size="10" fill="#fff">TAD 2</text>
<text x="285" y="305" font-size="10" fill="#fff">TAD 3</text>
<text x="60" y="40" font-size="9">Genomic position →</text>
</svg>

### A/B Compartments

At a coarser scale than TADs, Hi-C data reveal genome-wide segregation into two major spatial compartments:

- **A compartment**: gene-dense, transcriptionally active, early-replicating, associated with euchromatin; tends to localize toward the nuclear interior.
- **B compartment**: gene-poor, transcriptionally silent, late-replicating, associated with heterochromatin; tends to localize toward the nuclear periphery (lamina) or nucleolus.
- Compartments produce a characteristic **plaid/checkerboard pattern** in Hi-C contact matrices, reflecting preferential long-range contacts between regions of the same compartment type.
- Compartment identity can switch (A-to-B or B-to-A) during differentiation, reflecting changes in transcriptional program.

### Chromosome Territories

- During interphase, each chromosome occupies a discrete, largely non-overlapping nuclear volume called a **chromosome territory (CT)**, first demonstrated using chromosome painting (FISH).
- Gene-dense, smaller chromosomes tend to be positioned toward the nuclear interior, while gene-poor, larger chromosomes are often found closer to the nuclear periphery. [Inference] This radial positioning trend is well-supported but shows exceptions and cell-type-specific variability.
- Boundaries between territories are not absolute barriers; limited intermingling occurs and may facilitate inter-chromosomal regulatory interactions.

### Nuclear Sub-Compartments and Genome-Lamina Interactions

- **Lamina-Associated Domains (LADs)**: genomic regions that contact the nuclear lamina (a meshwork underlying the inner nuclear membrane composed of lamin proteins); generally correspond to heterochromatic, transcriptionally repressed regions.
- **Nucleolus-Associated Domains (NADs)**: heterochromatic regions that associate with the nucleolus, also generally repressive.
- These associations contribute to the overall radial organization of the genome, positioning inactive chromatin toward the nuclear periphery/nucleolus and active chromatin toward the interior.

### Mitotic Chromosome Condensation

During mitosis, interphase chromatin organization (TADs, compartments, loops) is largely lost and chromatin is reorganized into a distinct, highly condensed state.

- Driven primarily by the **condensin I and II** complexes (structurally related to cohesin, containing SMC2/SMC4 subunits), which compact chromatin into an array of consecutive loops.
- TADs and compartment structure are essentially erased during metaphase and re-established after mitotic exit, following a defined re-establishment kinetics in early G1.
- **H3S10 phosphorylation** by Aurora B kinase is a hallmark modification during mitotic chromosome condensation.

### Techniques for Studying Higher Order Chromatin Folding

| Technique | What It Measures |
| --- | --- |
| 3C (Chromosome Conformation Capture) | Pairwise contact frequency between two specific loci |
| 4C (Circular Chromosome Conformation Capture) | All genomic contacts from one specific locus ("one-vs-all") |
| 5C | Contacts among many selected loci in a region |
| Hi-C | Genome-wide, all-vs-all contact frequency map |
| ChIA-PET / HiChIP | Protein-mediated (e.g., CTCF, cohesin, Pol II) looping interactions |
| Super-resolution microscopy (STORM, PALM, ORCA) | Direct visualization of chromatin fiber path and loop structures at nanoscale resolution |
| Polymer physics modeling | Simulates chromatin folding dynamics based on Hi-C-derived contact probabilities |

[Unverified] Quantitative parameters such as average TAD size, loop extrusion rate, and cohesin residence time vary across studies, cell types, and species, and reported values should be interpreted as approximate and methodology-dependent.

### Biological Significance

- **Gene regulation**: loop extrusion and TAD structure constrain which enhancers can interact with which promoters, shaping cell-type-specific transcriptional programs.
- **Disease relevance**: disruption of TAD boundaries or CTCF binding sites is implicated in developmental disorders (e.g., limb malformations via enhancer hijacking) and cancers (e.g., aberrant oncogene activation).
- **Replication timing**: A/B compartment identity correlates strongly with early versus late DNA replication timing.
- **X-chromosome inactivation**: the inactive X chromosome adopts a distinctive "bipartite" higher-order structure distinct from the active X, coordinated in part by the lncRNA **Xist**.

### Related Topics

- CTCF and cohesin biology in loop extrusion
- Hi-C data analysis and computational chromatin modeling
- Enhancer-promoter communication and enhancer hijacking in disease
- Condensin complexes and mitotic chromosome condensation
- Nuclear lamina, lamina-associated domains, and peripheral heterochromatin
- X-chromosome inactivation and Xist-mediated chromatin remodeling
- Replication timing and its relationship to chromatin compartments
- Single-cell Hi-C and heterogeneity of chromatin folding