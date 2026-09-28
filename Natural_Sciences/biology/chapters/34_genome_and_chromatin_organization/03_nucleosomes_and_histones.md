## Nucleosomes and Histones

### Overview

Nucleosomes are the fundamental repeating structural units of chromatin, formed by the wrapping of DNA around a core of histone proteins. This packaging mechanism allows eukaryotic genomes to be compacted efficiently within the nucleus while also serving as a dynamic regulatory platform that controls access to DNA for transcription, replication, and repair.

### Key Points

- A **nucleosome core particle** consists of ~146–147 bp of DNA wrapped ~1.65 times around a **histone octamer**.
- The histone octamer contains two copies each of four **core histones**: H2A, H2B, H3, and H4.
- **Linker DNA** and the linker histone **H1** connect and stabilize nucleosomes into higher-order chromatin fibers.
- Histones are subject to extensive **post-translational modifications (PTMs)** that regulate chromatin structure and gene expression.
- **Histone variants** replace canonical histones at specific genomic locations to confer specialized functions.
- **Chromatin remodeling complexes** use ATP hydrolysis to reposition, evict, or restructure nucleosomes.

### Histone Protein Family

| Histone | Copies per Octamer | Key Features |
| --- | --- | --- |
| H2A | 2 | Forms heterodimer with H2B; has multiple variants (H2A.X, H2A.Z) |
| H2B | 2 | Forms heterodimer with H2A |
| H3 | 2 | Forms heterodimer with H4; major site of regulatory PTMs; variant CENP-A at centromeres |
| H4 | 2 | Forms heterodimer with H3; most evolutionarily conserved histone |
| H1 | 1 (per nucleosome, not part of octamer) | Linker histone; stabilizes higher-order folding |

**Structural assembly:**

```mermaid
flowchart TD
    A["H3-H4 heterodimer"] --> C["(H3-H4)2 tetramer"]
    B1["H2A-H2B heterodimer"] --> C
    B2["H2A-H2B heterodimer"] --> C
    C --> D["Histone Octamer"]
    D --> E["+ 146-147 bp DNA wrapped ~1.65 turns"]
    E --> F["Nucleosome Core Particle"]
    F --> G["+ Linker DNA + Histone H1"]
    G --> H["Chromatosome"]
```

- Core histones share a conserved structural motif called the **histone fold** (three alpha helices connected by two loops), which mediates histone-histone dimerization and histone-DNA contacts.
- Assembly proceeds stepwise: an **(H3–H4)₂ tetramer** forms first and binds DNA, followed by association of two **H2A–H2B dimers** to complete the octamer.
- Each histone has a flexible, unstructured **N-terminal tail** that protrudes from the nucleosome core and is the primary site of PTMs.

### Nucleosome Core Particle Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 320">
<text x="200" y="20" text-anchor="middle" font-size="14" font-weight="bold">Histone Octamer Composition (svg_diagram)</text>
<circle cx="150" cy="150" r="35" fill="#f6ad55" stroke="#7b341e" stroke-width="2" />
<text x="150" y="154" text-anchor="middle" font-size="10">H3-H4</text>
<circle cx="220" cy="150" r="35" fill="#f6ad55" stroke="#7b341e" stroke-width="2" />
<text x="220" y="154" text-anchor="middle" font-size="10">H3-H4</text>
<circle cx="150" cy="90" r="30" fill="#90cdf4" stroke="#2c5282" stroke-width="2" />
<text x="150" y="94" text-anchor="middle" font-size="9">H2A-H2B</text>
<circle cx="220" cy="90" r="30" fill="#90cdf4" stroke="#2c5282" stroke-width="2" />
<text x="220" y="94" text-anchor="middle" font-size="9">H2A-H2B</text>
<path d="M 60 60 A 130 130 0 1 1 60 240" fill="none" stroke="#2f855a" stroke-width="6" />
<text x="30" y="60" font-size="10">DNA</text>
<text x="30" y="250" font-size="10">DNA</text>
<line x1="140" y1="110" x2="120" y2="60" stroke="#4a5568" stroke-width="2" />
<text x="90" y="50" font-size="9">N-terminal tail</text>
</svg>

**Key physical parameters:**

- DNA wrap length: ~146–147 bp per core particle
- Linker DNA length: ~20–80 bp (organism- and cell-type-dependent)
- Nucleosome repeat length (core + linker): typically ~165–200 bp
- Diameter of nucleosome core particle: ~10–11 nm

### Histone Post-Translational Modifications (PTMs)

Histone tails are modified by a range of enzymes, creating combinatorial marks that influence chromatin state. These modifications are interpreted by a "writer-reader-eraser" system.

| PTM Type | Writers | Erasers | Common Reader Domains |
| --- | --- | --- | --- |
| Acetylation | Histone acetyltransferases (HATs) | Histone deacetylases (HDACs) | Bromodomain |
| Methylation | Histone methyltransferases (HMTs) | Histone demethylases (HDMs) | Chromodomain, PHD finger, Tudor domain |
| Phosphorylation | Kinases (e.g., Aurora B) | Phosphatases | 14-3-3 domain |
| Ubiquitination | E3 ubiquitin ligases | Deubiquitinases (DUBs) | UIM domain |

**Representative marks and their functional associations:**

- **H3K4me3** — enriched at active gene promoters
- **H3K27ac** — marks active enhancers and promoters
- **H3K36me3** — found over actively transcribed gene bodies
- **H3K9me3** — associated with constitutive heterochromatin
- **H3K27me3** — deposited by Polycomb Repressive Complex 2 (PRC2); associated with facultative heterochromatin/gene repression
- **H3S10ph** — marks mitotic chromosome condensation
- **H4K16ac** — regulates higher-order chromatin compaction and is implicated in X-chromosome dosage compensation in *Drosophila*

**General mechanistic effects:**

- **Acetylation** neutralizes the positive charge of lysine residues, weakening histone-DNA and nucleosome-nucleosome interactions, generally correlating with a more open, accessible chromatin state.
- **Methylation** does not change charge and can be associated with either activation or repression depending on the specific residue and degree of methylation (mono-, di-, or tri-methylation).

[Inference] The "histone code" hypothesis — that combinations of PTMs are read in a combinatorial fashion to specify downstream outcomes — remains a widely used conceptual framework, though the extent to which marks act combinatorially versus as independent, redundant signals is still debated in the literature.

### Histone Variants

Histone variants are non-allelic isoforms that replace canonical histones at specific genomic loci, often deposited in a replication-independent manner.

| Variant | Replaces | Function |
| --- | --- | --- |
| H3.3 | H3 | Deposited at actively transcribed genes and regulatory regions independent of replication (via HIRA chaperone) |
| CENP-A (CenH3) | H3 | Defines centromere identity; essential for kinetochore assembly |
| H2A.Z | H2A | Found at promoters/enhancers; modulates nucleosome stability and transcriptional regulation |
| H2A.X | H2A | Phosphorylated (γH2AX) at DNA double-strand break sites; recruits repair machinery |
| macroH2A | H2A | Associated with transcriptional silencing; enriched on the inactive X chromosome |

### Histone Chaperones

Histone chaperones facilitate the assembly and disassembly of nucleosomes without ATP hydrolysis, preventing non-specific histone-DNA aggregation.

- **CAF-1 (Chromatin Assembly Factor 1)**: deposits canonical H3–H4 during replication-coupled nucleosome assembly.
- **HIRA**: deposits the variant H3.3 in a replication-independent manner.
- **NAP1**: shuttles H2A–H2B dimers.
- **ASF1**: an H3–H4 chaperone that hands off histones to CAF-1 or HIRA depending on context.

### Chromatin Remodeling Complexes

ATP-dependent chromatin remodelers reposition, evict, or exchange nucleosomes to regulate DNA accessibility.

| Family | Example Complex | Function |
| --- | --- | --- |
| SWI/SNF | BAF (mammalian) | Nucleosome ejection/sliding; opens chromatin for transcription |
| ISWI | NURF, ACF | Nucleosome spacing and assembly |
| CHD | NuRD | Nucleosome spacing; often coupled with HDAC activity |
| INO80/SWR1 | INO80, SWR1 | Histone variant exchange (e.g., H2A.Z deposition) |

**Mechanism (general):**

```mermaid
flowchart LR
    A["Closed/positioned nucleosome"] -->|"ATP-dependent remodeler binds"| B["DNA translocation around histone core"]
    B --> C["Nucleosome sliding, ejection, or variant exchange"]
    C --> D["Altered chromatin accessibility"]
```

### Nucleosome Positioning

- Nucleosome positioning across the genome is influenced by **DNA sequence** (e.g., AT-rich sequences facilitate bending), **chromatin remodelers**, and **transcription factor binding**.
- **Nucleosome-depleted regions (NDRs)** are commonly found at active promoters and enhancers, allowing transcription factor and RNA polymerase access.
- **Well-positioned arrays** of nucleosomes are often observed downstream of the transcription start site (TSS), with the **+1 nucleosome** playing a key role in regulating transcriptional initiation.

### Nucleosome Assembly During DNA Replication

During S phase, nucleosomes must be disassembled ahead of the replication fork and reassembled on both daughter strands.

- Parental histones (H3–H4 tetramers) are recycled and randomly distributed to daughter strands.
- New histones are synthesized and deposited by **CAF-1**, using newly synthesized H3.1/H3.2–H4.
- This process must faithfully propagate epigenetic marks to maintain cell-type-specific gene expression patterns across cell divisions. [Inference] The precise molecular mechanisms ensuring accurate epigenetic inheritance through replication remain an active area of investigation, with multiple models proposed for how parental histone marks template modification of newly deposited histones.

### Techniques for Studying Nucleosomes and Histones

- **MNase-seq (Micrococcal Nuclease digestion + sequencing)**: maps nucleosome positions genome-wide by digesting linker DNA and sequencing protected core particle DNA.
- **ChIP-seq**: maps genome-wide distribution of specific histone modifications or variants using modification-specific antibodies.
- **ATAC-seq**: identifies regions of open/accessible chromatin (nucleosome-depleted regions).
- **X-ray crystallography**: the original method (Luger et al., 1997) that resolved the nucleosome core particle structure at atomic resolution.
- **Cryo-EM**: increasingly used to resolve higher-order chromatin fiber structures and remodeler-nucleosome complexes.

[Unverified] Specific quantitative parameters such as exact linker DNA lengths, nucleosome repeat lengths, and remodeler kinetics vary by species, cell type, and genomic locus, and should be treated as context-dependent rather than universal constants.

### Related Topics

- Chromatin remodeling complex mechanisms and ATPase motor function
- The histone code hypothesis and combinatorial PTM signaling
- Epigenetic inheritance and histone mark propagation through replication
- Polycomb and Trithorax group protein complexes
- Higher-order chromatin folding (30 nm fiber debate, chromatin loops, TADs)
- Centromere identity and CENP-A nucleosome structure
- Histone chaperone networks and replication-coupled/independent assembly
- DNA methylation and its crosstalk with histone modifications