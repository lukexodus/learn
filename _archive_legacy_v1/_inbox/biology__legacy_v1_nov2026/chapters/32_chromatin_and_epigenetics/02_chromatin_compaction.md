## Chromatin Compaction


### Overview

**Chromatin compaction** is the hierarchical folding of genomic DNA together with histones and non-histone proteins. It fits a very long molecule into a nucleus only a few micrometres across, and it also makes the genome accessible or inaccessible to transcription, replication, repair, and segregation machinery.

Two facts frame the topic:

- A human diploid cell contains roughly 6.2 billion base pairs. At 0.34 nm of axial rise per base pair of B-form DNA, that is about 2 m of DNA packed into a nucleus roughly 6 µm in diameter.
- Compaction is not uniform or static. It varies along the genome (euchromatin vs heterochromatin), across the cell cycle (interphase vs mitosis), and between cell types and species.

**Key Points**

- Compaction is hierarchical: DNA → nucleosomes → chromatin fibers → loops and domains → mitotic chromosomes.
- Local compaction depends on histone charge, histone modifications, linker histones, and histone variants.
- Large-scale compaction depends on SMC complexes (cohesin, condensin), topoisomerase II, and nuclear organization (lamina, nucleolus, phase-separated condensates).
- The degree of compaction regulates DNA accessibility, but it is not a simple on/off switch for gene expression.

### Quantifying Compaction

The **packing ratio** is the contour length of the DNA divided by the length of the folded structure that contains it:

$$R = \frac{L_{\text{DNA}}}{L_{\text{folded}}}$$

The contour length of B-form DNA with $N$ base pairs is:

$$L_{\text{DNA}} = N \times 0.34\ \text{nm}$$

### Levels of Organization

| Level | Approximate diameter | Approximate packing ratio | Main determinants |
| --- | --- | --- | --- |
| Naked DNA double helix | ~2 nm | 1× | Base pairing, stacking |
| Nucleosome array ("beads on a string") | ~11 nm | ~6–7× | Histone octamer wrapping of DNA |
| Chromatin fiber (classically "30 nm fiber") | ~30 nm | ~40× | Linker histone H1, histone tails, nucleosome spacing |
| Looped domains | ~300 nm | Not commonly quoted | Cohesin, condensin, CTCF, scaffold proteins |
| Chromatid | ~700 nm | Not commonly quoted | Condensin, topoisomerase II |
| Metaphase chromosome (sister chromatid pair) | ~1,400 nm | ~10,000× | Condensin I and II, histone modifications |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-label="Hierarchical levels of chromatin compaction">
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Hierarchical Chromatin Compaction (svg_diagram)</text>
<rect x="10" y="60" width="110" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="65" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">DNA</text>
<text x="65" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">double helix</text>
<text x="65" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~2 nm</text>
<text x="65" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">1x</text>
<rect x="136" y="60" width="110" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="191" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Nucleosome</text>
<text x="191" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">array</text>
<text x="191" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~11 nm</text>
<text x="191" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~6-7x</text>
<rect x="262" y="60" width="110" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="317" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Chromatin</text>
<text x="317" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">fiber</text>
<text x="317" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~30 nm*</text>
<text x="317" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~40x</text>
<rect x="388" y="60" width="110" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="443" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Looped</text>
<text x="443" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">domains</text>
<text x="443" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~300 nm</text>
<text x="443" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">-</text>
<rect x="514" y="60" width="110" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="569" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Chromatid</text>
<text x="569" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor"> </text>
<text x="569" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~700 nm</text>
<text x="569" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">-</text>
<rect x="640" y="60" width="110" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="695" y="84" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Metaphase</text>
<text x="695" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">chromosome</text>
<text x="695" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~1,400 nm</text>
<text x="695" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">~10,000x</text>
<line x1="121" y1="105" x2="135" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="247" y1="105" x2="261" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="373" y1="105" x2="387" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="499" y1="105" x2="513" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="625" y1="105" x2="639" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="10" y1="172" x2="246" y2="172" stroke="currentColor" stroke-width="1.5" />
<text x="128" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Nucleosomal level</text>
<line x1="262" y1="172" x2="498" y2="172" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Fiber and loop level</text>
<line x1="514" y1="172" x2="750" y2="172" stroke="currentColor" stroke-width="1.5" />
<text x="632" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Mitotic level</text>

<text x="10" y="240" font-family="sans-serif" font-size="11" fill="currentColor">* The ~30 nm fiber is well documented in vitro; its prevalence in living cells is debated.</text>

</svg>

### The Nucleosome: Unit of Primary Compaction

The **nucleosome** is the basic repeating unit of chromatin. The nucleosome core particle contains:

- A **histone octamer**: two copies each of H2A, H2B, H3, and H4. H3 and H4 form an (H3–H4)₂ tetramer, flanked by two H2A–H2B dimers.
- About **147 bp** of DNA wrapped in roughly **1.65 left-handed superhelical turns** around the octamer.
- **Linker DNA** between adjacent core particles. The **nucleosome repeat length** (core plus linker) is typically about 160–220 bp and varies by species, cell type, and genomic region.
- **Linker histone H1** (or related linker histones), which binds near the DNA entry and exit points. Humans have about 11 H1 subtypes, including H1.0–H1.5, H1X, and testis- and oocyte-specific forms.

The nucleosome compacts DNA in three ways:

1. **Charge neutralization**: the DNA phosphate backbone carries one negative charge per nucleotide. The octamer is rich in positively charged lysine and arginine residues, which screen this repulsion.
2. **Bending**: wrapping reduces the end-to-end extent of the DNA.
3. **Supercoil storage**: each nucleosome constrains approximately one negative supercoil, so $\Delta Lk \approx -1$ per nucleosome. Here the **linking number** is $Lk = Tw + Wr$ (twist plus writhe).

**Key Points**

- The histone **tails** protrude from the core and mediate inter-nucleosome contacts and fiber folding.
- The **acidic patch** on the H2A–H2B surface interacts with the basic H4 tail (residues 16–25) of a neighbouring nucleosome. This is an important contact for fiber compaction in vitro.
- Nucleosomes are dynamic. DNA transiently unwraps from the ends ("breathing"), and remodelers can slide or evict them.

### Higher-Order Fiber Folding

#### Classic Models of the 30 nm Fiber

In vitro, under physiological salt and in the presence of linker histone, nucleosome arrays fold into fibers about 30 nm wide. Two main models describe them:

| Model | Description | Linker DNA |
| --- | --- | --- |
| **Solenoid** (one-start helix) | Consecutive nucleosomes follow one another along a helix, about 6 per turn | Bent |
| **Zigzag** (two-start helix) | Nucleosomes alternate sides of the fiber axis; non-adjacent nucleosomes stack | Relatively straight |

Reconstituted arrays studied by cryo-EM and crystallography support the two-start zigzag architecture, while solenoid-like arrangements have also been reported under some conditions. Fiber geometry depends on nucleosome repeat length, linker histone, and ionic conditions.

#### The In Vivo Debate

In living cells, regular 30 nm fibers are rarely observed. Electron-microscopy tomography with DNA labeling (ChromEMT) and related approaches suggest that interphase chromatin is mostly a disordered, flexible polymer of nucleosomes with diameters of roughly 5–24 nm, packed at varying densities (sometimes called a "chromatin melt"). Regular fibers may occur in specific contexts such as some terminally differentiated or transcriptionally quiet cells. This remains an area of active research, and conclusions depend on the cell type and method.

### Molecular Determinants of Local Compaction

#### Histone Charge and Post-Translational Modifications

Histone post-translational modifications (PTMs) are chemical marks, such as acetylation or methylation, added to histone residues. They alter compaction directly or by recruiting reader proteins.

| Modification | Typical effect on compaction | Mechanism |
| --- | --- | --- |
| H4K16 acetylation | Decompaction | Removes positive charge and weakens H4 tail–acidic patch contact |
| Other lysine acetylation (e.g., H3K27ac, H3K9ac) | Generally open, active chromatin | Charge reduction; recruits bromodomain proteins |
| H3K9 di/trimethylation | Compaction (heterochromatin) | Bound by HP1 (chromodomain), which oligomerizes and bridges nucleosomes |
| H3K27 trimethylation | Compaction (facultative heterochromatin) | Bound by Polycomb repressive complex 1 (PRC1) via CBX proteins |
| H4K20 methylation | Context-dependent, linked to compaction | Binds readers; associated with mitotic chromosomes and repressive states |
| H3 serine 10 and serine 28 phosphorylation | Associated with mitotic condensation | Added by Aurora B; promotes eviction of some readers |

#### Linker Histone H1

H1 stabilizes the chromatin fiber by binding near the nucleosome dyad and the entering and exiting linker DNA. It reduces nucleosome mobility, favors tighter linker DNA geometry, and promotes folding. H1 is itself regulated by phosphorylation, which is higher in mitosis, and by subtype composition.

#### Histone Variants

Histone variants are non-canonical histone paralogs incorporated into nucleosomes, often outside of S phase. Their effects on compaction vary:

- **H2A.Z**: enriched at promoters; tends to destabilize nucleosomes and favor accessibility, though its effects depend on context.
- **H3.3**: associated with active chromatin and dynamic turnover.
- **CENP-A**: defines the centromere and recruits kinetochore components.
- **macroH2A**: enriched on the inactive X chromosome; associated with repression.
- **H2A.X**: its phosphorylated form (γH2AX) marks DNA double-strand breaks.

#### ATP-Dependent Chromatin Remodelers

Remodelers use ATP hydrolysis to slide, evict, or restructure nucleosomes. Major families include **SWI/SNF**, **ISWI**, **CHD**, and **INO80**. ISWI and CHD complexes tend to space nucleosomes regularly, whereas SWI/SNF complexes tend to open chromatin. Their balance shapes local compaction and accessibility.

#### Other Contributors

- **Cations**: Mg²⁺ and other multivalent cations screen DNA charge and promote fiber folding in vitro.
- **DNA methylation and methyl-binding proteins**: MeCP2 and related proteins can bind methylated DNA and influence compaction.
- **Phase separation**: HP1 and other proteins form condensates in vitro and in cells, which may contribute to heterochromatin compaction. The extent to which liquid-like phase separation, as opposed to bridging and polymer physics, explains heterochromatin in vivo is **[Unverified]** and still debated.

### Euchromatin vs Heterochromatin

| Feature | Euchromatin | Constitutive heterochromatin | Facultative heterochromatin |
| --- | --- | --- | --- |
| Compaction | Lower | High | High (when repressed) |
| Typical marks | H3K4me3, H3K27ac, H3K36me3 | H3K9me3, H4K20me3 | H3K27me3 |
| Representative readers | Bromodomain proteins | HP1 | PRC1/CBX |
| Typical regions | Active genes, enhancers | Pericentromeres, telomeres, repeats | Developmentally regulated genes, inactive X |
| Reversibility | Dynamic | Relatively stable | Reversible with developmental signals |

In nuclei, heterochromatin is often positioned near the **nuclear lamina** (lamina-associated domains) and around the **nucleolus** (nucleolus-associated domains). In mouse cells, pericentromeric heterochromatin clusters into **chromocenters**.

### Large-Scale Organization: Loops, Domains, and Compartments

#### SMC Complexes and Loop Extrusion

**Structural maintenance of chromosomes (SMC) complexes** are ring-shaped ATPases that organize chromosomes. **Cohesin** and **condensin** are the main eukaryotic examples. According to the **loop extrusion** model, an SMC complex binds chromatin and progressively enlarges a loop by reeling in DNA from both sides. Single-molecule experiments have shown loop extrusion by condensin and cohesin in vitro.

The expected loop size depends on the extrusion speed $v$ and the time $\tau$ the complex remains bound before it dissociates or is blocked:

$$\ell \approx v \, \tau$$

**Example**

If a complex extrudes at about 0.5 kb/s and remains engaged for 200 s:

$$\ell \approx 0.5\ \text{kb/s} \times 200\ \text{s} = 100\ \text{kb}$$

This is an order-of-magnitude illustration. Real speeds, residence times, and barriers (such as CTCF) vary with the system and conditions.

#### TADs and Compartments

High-throughput chromosome conformation capture (**Hi-C**) measures how often genomic regions are close in 3D space. It reveals:

- **Topologically associating domains (TADs)**: regions of roughly 100 kb to 1 Mb that interact more with themselves than with neighbours. In mammals they are shaped by cohesin-mediated extrusion that is stopped at convergent **CTCF** sites.
- **A and B compartments**: A compartments are generally gene-rich, active, and open; B compartments are generally gene-poor and more compact. These form by preferential interaction among similar chromatin states and are not dependent on loop extrusion.

#### Polymer Physics

The contact probability between two loci separated by genomic distance $s$ is often modeled as a power law:

$$P(s) \propto s^{-\alpha}$$

Hi-C data over intermediate distances in human interphase cells resemble $\alpha \approx 1$, which is consistent with a **fractal globule** (a crumpled, knot-poor polymer). An equilibrium globule predicts $\alpha \approx 1.5$. Which model best describes real chromatin is context-dependent, and extrusion and other active processes complicate the picture.

### Mitotic Chromosome Compaction

During mitosis, chromatin undergoes a dramatic, rapid reorganization into rod-shaped chromosomes that can be segregated. Interphase compartments and most TADs largely disappear, and the chromosome is organized as an array of loops along a central axis.

#### Key Players

| Factor | Role |
| --- | --- |
| **Condensin II** | Present in the nucleus during interphase and early prophase; helps establish the chromosome axis and large-scale folding |
| **Condensin I** | Gains access to chromosomes after nuclear envelope breakdown; forms nested smaller loops and compacts chromosomes laterally |
| **Topoisomerase IIα** | Resolves entanglements and catenanes between sister chromatids; contributes to axis structure |
| **KIF4A** | Chromokinesin that contributes to chromosome arm shape and length |
| **Ki-67** | Coats the chromosome periphery and acts as a surfactant that keeps chromosomes individualized, and later helps cluster them |
| **Aurora B and Haspin kinases** | Phosphorylate H3 (S10, S28, T3), regulating reader proteins and chromosomal passenger function |
| **CDK1–cyclin B** | Master mitotic kinase; phosphorylates condensin subunits and H1, among other targets |

#### Structural Models

Modeling constrained by Hi-C and imaging in vertebrate cells indicates that:

- Condensin II first forms large loops (on the order of 400 kb in some models) that are arranged helically.
- Condensin I then subdivides them into nested, smaller loops (on the order of 80 kb in some models).
- The result is a compact, helically organized loop array around a condensin-rich axis.

Exact loop sizes and arrangements vary by organism and model, so treat these figures as approximate.

```mermaid
flowchart TD
    A["G2 phase: CDK1-cyclin B activation"] --> B["Prophase: condensin II acts inside nucleus"]
    A --> C["Histone H3 phosphorylation by Aurora B and Haspin"]
    A --> D["H1 and condensin phosphorylation by CDK1"]
    B --> E["Large helical loop array forms"]
    C --> F["Readers such as HP1 are displaced from chromatin"]
    D --> G["Chromatin becomes more condensable"]
    E --> H["Nuclear envelope breakdown"]
    H --> I["Condensin I gains access to chromosomes"]
    I --> J["Nested smaller loops and lateral compaction"]
    J --> K["Topoisomerase II resolves sister entanglements"]
    K --> L["Compact metaphase chromosomes, ready for segregation"]
    F --> L
    G --> L
```

#### Mitotic Exit

At the end of mitosis, phosphatases reverse the mitotic phosphorylation, condensin is released, and chromatin decondenses as the nuclear envelope reforms and interphase organization is re-established.

### Specialized and Comparative Compaction

- **Sperm chromatin**: in many animals, most histones are replaced by small, arginine-rich **protamines**, which neutralize DNA charge and, in mammals, form disulfide cross-links. This yields extremely dense packing, several-fold tighter than somatic chromatin. A small fraction of nucleosomes is retained in some species, including humans.
- **Bacterial nucleoids**: bacteria lack histones but compact DNA using nucleoid-associated proteins (e.g., HU, H-NS, Fis, IHF), DNA supercoiling, and SMC-family complexes such as MukBEF.
- **Archaea**: many archaea have histone-like proteins that form nucleosome-like or hypernucleosome structures.
- **Dinoflagellates**: some dinoflagellates use unusual basic proteins (such as DVNPs) in place of histones to package DNA.

### Experimental Methods

| Method | What it reveals |
| --- | --- |
| **MNase digestion / MNase-seq** | Nucleosome positioning and occupancy; protected fragments of about 147 bp |
| **ATAC-seq, DNase-seq** | Genome-wide chromatin accessibility |
| **ChIP-seq, CUT&Tag, CUT&RUN** | Locations of histone marks and chromatin proteins |
| **Hi-C, Micro-C** | 3D contact maps; TADs, loops, compartments (Micro-C offers nucleosome-scale resolution) |
| **FISH and super-resolution microscopy (STORM, PALM)** | Spatial organization and compaction of specific loci |
| **Cryo-EM and cryo-ET** | Structures of nucleosomes, arrays, and chromatin in situ |
| **ChromEMT** | 3D ultrastructure of chromatin in cells |
| **FRAP and single-molecule tracking** | Protein dynamics and chromatin mobility |
| **Sedimentation and analytical ultracentrifugation** | Folding state of reconstituted arrays |

**Example: Interpreting an MNase Ladder**

When chromatin is partially digested with micrococcal nuclease (MNase), the enzyme preferentially cuts the linker DNA between nucleosomes. On a gel, the DNA appears as a ladder of fragments whose sizes correspond to approximately one, two, three, or more nucleosome repeats (for example, about 200, 400, and 600 bp for a 200 bp repeat). Heavily digested samples converge on a mononucleosome band of roughly 147–150 bp, the protected core. A regular ladder indicates regularly spaced nucleosomes. Digestion kinetics and band sizes depend on the species, cell type, and digestion conditions.

### Worked Calculation

**Example**

The following Python script computes the idealized packing ratios used in textbook models and the whole-genome and chromosome-scale values.

```python
RISE_NM_PER_BP = 0.34  # axial rise of B-form DNA


def contour_nm(bp: float) -> float:
    """Contour length of B-form DNA in nanometres."""
    return bp * RISE_NM_PER_BP


# Idealized 11 nm fiber: 200 bp repeat occupying ~11 nm of fiber length
nrl_bp = 200
dna_per_repeat = contour_nm(nrl_bp)
fiber11_ratio = dna_per_repeat / 11.0

# Idealized solenoid: 6 nucleosomes per turn, ~11 nm pitch
nuc_per_turn = 6
dna_per_turn = nuc_per_turn * contour_nm(nrl_bp)
fiber30_ratio = dna_per_turn / 11.0

# Human chromosome 1 (GRCh38) vs an approximate 10 um metaphase length
chr1_bp = 248_956_422
chr1_nm = contour_nm(chr1_bp)
metaphase_ratio = chr1_nm / 10_000

# Diploid human genome vs a ~6 um nucleus
genome_nm = contour_nm(6.2e9)
nucleus_nm = 6_000

print(f"DNA per 200-bp repeat: {dna_per_repeat:.1f} nm")
print(f"Idealized 11 nm fiber packing ratio: {fiber11_ratio:.1f}")
print(f"DNA per solenoid turn (6 nucleosomes): {dna_per_turn:.1f} nm")
print(f"Idealized 30 nm fiber packing ratio: {fiber30_ratio:.1f}")
print(f"Chromosome 1 contour length: {chr1_nm / 1e6:.1f} mm")
print(f"Metaphase packing ratio (10 um): {metaphase_ratio:,.0f}")
print(f"Diploid genome contour length: {genome_nm / 1e9:.2f} m")
print(f"Linear compaction into nucleus: {genome_nm / nucleus_nm:,.0f}")
```

**Output**



```
DNA per 200-bp repeat: 68.0 nm
Idealized 11 nm fiber packing ratio: 6.2
DNA per solenoid turn (6 nucleosomes): 408.0 nm
Idealized 30 nm fiber packing ratio: 37.1
Chromosome 1 contour length: 84.6 mm
Metaphase packing ratio (10 um): 8,465
Diploid genome contour length: 2.11 m
Linear compaction into nucleus: 351,333
```

These values are idealizations. Real nucleosome spacing, fiber geometry, and chromosome lengths vary, which is why textbooks round to about 6–7×, 40×, and 10,000×.

### Biological and Clinical Significance

- **Transcription**: promoter and enhancer accessibility is modulated by local compaction, but compaction alone does not determine expression. Transcription factors, pioneer factors, and 3D contacts also contribute.
- **Replication**: early- and late-replicating domains correlate broadly with open and compact chromatin.
- **DNA repair**: chromatin around double-strand breaks is remodeled, and γH2AX spreads over large domains. Compaction state influences repair pathway choice and efficiency.
- **X-chromosome inactivation**: one X chromosome in female mammalian cells becomes compacted into a Barr body, with macroH2A and H3K27me3 enrichment.
- **Cancer**: mutations in chromatin regulators (e.g., EZH2, SWI/SNF subunits, histone genes) alter compaction patterns. Histone deacetylase (HDAC) inhibitors such as vorinostat are used therapeutically to shift chromatin toward a more acetylated, open state.
- **Developmental disorders**: defects in cohesin and its regulators cause cohesinopathies such as Cornelia de Lange syndrome; defects in MeCP2 cause Rett syndrome.
- **Nuclear lamina**: laminopathies (e.g., Hutchinson–Gilford progeria) disrupt heterochromatin anchoring and nuclear architecture.

### Common Misconceptions

- **"All 30 nm fibers are real in cells."** The 30 nm fiber is well characterized in vitro, but its prevalence in vivo is debated.
- **"Heterochromatin is permanently silent and fixed."** Facultative heterochromatin is reversible, and even constitutive heterochromatin is dynamic at the molecular level.
- **"Compaction equals repression."** Compaction correlates with reduced accessibility, but some genes in compact regions can be expressed, and some open regions are silent.
- **"Mitotic chromosomes are just tightly packed interphase chromatin."** They have a distinct loop-array architecture built by condensin, with loss of interphase compartments and TADs.
- **"Histone acetylation always opens chromatin by charge alone."** Charge neutralization contributes, but reader proteins and downstream recruitment of remodelers also matter.

**Conclusion**

Chromatin compaction is a multi-scale, regulated process. At the smallest scale, nucleosomes wrap DNA and neutralize its charge. Histone tails, linker histones, PTMs, variants, and remodelers tune local folding. At larger scales, SMC complexes extrude loops, domains and compartments organize the genome, and condensin and topoisomerase II build mitotic chromosomes. Together these layers allow the genome to be both densely stored and dynamically accessible. Exact structures in vivo, especially of interphase fibers and phase-separated compartments, remain active research questions.

**Related Topics**

- Nucleosome structure and histone octamer assembly
- Histone post-translational modifications and the histone code
- Histone variants and chaperones
- ATP-dependent chromatin remodeling complexes
- Heterochromatin formation and HP1 biology
- Polycomb and Trithorax group proteins
- DNA methylation and epigenetic inheritance
- Topologically associating domains, CTCF, and cohesin
- Loop extrusion and SMC complex mechanics
- Mitotic chromosome structure and condensin
- Nuclear architecture, lamina, and nucleolar organization
- X-chromosome inactivation
- Chromatin accessibility assays (ATAC-seq, MNase-seq)
- Hi-C and Micro-C data analysis
- Epigenetic therapies (HDAC and EZH2 inhibitors)