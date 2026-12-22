## Eukaryotic Genome Organization


### Overview and Scope

**Eukaryotic genome organization** describes how the genetic material of eukaryotes is divided among chromosomes, packaged with histones into chromatin, arranged inside a membrane-bound nucleus, and partitioned into genes, regulatory sequences, repeats, and other DNA. It includes the nuclear genome and the organellar genomes of mitochondria and plastids.

Eukaryotic genomes differ from prokaryotic genomes in several ways:

- DNA is **linear**, divided among multiple chromosomes, and capped by telomeres.
- DNA is packaged into **nucleosomes** and higher-order chromatin, and enclosed in a **nuclear envelope**.
- Replication starts at **many origins** per chromosome.
- Genes usually contain **introns**, and transcription (nucleus) is separated from translation (cytoplasm).
- Genome size varies by more than four orders of magnitude and is largely decoupled from gene number, mainly because of repetitive DNA and polyploidy.

**Key Points**

- Genome size does not predict organismal complexity (the **C-value enigma**). Most of the variation is non-coding DNA, especially transposable elements.
- DNA is compacted about 7-fold at the nucleosome level, and a metaphase chromosome reaches roughly 10,000-fold compaction relative to the extended DNA.
- Functional chromosomal elements are centromeres, telomeres, and replication origins. Each has characteristic sequences and chromatin.
- Genes are interrupted by introns, controlled by distal enhancers, and often organized into families and clusters.
- The nucleus is organized in three dimensions: chromosome territories, A/B compartments, topologically associating domains (TADs), and chromatin loops.
- Complete telomere-to-telomere human assemblies, pangenomes, and long-read sequencing have revealed previously inaccessible repeat-rich regions such as centromeres.

### Genome Size and the C-Value Enigma

The **C-value** is the haploid nuclear DNA content of a species, expressed in picograms (pg) or base pairs. Conversion between the two is approximately:

$$N_{bp} \approx 0.978 \times 10^{9} \times C$$

where $C$ is in pg. A 3.1 Gb genome therefore corresponds to a C-value of about 3.17 pg.

The **C-value enigma** is the observation that genome size varies enormously among organisms of comparable complexity. Closely related species can differ many-fold in DNA content (for example, among salamanders, lungfish, and flowering plants), and some single-celled organisms or plants carry far more DNA than humans.

| Organism | Group | Genome Size (approx.) | Haploid Chromosome Number ($n$) | Protein-Coding Genes (approx.) | Notes |
| --- | --- | --- | --- | --- | --- |
| *Encephalitozoon cuniculi* | Microsporidian (parasite) | 2.9 Mb | 11 | ~2,000 | Among the smallest known eukaryotic nuclear genomes |
| *Plasmodium falciparum* | Apicomplexan | 23 Mb | 14 | ~5,300 | Extremely AT-rich (~80% AT) |
| *Saccharomyces cerevisiae* | Budding yeast | 12 Mb | 16 | ~6,000 | Compact, ~70% coding, few introns |
| *Schizosaccharomyces pombe* | Fission yeast | 12.6 Mb | 3 | ~5,100 | Regional centromeres |
| *Caenorhabditis elegans* | Nematode | 100 Mb | 6 | ~20,000 | Holocentric chromosomes |
| *Arabidopsis thaliana* | Plant | ~135 Mb | 5 | ~27,000 | Compact plant genome |
| *Drosophila melanogaster* | Insect | ~140 Mb (~120 Mb euchromatic) | 4 | ~14,000 | Polytene chromosomes in salivary glands |
| *Takifugu rubripes* | Pufferfish | ~390 Mb | 22 | ~20,000 | Compact vertebrate genome with short introns |
| *Mus musculus* | Mouse | ~2.7 Gb | 20 | ~22,000 |  |
| *Homo sapiens* | Human | ~3.1 Gb | 23 | ~20,000 | Roughly 1.5% protein-coding |
| *Zea mays* (maize) | Plant | ~2.3 Gb | 10 | ~39,000 | Majority transposable elements |
| *Triticum aestivum* (bread wheat) | Plant | ~15 Gb | 21 | ~107,000 (high-confidence) | Allohexaploid ($2n = 6x = 42$) |
| *Paris japonica* | Plant | ~149 Gb (reported) | 20 | Not well characterized | Reported as the largest measured plant genome |

Values are approximate and differ by assembly version and annotation method.

#### Correlates and Drivers of Genome Size

- **Gene number** accounts for only a small share of variation across eukaryotes. Gene density (genes per Mb) declines as genomes expand: roughly 500 genes per Mb in budding yeast versus about 6-7 per Mb in humans.
- The **nucleotypic hypothesis** proposes that bulk DNA content has effects independent of its sequence. DNA content correlates positively with nuclear volume, cell size, and cell-cycle duration in many lineages.
- **Transposable element proliferation** and **whole-genome duplication (WGD)** are major mechanisms of expansion. Deletion bias (loss of DNA through unequal recombination and small deletions) acts in the opposite direction.
- The **mutational hazard hypothesis** proposes that species with small effective population size accumulate excess non-coding DNA because selection is too weak to remove slightly deleterious insertions [a leading but debated explanation].

### Genome Composition

```mermaid
flowchart TD
    G["Nuclear genome"] --> P["Protein-coding genes and regulatory sequences"]
    G --> N["Non-coding genes: rRNA, tRNA, snRNA, miRNA, lncRNA"]
    G --> R["Repetitive DNA"]
    G --> U["Unique intergenic and unclassified DNA"]
    R --> T["Tandem repeats: satellites, minisatellites, microsatellites"]
    R --> I["Interspersed repeats: LINE, SINE, LTR, DNA transposons"]
    R --> S["Segmental duplications"]
```

#### Approximate Composition of the Human Genome

| Component | Approximate Fraction | Notes |
| --- | --- | --- |
| Protein-coding exons | ~1-2% | Around 20,000 protein-coding genes |
| Introns and untranslated regions | ~25-30% | Genic region (exons plus introns) covers roughly a third of the genome |
| LINEs | ~20% | Mostly LINE-1 (~17%) |
| SINEs | ~13% | Mostly Alu elements (~10%) |
| LTR retrotransposons (including endogenous retroviruses) | ~8% |  |
| DNA transposons | ~3% | None known to be active in humans |
| Satellite and other tandem repeats | ~6-8% | Larger share in telomere-to-telomere assemblies |
| Segmental duplications | ~5% | Defined as segments of at least 1 kb with at least 90% identity |
| Unique, non-repeat intergenic DNA | Remainder | Includes regulatory elements |

Total interspersed repeat content is roughly half of the genome, and repeat estimates increase in assemblies that resolve centromeres and other highly repetitive regions.

#### Functional Fraction

The share of the genome that is "functional" depends on the definition used:

- **Evolutionary constraint.** Comparative genomics suggests roughly 5-10% of the human genome is under purifying selection.
- **Biochemical activity.** Large-scale projects such as ENCODE reported that a much larger fraction (up to about 80%) shows at least one biochemical signature such as transcription, histone marks, or protein binding.
- Biochemical activity does not necessarily imply selected function, so the two figures measure different things and the estimate of functional DNA remains debated.

### Chromosome Number, Ploidy, and Karyotype

The **karyotype** is the complete set of chromosomes of a cell, characterized by number, size, and shape (centromere position). **Ploidy** is the number of complete chromosome sets. By convention, $x$ is the basic (monoploid) number and $n$ is the number in a gamete. Diploids have $2n = 2x$, and bread wheat has $2n = 6x = 42$.

| Species | Diploid Number ($2n$) | Notes |
| --- | --- | --- |
| Indian muntjac (*Muntiacus muntjak*) | 6 (female), 7 (male) | Very low number with large chromosomes |
| *Drosophila melanogaster* | 8 |  |
| *Arabidopsis thaliana* | 10 |  |
| *Zea mays* | 20 |  |
| *Mus musculus* | 40 | Acrocentric chromosomes |
| *Homo sapiens* | 46 | Human chromosome 2 arose by fusion of two ancestral ape chromosomes |
| *Pan troglodytes* | 48 |  |
| *Canis familiaris* | 78 |  |
| *Ophioglossum reticulatum* (fern) | ~1,260 (reported) | Among the highest chromosome numbers reported |

Chromosome number is a poor predictor of genome size or gene number.

#### Chromosome Morphology

Chromosomes are classified by centromere position: **metacentric** (central), **submetacentric**, **acrocentric** (near one end), and **telocentric** (terminal). Standard nomenclature labels the short arm **p** and the long arm **q**. In humans, the five acrocentric chromosomes (13, 14, 15, 21, 22) carry the ribosomal DNA arrays that form nucleoli.

#### Sex Chromosomes and Dosage Compensation

- Sex determination uses XY (mammals, *Drosophila*), ZW (birds, some reptiles), or environment-dependent systems.
- Sex chromosomes often show degenerated Y or W chromosomes enriched in repeats and ampliconic gene families.
- **Dosage compensation** equalizes X-linked expression: mammals inactivate one X in females (XIST RNA-mediated), *Drosophila* up-regulates the male X, and *C. elegans* down-regulates both X chromosomes in hermaphrodites.

### Chromatin Structure

**Chromatin** is the complex of DNA and histone and non-histone proteins in the nucleus. Its basic repeating unit is the nucleosome.

#### The Nucleosome

A **nucleosome core particle** contains about 147 bp of DNA wrapped in roughly 1.65 left-handed superhelical turns around a **histone octamer**: an (H3-H4)$_2$ tetramer flanked by two H2A-H2B dimers. Neighboring nucleosomes are joined by **linker DNA**. The **nucleosome repeat length** (core plus linker) varies by species and cell type, from about 160 bp in budding yeast to about 190-200 bp in many mammalian cells. The number of nucleosomes is:

$$N_{nuc} = \frac{N_{bp}}{147 + L_{linker}}$$

**Linker histone H1** binds near the entry and exit points of DNA on the nucleosome and promotes compaction.

Histone variants replace canonical histones and tune chromatin function:

| Variant | Replaces | Typical Role |
| --- | --- | --- |
| H3.3 | H3 | Replication-independent deposition at active genes and regulatory elements |
| CENP-A | H3 | Defines centromeres |
| H2A.Z | H2A | Promoters and regulatory elements |
| H2A.X | H2A | Phosphorylated at DNA double-strand breaks (γH2AX) |
| macroH2A | H2A | Associated with repressed chromatin, including the inactive X |

#### Levels of Compaction

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" role="img">
<rect width="800" height="270" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Hierarchical Packaging of Eukaryotic DNA (svg_diagram)</text>
<rect x="10" y="55" width="135" height="95" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="77" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">DNA helix</text>
<text x="77" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">2 nm wide</text>
<text x="77" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Compaction 1x</text>
<rect x="170" y="55" width="135" height="95" rx="8" fill="#eaf6ea" stroke="#4c8c4a" />
<text x="237" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Nucleosome array</text>
<text x="237" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">~11 nm beads</text>
<text x="237" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Compaction ~7x</text>
<rect x="330" y="55" width="135" height="95" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="397" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Chromatin fiber</text>
<text x="397" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">~30 nm in vitro model</text>
<text x="397" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Compaction ~40x</text>
<rect x="490" y="55" width="135" height="95" rx="8" fill="#fdeaea" stroke="#b04a4a" />
<text x="557" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Loops and domains</text>
<text x="557" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Cohesin and CTCF loops</text>
<text x="557" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">TADs, compartments</text>
<rect x="650" y="55" width="135" height="95" rx="8" fill="#f1e8f8" stroke="#7a4aa0" />
<text x="717" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Mitotic chromosome</text>
<text x="717" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Condensin loop arrays</text>
<text x="717" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">~10,000x overall</text>
<line x1="145" y1="102" x2="170" y2="102" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowPack)" />
<line x1="305" y1="102" x2="330" y2="102" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowPack)" />
<line x1="465" y1="102" x2="490" y2="102" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowPack)" />
<line x1="625" y1="102" x2="650" y2="102" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowPack)" />
<text x="400" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Compaction values are textbook approximations. Regular 30 nm fibers are well documented in vitro,</text>
<text x="400" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">while in situ imaging favors irregular chromatin fibers roughly 5-24 nm wide.</text>
</svg>

The classical "beads-on-a-string" (10-11 nm) fiber folds into a 30-nm fiber (solenoid or zigzag models) in purified systems. In intact nuclei, electron tomography and cryo-electron microscopy studies point toward a flexible, irregular chromatin polymer rather than a uniform 30-nm fiber, and the in vivo prevalence of regular 30-nm fibers remains debated.

#### Euchromatin and Heterochromatin

| Feature | Euchromatin | Constitutive Heterochromatin | Facultative Heterochromatin |
| --- | --- | --- | --- |
| Compaction (interphase) | Relatively open | Highly condensed | Condensed in specific cell types or conditions |
| Typical location | Gene-rich regions, nuclear interior | Centromeres, pericentromeres, telomeres, satellite repeats | Developmentally repressed genes, inactive X |
| Characteristic marks | H3K4me3, H3K27ac, H3K36me3 | H3K9me3, HP1 binding | H3K27me3 (Polycomb PRC2) |
| Gene density | High | Low | Variable |
| Replication timing | Early | Late | Variable |

**Common Histone Marks**

| Mark | Typical Association |
| --- | --- |
| H3K4me3 | Active promoters |
| H3K4me1 | Enhancers |
| H3K27ac | Active enhancers and promoters |
| H3K36me3 | Transcribed gene bodies |
| H3K9me3 | Constitutive heterochromatin |
| H3K27me3 | Polycomb repression |
| H4K20me3 | Heterochromatin, replication regulation |

#### Quantitative Compaction

The linear compaction ratio of a structure is:

$$R = \frac{L_{DNA}}{L_{structure}}, \quad L_{DNA} = N_{bp} \times 0.34\ \text{nm}$$

The 0.34 nm value is the rise per base pair in B-DNA. A nucleosome array packages about 200 bp (68 nm of DNA) into a particle roughly 10 nm long along the fiber, which is about 6.8-fold compaction.

### Functional Chromosomal Elements

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<rect width="720" height="330" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Anatomy of a Eukaryotic Chromosome (svg_diagram)</text>
<rect x="320" y="45" width="60" height="85" rx="28" fill="#dcebf9" stroke="#3b6ea5" stroke-width="2" />
<rect x="330" y="128" width="40" height="26" fill="#b9a0d6" stroke="#7a4aa0" stroke-width="2" />
<rect x="313" y="152" width="74" height="150" rx="32" fill="#dcebf9" stroke="#3b6ea5" stroke-width="2" />
<circle cx="350" cy="52" r="5" fill="#c98a1b" />
<circle cx="350" cy="295" r="5" fill="#c98a1b" />
<line x1="390" y1="52" x2="430" y2="52" stroke="#444444" stroke-width="1" />
<text x="436" y="56" font-family="Arial, sans-serif" font-size="12" fill="#222222">Telomere: (TTAGGG)n in vertebrates, shelterin, telomerase</text>
<line x1="375" y1="141" x2="430" y2="141" stroke="#444444" stroke-width="1" />
<text x="436" y="138" font-family="Arial, sans-serif" font-size="12" fill="#222222">Centromere: CENP-A chromatin, alpha satellite</text>
<text x="436" y="154" font-family="Arial, sans-serif" font-size="12" fill="#222222">in humans, kinetochore assembly site</text>
<line x1="390" y1="225" x2="430" y2="225" stroke="#444444" stroke-width="1" />
<text x="436" y="222" font-family="Arial, sans-serif" font-size="12" fill="#222222">Many replication origins along each arm,</text>
<text x="436" y="238" font-family="Arial, sans-serif" font-size="12" fill="#222222">licensed by ORC, CDC6, CDT1, MCM2-7</text>
<line x1="390" y1="295" x2="430" y2="295" stroke="#444444" stroke-width="1" />
<text x="436" y="299" font-family="Arial, sans-serif" font-size="12" fill="#222222">Telomere (opposite end)</text>
<line x1="316" y1="90" x2="250" y2="90" stroke="#444444" stroke-width="1" />
<text x="244" y="94" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">p arm (short)</text>
<line x1="309" y1="230" x2="250" y2="230" stroke="#444444" stroke-width="1" />
<text x="244" y="234" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">q arm (long)</text>
<line x1="326" y1="141" x2="250" y2="141" stroke="#444444" stroke-width="1" />
<text x="244" y="145" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pericentromeric</text>
<text x="244" y="161" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">heterochromatin (H3K9me3)</text>
</svg>

#### Centromeres

The **centromere** is the chromosomal locus at which the **kinetochore** assembles to attach chromosomes to spindle microtubules. Centromere identity is specified epigenetically by nucleosomes containing the histone H3 variant **CENP-A**, which recruits the constitutive centromere-associated network (CCAN) and the KMN microtubule-binding network.

| Type | Examples | Features |
| --- | --- | --- |
| Point centromere | *S. cerevisiae* | About 125 bp, with elements CDEI, CDEII, and CDEIII, binds a single CENP-A (Cse4) nucleosome and one microtubule |
| Regional centromere | *S. pombe*, humans, *Drosophila* | Tens of kb to several Mb. Human centromeres contain arrays of 171 bp alpha-satellite monomers organized into higher-order repeats (HORs), spanning roughly 0.2-5 Mb |
| Holocentric | *C. elegans*, some insects and plants | Kinetochore activity distributed along the chromosome length |
| Neocentromere | Human clinical cases | Functional centromere formed at a non-satellite locus, showing sequence is not strictly required |

Centromeric DNA evolves rapidly, and the sequence-independent, epigenetic basis of centromere identity is a central feature of this region.

#### Telomeres

**Telomeres** are protective nucleoprotein caps at chromosome ends.

- In vertebrates the repeat is **(TTAGGG)$_n$**, typically several kb to over ten kb long in humans, ending in a single-stranded 3' G-rich overhang that can invade the duplex to form a **T-loop**.
- The **shelterin** complex (TRF1, TRF2, POT1, TIN2, TPP1, RAP1) binds telomeres, prevents the end from being recognized as a double-strand break, and regulates telomerase access.
- The **end-replication problem** is the inability of lagging-strand synthesis to fully copy the 3' terminus, causing progressive shortening in cells lacking telomerase.
- **Telomerase** is a ribonucleoprotein with a catalytic reverse transcriptase (TERT) and an RNA template (TERC/TR) that adds repeats. It is expressed in germline and stem cells and re-activated in the majority of cancers. Some cancers use recombination-based **ALT** (alternative lengthening of telomeres).
- Adjacent **subtelomeric regions** are repeat-rich and gene-family-rich. Telomeres are transcribed into telomeric repeat-containing RNA (**TERRA**).
- In *Drosophila*, telomeres are maintained by retrotransposition of specialized elements (HeT-A, TART, TAHRE) rather than telomerase.

#### Replication Origins

Eukaryotic chromosomes are copied from many **replication origins**, because a single origin could not duplicate large genomes within S phase.

- In *S. cerevisiae*, origins (**ARS**, autonomously replicating sequences) contain a conserved ~11 bp ARS consensus sequence, and about 400 origins are used.
- In metazoans, origins are defined less by sequence than by chromatin context. Tens of thousands of origins (on the order of 30,000-50,000 in humans) are licensed per cell cycle.
- **Licensing** in G1 loads the MCM2-7 helicase onto DNA via ORC, CDC6, and CDT1, and **firing** in S phase requires CDK and DDK kinases. Licensing is restricted to G1, which helps prevent re-replication.

### Gene Organization

#### Anatomy of a Protein-Coding Gene

A typical eukaryotic gene consists of:

1. **Promoter**, including core elements (TATA box about 25-30 bp upstream, Initiator, BRE, DPE) that assemble the pre-initiation complex with RNA polymerase II and general transcription factors. Roughly 70% of human promoters overlap **CpG islands**, which are CG-rich, usually unmethylated regions.
2. **Distal regulatory elements**: **enhancers** (marked by H3K4me1 and H3K27ac), silencers, and insulators (often bound by CTCF), which act over distances of kilobases to hundreds of kilobases.
3. **5' untranslated region (UTR)**, **exons**, **introns**, and **3' UTR**, with a polyadenylation signal (typically AAUAAA).

In humans, internal exons are short (median roughly 120-150 bp) while introns are much longer (often several kb), so most of a gene's length is intronic. Some genes are enormous: the dystrophin gene (*DMD*) spans about 2.2 Mb but encodes a transcript of roughly 14 kb from 79 exons.

#### Splicing and Alternative Splicing

Introns are removed by the **spliceosome** (snRNPs containing U1, U2, U4, U5, and U6 snRNAs). Canonical introns begin with GU and end with AG, with a branch point adenosine and a polypyrimidine tract. A minor class of introns (U12-type, about 0.3-0.4% of human introns) uses a separate minor spliceosome.

**Alternative splicing** (exon skipping, alternative 5' or 3' splice sites, intron retention, mutually exclusive exons) allows one gene to produce multiple isoforms. It is detected in the large majority of multi-exon human genes. The *Drosophila Dscam* gene can potentially generate more than 38,000 isoforms through mutually exclusive exon clusters.

#### Gene Density and Intron Content Across Eukaryotes

| Feature | Yeast | *C. elegans* | *Drosophila* | Human |
| --- | --- | --- | --- | --- |
| Genes per Mb (approx.) | ~500 | ~200 | ~100 | ~6-7 |
| Intron-containing genes | A small minority (~5%) | Most | Most | Most |
| Typical intron length | Short (often under 1 kb) | Short (often ~50-500 bp) | Variable, often short | Highly variable, often kb-scale |

Gene density is defined as:

$$\rho = \frac{N_{genes}}{L_{genome}\ (\text{Mb})}$$

#### Gene Families, Clusters, and Pseudogenes

Gene families arise by duplication and divergence. Duplicate copies can acquire new functions (neofunctionalization), partition ancestral functions (subfunctionalization), or degrade into pseudogenes.

| Family or Cluster | Organization |
| --- | --- |
| Globin genes | α-like cluster on human chromosome 16 and β-like cluster on chromosome 11, with developmentally regulated expression |
| Hox genes | Four clusters (HOXA-D) in mammals, with colinearity between gene order and spatial and temporal expression |
| Olfactory receptor genes | The largest mammalian gene family: roughly 400 intact human genes plus a large number of pseudogenes |
| Ribosomal DNA (rDNA) | 45S rDNA tandem arrays (hundreds of copies in humans) on the acrocentric chromosomes forming nucleoli, plus separate 5S rDNA arrays |
| Histone genes | Replication-dependent histone genes in clusters, lacking introns and poly(A) tails |

**Pseudogenes** are gene-like sequences that have lost function. **Unprocessed pseudogenes** arise by duplication and decay. **Processed pseudogenes** arise by retrotransposition of spliced mRNA (retaining no introns, with flanking direct repeats and a poly(A) tract).

#### Non-Coding Genes

Many genes produce functional RNA rather than protein: rRNA, tRNA, snRNA, snoRNA, microRNA (miRNA), piRNA, and long non-coding RNA (lncRNA, longer than 200 nt). GENCODE annotations list a number of lncRNA genes comparable to the number of protein-coding genes, but the proportion with demonstrated function is a subject of ongoing study [Unverified for most individual lncRNAs].

#### Operons and Gene Overlap in Eukaryotes

Polycistronic transcription is uncommon in eukaryotes but occurs in some lineages. Kinetoplastids such as *Trypanosoma* transcribe long polycistronic units that are processed by trans-splicing. About a sixth of *C. elegans* genes sit in operon-like gene clusters resolved by trans-splicing. Nested, overlapping, and bidirectional (head-to-head) promoter arrangements are also common in the human genome.

### Repetitive DNA

Repetitive sequences fall into two broad classes, tandem and interspersed, and make up a major part of most large eukaryotic genomes.

| Class | Unit | Examples and Features |
| --- | --- | --- |
| Satellite DNA | 5 bp to several hundred bp, in arrays spanning kb to Mb | Alpha satellite (171 bp) at human centromeres, HSat2 and HSat3 in pericentromeres, mainly heterochromatic |
| Minisatellites (VNTRs) | ~10-60 bp | Hypervariable, historically used in DNA fingerprinting |
| Microsatellites (STRs) | 1-6 bp | Prone to replication slippage. Used in forensics and linkage studies |
| LINEs | ~6 kb full length | Autonomous retrotransposons. LINE-1 encodes ORF1p (RNA-binding) and ORF2p (endonuclease and reverse transcriptase). Roughly 17% of the human genome, though only a small number of copies per individual remain retrotransposition-competent |
| SINEs | ~100-400 bp | Non-autonomous elements dependent on LINE machinery. Alu (~300 bp, over a million copies, ~10% of the human genome) is a primate-specific SINE |
| LTR retrotransposons | Hundreds of bp to several kb | Include endogenous retroviruses (ERVs). Dominant in many plant genomes, for example maize |
| DNA transposons | Variable, with terminal inverted repeats | Cut-and-paste mechanism via transposase. No known active families in humans |
| Segmental duplications | ≥1 kb, ≥90% identity | Hotspots for non-allelic homologous recombination, rearrangements, and copy-number variation |

**Trinucleotide repeat expansion disorders** illustrate the instability of tandem repeats: CAG expansion in *HTT* (Huntington's disease, pathogenic at roughly 36 or more repeats) and CGG expansion in the *FMR1* 5' UTR (Fragile X syndrome, more than about 200 repeats with promoter methylation and silencing).

**Transposable element (TE) control.** Cells restrain TE activity through DNA methylation, H3K9me3 deposition (for example by KRAB zinc-finger proteins that recruit TRIM28), and in germ cells through the **piRNA** pathway. Despite this, TEs are also a source of regulatory elements, and some have been co-opted (for example, syncytin genes from ERVs in placenta formation).

### Nuclear Architecture and the Three-Dimensional Genome

The **nucleus** is bounded by the double-membrane nuclear envelope with nuclear pore complexes, and it is supported by the nuclear lamina (lamins A/C and B). Chromatin is not randomly distributed, and its three-dimensional organization is hierarchical.

| Level | Typical Scale | Description |
| --- | --- | --- |
| Chromosome territories | Whole chromosomes (tens to hundreds of Mb) | Each interphase chromosome occupies a distinct nuclear region. Gene-rich chromosomes tend to be more interior |
| A/B compartments | ~100 kb to several Mb | A: gene-rich, transcriptionally active, early-replicating. B: gene-poor, repressed, late-replicating. Detected by Hi-C as plaid patterns of preferential interaction |
| Topologically associating domains (TADs) | Typically hundreds of kb to ~1 Mb in mammals | Self-interacting regions with sharper insulation at boundaries. Size estimates depend on resolution and the calling algorithm |
| Chromatin loops | ~10 kb to several hundred kb | Frequently anchored by convergent CTCF sites and cohesin; connect enhancers with promoters |
| Lamina-associated domains (LADs) | ~0.1-10 Mb | Repressive domains contacting the nuclear lamina, covering a substantial share of the genome |
| Nucleolus-associated domains and nuclear speckles | Variable | Nucleoli form around active rDNA; speckles are enriched in splicing factors and active genes |

#### Loop Extrusion

The **loop extrusion model** proposes that SMC complexes (cohesin in interphase) load onto chromatin and enlarge a DNA loop by reeling in DNA until blocked by a barrier such as CTCF bound in a convergent orientation. Cohesin consists of SMC1A, SMC3, RAD21, and a STAG subunit, and it is loaded by NIPBL and released by WAPL. Single-molecule experiments show extrusion at rates on the order of 1 kb per second in vitro. Loss of CTCF or cohesin disrupts TADs and loops, though the effect on gene expression is often more limited than the effect on structure.

The compartment pattern is generated by a different mechanism, believed to involve the affinity of similar chromatin states (including HP1-mediated condensate formation in heterochromatin) [the relative contributions of phase separation and other forces remain under study].

```mermaid
flowchart TD
    A["DNA double helix: 2 nm wide"] --> B["Nucleosome core: 147 bp wrapped on histone octamer"]
    B --> C["Nucleosome array: about 11 nm fiber"]
    C --> D["Irregular chromatin fibers in situ"]
    D --> E["Cohesin-mediated loops and TADs: tens of kb to about 1 Mb"]
    E --> F["A/B compartments, LADs, nucleolar and speckle associations"]
    F --> G["Chromosome territories in the nucleus"]
    E --> H["Mitosis: condensin-driven nested loop arrays on an axis"]
    H --> I["Metaphase chromosome"]
```

#### Mitotic Chromosome Condensation

Entering mitosis, the interphase organization is replaced by a rod-like architecture. **Condensin II** and **condensin I** (SMC2/SMC4 with distinct non-SMC subunits) drive a compaction process consistent with nested loop extrusion, producing arrays of roughly 80-100 kb loops arranged around a helical axis. **Topoisomerase IIα** and scaffold-associated factors such as KIF4A contribute to chromatid structure. Compartments and TADs largely dissolve in mitosis, and gene transcription is mostly silenced.

### Replication Timing and Isochores

**Replication timing** is the order in which genomic regions are copied during S phase. Domains of about 0.4-1 Mb replicate at characteristic times. Early-replicating regions correlate with the A compartment, high gene density, and active marks, while late-replicating regions correlate with the B compartment, LADs, and heterochromatin.

**Isochores** are long (over 300 kb) regions of relatively homogeneous GC content. In humans, GC-poor isochores (L1, L2) are gene-poor and late-replicating, while GC-rich isochores (H1-H3) are gene-dense and early-replicating. Mammalian genomes show a mosaic of such compositional domains, and their evolutionary origin (GC-biased gene conversion versus selection) is debated.

### Organellar Genomes

Mitochondria and plastids carry their own genomes, remnants of their bacterial endosymbiotic ancestors. Most organellar proteins are encoded in the nucleus and imported.

| Feature | Human mtDNA | Yeast mtDNA | Plant mtDNA | Plastid (chloroplast) DNA |
| --- | --- | --- | --- | --- |
| Size | 16,569 bp | ~86 kb | ~200 kb to over 10 Mb | ~120-160 kb typically |
| Form | Circular (in standard descriptions) | Complex, largely linear concatemers [debated] | Multipartite, recombining subgenomic forms | Circular map, often with a large inverted repeat |
| Gene content | 37 genes: 13 proteins, 22 tRNAs, 2 rRNAs | Includes introns and intron-encoded ORFs | Variable, with large non-coding regions | ~110-130 genes |
| Inheritance | Maternal in humans | Biparental | Mostly maternal | Maternal in most angiosperms |

Features that distinguish organellar genetics include **high copy number** per cell, **heteroplasmy** (a mixture of mutant and normal genomes) that determines severity in mitochondrial disease, and relaxed segregation during cell division. **NUMTs** (nuclear mitochondrial DNA segments) are mitochondrial sequences inserted into the nuclear genome, and they can confound mitochondrial DNA analysis.

### Genome Variation, Duplication, and Evolution

- **Whole-genome duplication (WGD)** has occurred repeatedly. Two rounds are inferred early in vertebrate evolution, additional rounds in teleost fish, and a WGD in the yeast lineage leading to *S. cerevisiae*. Polyploidy is especially frequent in plants, including major crops such as wheat, cotton, and canola.
- **Structural variation**: deletions, duplications, inversions, translocations, and copy-number variants (CNVs) account for a large share of the nucleotide differences between individual human genomes.
- **Synteny**: conserved gene order across species. Human and mouse genomes can be partitioned into hundreds of conserved syntenic segments, and rearrangements reshuffle these blocks over evolutionary time.
- **Chromosome fusion and fission** change karyotype with little change in gene content (for example, the origin of human chromosome 2 by fusion).
- **Transposable elements** contribute to genome expansion, regulatory innovation, and rearrangement.

**Pangenomes and complete assemblies.** The first gapless human genome assembly (T2T-CHM13) resolved centromeres, acrocentric short arms, and large segmental duplications. Human pangenome references built from many diverse individuals aim to capture structural variation that a single linear reference cannot represent.

### Unusual Genome Architectures

| Phenomenon | Organisms | Description |
| --- | --- | --- |
| Polytene chromosomes | *Drosophila* larval salivary glands | Endoreduplication produces hundreds to over a thousand aligned chromatid copies, showing banding patterns of bands and interbands |
| Lampbrush chromosomes | Amphibian and bird oocytes | Extended lateral loops of actively transcribed chromatin |
| B chromosomes | Many plants and animals | Dispensable supernumerary chromosomes, often heterochromatic and sometimes selfish |
| Programmed DNA elimination | *Ascaris*, lampreys, ciliates | Portions of the genome are removed from somatic cells during development |
| Nuclear dimorphism | Ciliates (*Tetrahymena*, *Oxytricha*) | A germline micronucleus and a somatic macronucleus. *Oxytricha* macronuclei contain thousands of small "nanochromosomes" |
| Dinoflagellate chromosomes | Dinoflagellates | Permanently condensed chromosomes with very large genomes and histone-independent packaging dominated by other basic proteins |
| Holocentric chromosomes | *C. elegans*, some insects | Spindle attachment along the length of the chromosome |
| Kinetoplast DNA | Trypanosomatids | Network of interlocked mini- and maxicircles within a single mitochondrion |

### Analysis Methods and Workflows

| Method | What It Reveals |
| --- | --- |
| Karyotyping, FISH, chromosome painting | Chromosome number and structure, localization of sequences, translocations |
| Flow cytometry, Feulgen densitometry, k-mer analysis | Genome size and ploidy estimation |
| Short-read and long-read sequencing (Illumina, PacBio HiFi, Oxford Nanopore) | Assembly, variation, repeat resolution |
| Hi-C and related contact-mapping methods | Compartments, TADs, loops, scaffolding of assemblies |
| ChIP-seq, CUT&RUN, CUT&Tag | Histone modifications and protein-DNA binding |
| ATAC-seq, DNase-seq | Chromatin accessibility |
| Bisulfite or enzymatic methyl-seq | DNA methylation |
| RNA-seq, long-read RNA-seq | Gene models, splicing isoforms |
| Repeat annotation (RepeatModeler, RepeatMasker) | Classification and quantification of transposable elements |
| Microscopy (super-resolution, cryo-ET, ChromEMT) | Nuclear architecture and chromatin fiber structure |

```bash
# Mask and classify repeats in a genome assembly
RepeatMasker -species human -pa 8 -xsmall genome.fa

# Count gene models in 1 Mb windows
bedtools makewindows -g genome.chrom.sizes -w 1000000 > windows.bed
bedtools intersect -a windows.bed -b genes.bed -c > gene_counts.bed

# Build a Hi-C contact matrix (outline; exact options vary by tool version)
bwa mem -SP5M genome.fa R1.fq.gz R2.fq.gz | pairtools parse --chroms-path genome.chrom.sizes \
| pairtools sort | pairtools dedup | pairtools split --output-pairs out.pairs.gz
cooler cload pairs -c1 2 -p1 3 -c2 4 -p2 5 genome.chrom.sizes:10000 out.pairs.gz out.cool
```

Tool names and command-line options may vary by version and installation.

**Example: Quantifying DNA Packaging in a Human Cell**

```python
rise_nm = 0.34            # B-DNA rise per base pair (nm)
repeat_bp = 200           # approximate nucleosome repeat length
diploid_bp = 6.2e9        # approximate diploid human genome
chr1_bp = 2.49e8          # approximate length of chromosome 1
nucleus_um = 10           # approximate nuclear diameter (um)
chr1_metaphase_um = 10    # approximate metaphase chromosome 1 length (um)

contour_nm = diploid_bp * rise_nm
nucleosomes = diploid_bp / repeat_bp
core_histones = nucleosomes * 8
nuc_compaction = (repeat_bp * rise_nm) / 10   # ~10 nm per nucleosome along the fiber
chr1_nm = chr1_bp * rise_nm

print(f"Diploid contour length: {contour_nm / 1e9:.2f} m")
print(f"Nucleosomes (200 bp repeat): {nucleosomes:,.0f}")
print(f"Core histone proteins: {core_histones:,.0f}")
print(f"Nucleosome-level compaction: {nuc_compaction:.1f}-fold")
print(f"Length ratio vs 10 um nucleus: {contour_nm / (nucleus_um * 1000):,.0f}-fold")
print(f"chr1 contour length: {chr1_nm / 1e6:.2f} mm")
print(f"chr1 metaphase compaction: {chr1_nm / (chr1_metaphase_um * 1000):,.0f}-fold")
```

**Output**



```
Diploid contour length: 2.11 m
Nucleosomes (200 bp repeat): 31,000,000
Core histone proteins: 248,000,000
Nucleosome-level compaction: 6.8-fold
Length ratio vs 10 um nucleus: 210,800-fold
chr1 contour length: 84.66 mm
chr1 metaphase compaction: 8,466-fold
```

These are idealized estimates. Nuclear size, nucleosome repeat length, and metaphase chromosome length vary among cell types and conditions.

**Example: CpG Content and Observed/Expected Ratio**

CpG islands are commonly defined by length of at least 200 bp, GC content above 50%, and an observed/expected CpG ratio above 0.6. The ratio is:

$$\frac{\text{CpG}_{obs}}{\text{CpG}_{exp}} = \frac{N_{CG} \cdot N}{N_C \cdot N_G}$$

```python
seq = "CGCGGATCGCGCATGCCGCG"
n = len(seq)
c, g = seq.count("C"), seq.count("G")
cpg = sum(1 for i in range(n - 1) if seq[i:i + 2] == "CG")

gc_content = (c + g) / n * 100
obs_exp = cpg * n / (c * g)

print(f"Length: {n} bp")
print(f"GC content: {gc_content:.1f}%")
print(f"CpG count: {cpg}")
print(f"CpG observed/expected: {obs_exp:.3f}")
print(f"Meets 200 bp length criterion: {n >= 200}")
```

**Output**



```
Length: 20 bp
GC content: 80.0%
CpG count: 6
CpG observed/expected: 1.875
Meets 200 bp length criterion: False
```

This toy sequence has CpG-island-like composition but is far too short to qualify. Real island calling slides a window of at least 200 bp across the genome.

### Common Misconceptions and Pitfalls

- **"More DNA means a more complex organism."** Genome size is largely uncoupled from gene number and organismal complexity.
- **"Non-coding DNA is junk."** Much non-coding DNA is regulatory, structural (centromeres, telomeres), or encodes functional RNAs, but a large fraction is also likely to be non-functional or neutral. The correct figure depends on the definition of function.
- **"Chromatin is a uniform 30-nm fiber."** Regular 30-nm fibers form in vitro, but in situ evidence supports heterogeneous, flexible chromatin.
- **"TADs are fixed structures."** TADs are statistical features of population-averaged Hi-C maps. Single-cell imaging shows heterogeneous, dynamic domains.
- **"Genes are continuous stretches of coding DNA."** Most eukaryotic genes contain introns and are subject to alternative splicing.
- **Assembly artifacts.** Satellite arrays, segmental duplications, and TEs collapse or fragment in short-read assemblies, so repeat content is underestimated unless long reads are used.
- **Annotation dependence.** Gene counts, repeat fractions, and "functional" percentages depend on the assembly version, annotation pipeline, and thresholds.

**Conclusion**

Eukaryotic genome organization combines linear chromosomes with centromeres, telomeres, and many replication origins; nucleosome-based chromatin with several levels of folding; genes embedded in introns, regulatory elements, and repeats; and a hierarchical three-dimensional nuclear architecture. Genome size is driven largely by repeats and duplication, not gene number. Together these features determine how genomes are replicated, expressed, inherited, and evolved, and they underpin modern methods in genome assembly, comparative genomics, epigenomics, and clinical genetics.

**Related Topics**

- Nucleosome structure, histone variants, and chromatin remodeling
- Epigenetic marks and heterochromatin formation
- Centromere identity, CENP-A deposition, and kinetochore assembly
- Telomere biology, telomerase, and aging
- DNA replication origin licensing and replication timing control
- Transposable elements and genome defense (piRNA, KRAB-ZNFs)
- Gene structure, splicing, and alternative splicing regulation
- Enhancer-promoter communication and 3D genome folding
- Loop extrusion, cohesin, condensin, and CTCF
- Mitochondrial and plastid genomes and endosymbiotic gene transfer
- Whole-genome duplication, polyploidy, and gene family evolution
- Long-read sequencing, telomere-to-telomere assembly, and pangenomes
- Prokaryotic genome organization (for comparison)