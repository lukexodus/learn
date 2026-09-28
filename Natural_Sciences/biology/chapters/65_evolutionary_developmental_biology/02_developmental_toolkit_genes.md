## Developmental Toolkit Genes


### Overview

**Developmental toolkit genes** are a relatively small set of highly conserved genes that control the formation and patterning of animal bodies, organs, and appendages. They encode **transcription factors** and **components of signaling pathways** that are deployed repeatedly, in different times and places, to build very different morphologies. The term was popularized by Sean Carroll, Jennifer Grenier, and Scott Weatherbee in *From DNA to Diversity* (2001, 2nd ed. 2005), which synthesized the central finding of evolutionary developmental biology (evo-devo): **morphological diversity arises largely from changes in how a shared genetic toolkit is regulated and deployed, not from wholesale changes in the toolkit itself.**

The toolkit concept resolved an early puzzle of the genomic era. Animals as different as flies, mice, and worms were found to use homologous genes to specify body axes, eyes, hearts, and limbs, even where the resulting structures are not homologous in the classical morphological sense.

**Key Points**

- The toolkit consists mainly of **transcription factor families** (Hox, Pax, Sox, T-box, Nkx, Fox, bHLH, and others) and **signaling pathways** (Wnt, Hedgehog, TGF-β/BMP, Notch, FGF, and receptor tyrosine kinase pathways, plus nuclear hormone receptors).
- Toolkit genes are **pleiotropic**: the same gene functions in many tissues and stages, so mutations in its coding sequence are often deleterious.
- Morphological change therefore tends to arise through **cis-regulatory evolution** (changes in enhancers), which can modify a gene's expression in one context without disrupting others. [Inference] This is a widely held but debated view; coding changes contribute in some cases, and the relative balance varies by gene and lineage.
- Most toolkit gene families **predate the origin of bilaterians**, and many predate animals.

---

### Foundational Concepts

#### Definitions

| Term | Meaning |
| --- | --- |
| **Toolkit gene** | A conserved regulatory gene (transcription factor or signaling component) used repeatedly to pattern animal development |
| **Realizator (effector) gene** | A downstream gene encoding structural, enzymatic, or cell-biological products that execute the differentiation program |
| **Selector gene** | A regulatory gene that specifies the identity of a group of cells or a body region |
| **Gene regulatory network (GRN)** | A directed network of regulatory interactions (transcription factors, enhancers, signaling inputs) governing a developmental process |
| **Cis-regulatory element (CRE)** | Non-coding DNA (enhancer, silencer, insulator, promoter) that controls when, where, and how much a gene is expressed |
| **Kernel** | A highly conserved, recursively wired GRN subcircuit that is resistant to change and required for a body part (Davidson and Erwin) |
| **Deep homology** | Sharing of ancient genetic regulatory circuits in the development of structures that are not homologous morphologically (Shubin, Tabin, and Carroll) |
| **Co-option (recruitment)** | Deployment of an existing gene or circuit in a new developmental context |
| **Pleiotropy** | A single gene affecting multiple traits or being used in multiple contexts |

#### The Genetic Toolkit Paradox

Early molecular genetics anticipated that very different animal forms would need very different sets of genes. Instead, comparative genomics showed that:

- Human, mouse, fly, and worm share most major developmental regulator families.
- Genome size and gene number correlate only weakly with morphological complexity.
- The number of protein-coding genes in humans (roughly 20,000) is similar in order of magnitude to that of the nematode *Caenorhabditis elegans* (roughly 20,000) and comparable to many other animals.

This is the "toolkit paradox": similar toolkits yield very different animals. The proposed resolution is that **the combinatorics and regulation of the toolkit**, not the gene list, differ between lineages.

---

### Major Classes of Toolkit Genes

#### Transcription Factor Families

| Family | Key Feature | Representative Roles |
| --- | --- | --- |
| **Hox (ANTP class homeobox)** | Homeodomain; clustered; colinear | Anterior-posterior identity, limb and axial patterning |
| **Other homeobox genes** (*Dlx*, *Emx*, *Otx*, *Pax*-paired class with homeobox, *Six*, *LIM*) | Homeodomain | Head, forebrain, appendages, sensory organs |
| **Pax** | Paired domain (plus paired-type homeodomain in some) | *Pax6* in eye and neural development; *Pax2/5/8*, *Pax3/7* in kidney, ear, and muscle |
| **Sox** | HMG-box | *SoxB1* in neural development, *SoxE* in neural crest, *Sox9* in cartilage and testis |
| **T-box (Tbx)** | T-box DNA-binding domain | *Brachyury (T)* in mesoderm and notochord; *Tbx5* in forelimb and heart |
| **Nkx** | Homeodomain (NK class) | *Nkx2.5 / tinman* in heart |
| **Fox (forkhead)** | Winged-helix DNA-binding domain | *FoxA* in endoderm; *FoxP2* in neural circuits |
| **bHLH** | Basic helix-loop-helix | *MyoD* in muscle; proneural genes (*achaete-scute*, *atonal*) in neurogenesis |
| **GATA** | Zinc finger | Endoderm, heart, and hematopoietic development |
| **Zinc-finger (Snail, Krüppel, Zic)** | C2H2 zinc fingers | Epithelial-mesenchymal transition, gap gene function |
| **Nuclear receptors** | Ligand-activated | Hormone-regulated development and metamorphosis |

#### Signaling Pathways

| Pathway | Core Components | Typical Developmental Roles |
| --- | --- | --- |
| **Wnt/β-catenin** | Wnt ligands, Frizzled, LRP5/6, β-catenin, TCF/LEF | Axis specification, posterior patterning, stem cell maintenance |
| **Hedgehog (Hh)** | Hh ligands, Patched, Smoothened, Gli/Ci | Segment polarity (fly), neural tube patterning, limb polarity (Shh) |
| **TGF-β / BMP** | BMP/Dpp ligands, receptors, SMADs | Dorsoventral axis, bone and joint formation, gastrulation |
| **Notch** | Delta/Serrate ligands, Notch receptor, CSL | Lateral inhibition, boundary formation, cell fate decisions |
| **FGF / RTK–Ras–MAPK** | FGF ligands, FGFR, Ras, ERK | Limb outgrowth, mesoderm induction, branching morphogenesis |
| **JAK/STAT, Hippo, EGFR** | Various | Growth control, cell proliferation, tissue size |

```mermaid
flowchart TD
    A[Developmental toolkit] --> B[Transcription factors]
    A --> C[Signaling pathways]
    A --> D[Chromatin and epigenetic regulators]
    B --> B1[Hox and homeobox]
    B --> B2[Pax and Sox]
    B --> B3[T-box, Fox, GATA, bHLH]
    C --> C1[Wnt and Hedgehog]
    C --> C2[BMP/TGF-beta and Notch]
    C --> C3[FGF and RTK/MAPK]
    D --> D1[Polycomb and Trithorax]
    D --> D2[Histone modifiers and remodelers]
```

---

### Regulatory Architecture

#### Modularity of Cis-Regulatory Elements

Toolkit genes typically have **multiple, semi-independent enhancers**, each driving expression in a specific tissue, time, or region. This **modular** organization allows evolutionary tinkering with one expression domain without altering others.

**Example: *even-skipped* stripe 2 enhancer (*Drosophila*)**

A compact enhancer of about 500 bp integrates inputs from maternal and gap gene proteins (Bicoid, Hunchback as activators; Giant and Krüppel as repressors) to produce a single stripe of *even-skipped* expression in the blastoderm. It demonstrates how combinatorial binding of transcription factors defines a precise spatial domain, and it has been a model for studies of enhancer evolution and **binding-site turnover** in *Drosophila* species.

#### Enhancer Logic

Enhancer activity can be modeled as a function of transcription factor concentrations. A simple thermodynamic model expresses the probability that an enhancer is active in terms of binding energies:

$$P_{\text{active}} = \frac{\sum_{s \in \mathcal{A}} e^{-\Delta G_s / RT}}{\sum_{s \in \mathcal{S}} e^{-\Delta G_s / RT}}$$

where $\mathcal{S}$ is the set of all configurational states of transcription factor occupancy, $\mathcal{A}$ is the subset of states that permit activation, $\Delta G_s$ is the free energy of state $s$, $R$ is the gas constant, and $T$ is temperature. [Inference] Such models capture qualitative behavior in well-studied enhancers but are simplifications, and parameter estimates vary among systems.

#### Shadow Enhancers and Robustness

**Shadow enhancers** are additional enhancers that drive overlapping expression of the same gene. They buffer expression against genetic and environmental perturbations and provide redundancy that allows one enhancer to evolve while the other maintains function.

#### Gene Regulatory Networks and Kernels

GRNs are organized hierarchically. The **kernel** concept proposes that certain core subcircuits are highly conserved because changes would disrupt development of an essential body part, whereas peripheral "differentiation gene batteries" can evolve more freely. [Inference] The extent to which kernels are truly evolutionarily frozen, and how many exist, remains debated.

| GRN Layer | Function | Evolutionary Flexibility |
| --- | --- | --- |
| **Upstream inputs (signals, maternal factors)** | Provide positional information | Variable |
| **Kernel (core regulators)** | Specify the body part or cell type | Low (highly conserved) |
| **Plug-ins** | Recurrent subcircuits (for example, a signaling cassette) that can be attached in different contexts | Moderate |
| **Input-output switches** | Link toolkit signals to specific responses | Moderate |
| **Differentiation gene batteries** | Structural genes for the final cell phenotype | High |

---

### Mechanisms of Evolutionary Change in Toolkit Deployment

Carroll and others classify changes in the use of toolkit genes into several categories, often described as forms of **developmental system drift** and **regulatory evolution**.

| Mechanism | Description | Example |
| --- | --- | --- |
| **Heterotopy** | Change in the spatial location of expression | Shifts in Hox boundaries changing vertebral identity |
| **Heterochrony** | Change in the timing of expression | Timing changes in growth-factor expression influencing organ size |
| **Heterometry** | Change in expression level | Differences in *Bmp4* expression levels associated with beak depth in Darwin's finches (*Geospiza*) |
| **Heterotypy** | Change in the protein product's activity | *Ubx* protein changes contributing to loss of abdominal limbs in insects |
| **Co-option** | Recruitment of a gene or circuit into a new context | Recruitment of wing patterning genes for butterfly eyespots |
| **Gene duplication and divergence** | Duplicates acquire new regulatory or functional roles | Vertebrate Hox and Pax family expansion |
| **Loss of regulatory elements** | Deletion of an enhancer removes a trait | Loss of a *Pitx1* enhancer in freshwater sticklebacks |

#### Case Studies

##### Pelvic Reduction in Sticklebacks (*Gasterosteus aculeatus*)

Many freshwater populations of threespine stickleback have lost the pelvic spines that are present in marine ancestors. QTL mapping and genomic analysis linked the reduction to the ***Pitx1* locus**. The *Pitx1* coding sequence is intact, but a **tissue-specific enhancer** driving hindlimb (pelvic) expression is deleted, while expression in the jaw and other tissues is retained. This is a frequently cited example of **cis-regulatory evolution** producing a large morphological change in natural populations, and it has been observed to occur repeatedly in independent populations (the enhancer region is prone to deletion). Details of the molecular mechanism and its frequency across populations should be checked against primary literature, as interpretations continue to be refined.

##### Beak Shape in Darwin's Finches

Variation in beak depth and width correlates with expression of ***Bmp4*** and ***calmodulin*** in the developing beak primordia. Experimentally increasing Bmp4 expression in chicken embryos produced deeper, broader beaks. [Inference] This supports a role for heterometric and heterochronic changes in signaling for beak evolution, though the genetic basis in natural finch populations includes additional loci (for example, *ALX1* variants have been associated with beak shape).

##### Pigmentation Evolution in *Drosophila*

Pigmentation patterns, such as abdominal and wing spots, evolve through changes in cis-regulatory elements of toolkit and effector genes:

- ***yellow*** regulatory changes produce different pigmentation patterns among species.
- The **wing spot** of *Drosophila biarmipes* arose by the evolution of a *yellow* enhancer that responds to the wing patterning network.
- Abdominal pigmentation differences between species involve the ***bab*** (*bric-à-brac*) and ***tan*** loci, and the sex-limited pigmentation in some species is controlled by Hox (*Abd-B*) and *doublesex* regulation.

These examples show co-option of existing regulatory inputs by newly evolved enhancers of effector genes.

##### Butterfly Wing Patterns

The evolution of butterfly wing color patterns involves several toolkit genes:

- ***optix*** (a homeobox gene) regulates red and orange pigmentation patterns across *Heliconius* species.
- ***WntA*** (a Wnt ligand) shapes pattern elements in wing color.
- ***cortex*** and other loci within supergene-like regions associate with mimicry pattern differences.
- Eyespot formation in *Bicyclus anynana* and related butterflies involves co-option of genes such as *Distal-less*, *Notch*, and *engrailed* in a new context. [Inference] The precise evolutionary origin of eyespots, and the degree to which they reuse a pre-existing appendage-patterning network, remains an area of active investigation.

##### Eye Development and *Pax6*

*Pax6* (*eyeless* in *Drosophila*) is required for eye development across bilaterians. Ectopic expression of mouse *Pax6* in *Drosophila* imaginal discs can induce ectopic eyes, which are fly eyes rather than mouse eyes. This led to the hypothesis of a **monophyletic origin** of eyes with a common ancestral photoreceptive system regulated by *Pax6*. [Inference] Many researchers now favor a view in which *Pax6* was co-opted early for photoreceptor-associated development, and that the diverse eye types evolved subsequently, with the exact ancestral state still debated.

##### Heart Development and *Nkx2.5 / tinman*

The *Drosophila* gene *tinman* is required for the formation of the dorsal vessel (the fly's heart-like organ), and its vertebrate homologs (*Nkx2-5* and related genes) are required for heart development. Conservation of *Nkx2-5* function, together with *GATA*, *Tbx*, and *Hand* genes, indicates a conserved cardiogenic gene network, even though the fly dorsal vessel and vertebrate heart differ greatly in structure. This is an example of **deep homology** in a regulatory circuit.

##### Appendage Development and *Distal-less*

*Distal-less* (*Dll*, vertebrate *Dlx*) marks the distal domain of appendages in arthropods, and its homologs are expressed in the distal parts of vertebrate limbs, fish fins, polychaete parapodia, and echinoderm tube feet. This pattern suggests an ancient role of the gene in outgrowth of body wall appendages, with cases of independent deployment in analogous structures.

---

### Deep Homology

The term **deep homology** (Shubin, Tabin, Carroll, 2009) describes the observation that structures that are not homologous as anatomical organs (for example, the insect wing and the vertebrate limb) can share homologous regulatory genes and circuits inherited from a distant common ancestor.

| Feature | Anatomical Homology | Deep Homology |
| --- | --- | --- |
| Comparison level | Organs or structures | Genetic regulatory circuits and cell types |
| Requirement | Same structure in common ancestor | Shared genetic program, not necessarily the same structure |
| Example | Tetrapod forelimb and bat wing | Insect and vertebrate appendage outgrowth pathways (*Dll/Dlx*, *Wnt*, *FGF*) |

**Key Points**

- Deep homology suggests that the ancestral bilaterian genome already encoded much of the genetic machinery later redeployed in diverse structures.
- It complicates the definition of "homology" and encourages comparison at the level of cell types and regulatory circuits.
- It does not imply that all uses of a toolkit gene are inherited from a shared ancestral use; **co-option** and **convergence** are also invoked to explain patterns of shared gene use. Distinguishing these possibilities requires phylogenetic and functional analysis.

---

### Origins of the Toolkit

#### Pre-Bilaterian Origins

Genome sequencing of non-bilaterian animals and their relatives has shown that many toolkit gene families are older than bilaterians:

| Lineage | Toolkit Features |
| --- | --- |
| **Choanoflagellates** (closest unicellular relatives of animals) | Tyrosine kinases, cadherins, and other signaling and adhesion components; few of the canonical developmental transcription factors |
| **Sponges (Porifera)** | Many signaling pathways and transcription factor families, though generally fewer of the Hox-related genes |
| **Placozoa (*Trichoplax*)** | Small genome with homeobox genes (for example, *Trox-2*) and several signaling pathways |
| **Cnidaria (*Nematostella*, *Hydra*)** | Rich toolkit, including Wnt, TGF-β, Hox-like and ParaHox-like genes, Sox, Fox, T-box, and Notch |
| **Ctenophora** | Reduced toolkit in some respects; their phylogenetic position (sister to all other animals or to Cnidaria plus Bilateria) is debated |

[Inference] The relationship among the earliest-diverging animal lineages, including the placement of sponges and ctenophores, remains contested, which affects reconstruction of the ancestral animal toolkit.

#### Expansion Through Duplication

- Whole-genome duplications in the vertebrate lineage expanded families such as Hox, Pax, Sox, Fox, and Wnt, providing raw material for new regulatory functions.
- Tandem and segmental duplications generated clustered families (for example, *Hox* and *ParaHox*, *Wnt* clusters).
- Gene losses in some lineages simplified toolkits (for example, extensive loss of Hox genes in some nematodes and tunicates).

#### Toolkit Innovation

New non-coding elements, new domain combinations, and new regulatory linkages contribute to lineage-specific innovation:

- **Conserved non-coding elements (CNEs)** and **ultraconserved elements** are often enhancers of developmental genes and are enriched near toolkit genes.
- **Transposable element** exaptation can supply new enhancers and regulatory sequences. [Inference] The contribution of TE-derived elements to the origin of novel regulatory elements is well documented in some lineages, but its overall importance varies among genomes.

---

### Methods for Studying Toolkit Genes

| Approach | Purpose |
| --- | --- |
| **Comparative genomics** | Identify orthologs and paralogs, gene family expansions and losses, and CNEs |
| **In situ hybridization / HCR / immunostaining** | Map expression domains across species |
| **Single-cell RNA-seq and spatial transcriptomics** | Characterize cell types, GRN states, and expression atlases |
| **ATAC-seq, ChIP-seq, CUT&RUN/Tag** | Map chromatin accessibility and transcription factor binding |
| **Massively parallel reporter assays (MPRA)** | Test regulatory activity of many sequences |
| **Transgenic reporter assays** | Test enhancer activity in vivo across species |
| **CRISPR/Cas9 genome editing** | Knock out genes or delete enhancers, and introduce specific variants |
| **Morpholinos, RNAi, dominant-negative constructs** | Perturb gene function in non-model organisms |
| **QTL mapping and association studies** | Link natural variation to toolkit loci |
| **GRN modeling and perturbation analysis** | Reconstruct and test network architectures |

#### Example: Identifying Candidate Developmental Enhancers (Sketch)

```bash
# 1. Call accessible chromatin regions from ATAC-seq
macs3 callpeak -t atac_treated.bam -f BAMPE -g mm --nomodel -n atac_peaks

# 2. Intersect with conserved non-coding elements and toolkit gene neighborhoods
bedtools intersect -a atac_peaks_peaks.narrowPeak -b conserved_elements.bed > candidate_enhancers.bed

# 3. Annotate nearest genes
bedtools closest -a candidate_enhancers.bed -b toolkit_genes.bed -d > enhancer_gene_pairs.tsv
```

**Output**

The workflow yields a table of open chromatin regions overlapping conserved elements, paired with the nearest toolkit gene. Nearest-gene assignment is a heuristic; enhancers often regulate distant genes across intervening loci, so candidate links require confirmation with chromatin conformation data (for example, Hi-C, 4C, or Capture-C) and functional tests (reporter assays or CRISPR deletion). Tool options and defaults may vary by version.

#### Example: Testing for Enhancer Activity Differences (Conceptual)

To compare enhancer activity between orthologous sequences from two species, one can measure reporter expression normalized to a control. A simple log-ratio effect size is:

$$\Delta = \log_2\left(\frac{A_{\text{sp1}}}{A_{\text{sp2}}}\right)$$

where $A_{\text{sp1}}$ and $A_{\text{sp2}}$ are the normalized activities of the enhancer variants from species 1 and 2. Values away from zero indicate divergence in regulatory activity, and replication and appropriate statistical testing are required to interpret the differences.

---

### Illustration: Modular Enhancers and Pleiotropy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 320" role="img" aria-label="A toolkit gene with modular enhancers each driving expression in a different tissue">
<title>Modular Enhancers of a Toolkit Gene (svg_diagram)</title>
<rect width="660" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="330" y="24" text-anchor="middle" font-family="Arial" font-size="15" font-weight="bold">Modular Enhancers of a Toolkit Gene (svg_diagram)</text>

<line x1="40" y1="110" x2="620" y2="110" stroke="#333" stroke-width="3" />
<rect x="450" y="98" width="70" height="24" fill="#4c78a8" stroke="#333" />
<text x="485" y="115" text-anchor="middle" font-family="Arial" font-size="12" fill="#fff">Toolkit gene</text>

<rect x="70" y="92" width="60" height="36" fill="#f58518" stroke="#333" />
<text x="100" y="114" text-anchor="middle" font-family="Arial" font-size="12">Enh A</text>
<rect x="170" y="92" width="60" height="36" fill="#54a24b" stroke="#333" />
<text x="200" y="114" text-anchor="middle" font-family="Arial" font-size="12">Enh B</text>
<rect x="270" y="92" width="60" height="36" fill="#e45756" stroke="#333" />
<text x="300" y="114" text-anchor="middle" font-family="Arial" font-size="12">Enh C</text>
<rect x="370" y="92" width="60" height="36" fill="#b279a2" stroke="#333" />
<text x="400" y="114" text-anchor="middle" font-family="Arial" font-size="12">Enh D</text>

<line x1="100" y1="128" x2="100" y2="190" stroke="#666" stroke-dasharray="4,3" />
<line x1="200" y1="128" x2="200" y2="190" stroke="#666" stroke-dasharray="4,3" />
<line x1="300" y1="128" x2="300" y2="190" stroke="#666" stroke-dasharray="4,3" />
<line x1="400" y1="128" x2="400" y2="190" stroke="#666" stroke-dasharray="4,3" />
<rect x="50" y="190" width="100" height="40" fill="#fde2c0" stroke="#333" />
<text x="100" y="215" text-anchor="middle" font-family="Arial" font-size="12">Limb bud</text>
<rect x="150" y="190" width="100" height="40" fill="#cfe8cb" stroke="#333" />
<text x="200" y="215" text-anchor="middle" font-family="Arial" font-size="12">Jaw</text>
<rect x="250" y="190" width="100" height="40" fill="#f6c7c6" stroke="#333" />
<text x="300" y="215" text-anchor="middle" font-family="Arial" font-size="12">Heart</text>
<rect x="350" y="190" width="100" height="40" fill="#e3cfe0" stroke="#333" />
<text x="400" y="215" text-anchor="middle" font-family="Arial" font-size="12">Neural tube</text>

<line x1="70" y1="90" x2="130" y2="130" stroke="#d1242f" stroke-width="3" />
<line x1="130" y1="90" x2="70" y2="130" stroke="#d1242f" stroke-width="3" />
<text x="330" y="275" text-anchor="middle" font-family="Arial" font-size="12">Deleting Enh A (red X) removes expression only in the limb bud,</text>
<text x="330" y="293" text-anchor="middle" font-family="Arial" font-size="12">whereas a coding mutation in the gene would affect all four tissues.</text>
</svg>

---

### Constraints and Debates

- **Coding vs. cis-regulatory evolution**: The claim that cis-regulatory changes dominate morphological evolution has been challenged (for example, by Hoekstra and Coyne, 2007). A balanced view holds that both types contribute, with the relative importance depending on pleiotropy, gene function, and the timescale considered.
- **Toolkit versus network**: Critics note that focusing on individual genes can obscure the importance of network structure, dynamics, and cellular context. GRN-level and systems-level approaches address this.
- **Developmental system drift**: Conserved phenotypes can be built by divergent regulatory mechanisms, so conservation of a trait does not guarantee conservation of its underlying network. This complicates inferences of homology at the gene level.
- **Toolkit size and definition**: There is no agreed definitive list of toolkit genes, and boundaries are fuzzy. [Inference] Estimates of toolkit size depend on the definition used and the taxa surveyed.
- **Toolkit and the Cambrian explosion**: The toolkit predates the Cambrian, so the appearance of new body plans is not explained by toolkit origin alone. Ecological opportunity, developmental network evolution, and environmental changes are also proposed.

---

### Common Pitfalls and Caveats

- **Expression conservation ≠ functional conservation.** Similar expression patterns do not prove that orthologs perform equivalent functions.
- **Sequence conservation ≠ constraint on every region.** Conserved non-coding elements are informative, but many functional enhancers show little sequence conservation and require functional assays to detect.
- **Ectopic-expression experiments have limits.** Gain-of-function experiments (for example, ectopic *Pax6*) show sufficiency in a given context and do not by themselves establish evolutionary origins.
- **Nearest-gene assumptions.** Assigning enhancers to the nearest gene is unreliable in many cases.
- **Overinterpreting "master regulators."** Terms such as "master control gene" can mislead; most toolkit genes act within networks and depend on context and cofactors.
- **Adaptive storytelling.** Correlation between a regulatory change and a morphological difference requires functional tests to demonstrate causation.

Results described here may vary by species, tissue, developmental stage, and experimental method.

---

**Conclusion**

Developmental toolkit genes form a conserved set of transcription factors and signaling pathways that build animal bodies. Their pleiotropy and deep conservation constrain evolution of their protein sequences, while modular cis-regulatory elements provide a flexible substrate for changes in the timing, location, and level of expression. Through heterotopy, heterochrony, heterometry, heterotypy, co-option, and gene duplication, the same toolkit has been redeployed to generate the diversity of animal form. Understanding how gene regulatory networks are wired, and how that wiring evolves, is central to explaining the relationship between genotype and morphological change.

**Related Topics**

- Hox Genes and the Evolution of Body Plans
- Gene Regulatory Network Evolution and Kernels
- Enhancer Evolution and Binding-Site Turnover
- Cis-Regulatory Evolution vs. Coding Sequence Evolution
- Deep Homology and Co-option
- Conserved Non-Coding Elements and Ultraconserved Regions
- Signaling Pathway Evolution (Wnt, Hedgehog, BMP, Notch, FGF)
- Genome Duplication and Toolkit Expansion
- Developmental System Drift
- Evolution of Pigmentation and Wing Patterns
- Single-Cell Approaches to Evo-Devo