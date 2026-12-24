## Noncoding DNA and Functional Elements


### Definition and Overview

**Noncoding DNA** is any DNA sequence that does not encode the amino acid sequence of a protein. In the human genome, protein-coding exons span only about 1–2% of the sequence, so the remaining ~98% is noncoding. This fraction includes introns, untranslated regions (UTRs), regulatory elements, genes for functional noncoding RNAs, repetitive and transposon-derived sequence, structural chromosomal elements, pseudogenes, and intergenic sequence with no known function.

A **functional element** is a genomic segment that contributes to organismal fitness or to a defined biochemical process. The word "function" is used in several senses, and this causes much of the debate in the field:

- **Selected-effect function**: the element exists because natural selection has maintained it, because it contributes to fitness. Evidence is evolutionary conservation, depletion of variation in populations, and deleterious effects of mutation.
- **Causal-role (biochemical) function**: the element has a measurable biochemical activity, such as transcription, transcription factor binding, or a chromatin mark, whether or not that activity affects fitness.

**Key Points**

- Noncoding DNA includes elements with well-demonstrated roles (promoters, enhancers, insulators, noncoding RNA genes, centromeres, telomeres, replication origins) and large regions of uncertain or no function.
- Genome size varies by orders of magnitude among eukaryotes without matching variation in gene number (the **C-value paradox**, or C-value enigma), and the difference is mostly noncoding DNA, especially transposable elements.
- Estimates of the functional fraction of the human genome range from roughly 5–15% (evolutionary constraint-based) to over 80% (biochemical activity-based). The difference reflects different definitions of function [Inference regarding the true fraction].
- Identification of functional noncoding elements combines evolutionary conservation, biochemical assays, population genetics, and direct perturbation by genome editing.
- Noncoding variants account for the large majority of loci identified by genome-wide association studies (GWAS), which makes their interpretation central to human genetics.

### Genome Composition

Approximate composition of the human genome (values vary with annotation release and method):

| Component | Approx. Fraction | Notes |
| --- | --- | --- |
| Protein-coding exons | ~1–2% | About 20,000 protein-coding genes |
| Introns | ~25–30% | Transcribed and spliced out |
| UTRs | ~1% | 5′ and 3′ untranslated regions of mRNAs |
| Transposable element-derived sequence | ~45% | LINEs ~20%, SINEs ~13%, LTR elements ~8%, DNA transposons ~3% (recent T2T-based estimates are higher, around 50%) |
| Segmental duplications | ~5–7% | Overlaps other categories |
| Simple repeats and satellites | ~3% (higher in T2T) | Centromeric alpha satellite is a large fraction of the added T2T sequence |
| Noncoding RNA genes | ~1–2% of sequence (by some counts) | Depends on gene definition |
| Regulatory elements (candidate cis-regulatory elements) | ~7–8% (by ENCODE registry) | Based on biochemical signatures |
| Unique intergenic sequence | Remainder | Mostly of unknown function |

Genome size and complexity do not correlate:

| Organism | Genome size (approx.) | Protein-coding genes (approx.) | Noncoding fraction (approx.) |
| --- | --- | --- | --- |
| *Escherichia coli* | 4.6 Mb | ~4,300 | ~12% |
| *Saccharomyces cerevisiae* | 12 Mb | ~6,000 | ~30% |
| *Caenorhabditis elegans* | 100 Mb | ~20,000 | ~75% |
| *Drosophila melanogaster* | 140 Mb (euchromatin ~120 Mb) | ~14,000 | ~80% |
| *Arabidopsis thaliana* | 135 Mb | ~27,000 | ~65–70% |
| *Homo sapiens* | 3.1 Gb | ~20,000 | ~98% |
| *Zea mays* | 2.3 Gb | ~40,000 | ~90%+ |
| *Paris japonica* (plant) | ~150 Gb | Unknown (comparable to related plants) | Very high |

### Categories of Noncoding DNA

```mermaid
flowchart TD
    A["Noncoding DNA"] --> B["Transcribed noncoding"]
    A --> C["Cis-regulatory elements"]
    A --> D["Structural and chromosomal elements"]
    A --> E["Repetitive and mobile DNA"]
    A --> F["Other and unknown"]
    B --> B1["Introns"]
    B --> B2["UTRs"]
    B --> B3["Noncoding RNA genes - rRNA, tRNA, snRNA, snoRNA, miRNA, piRNA, lncRNA"]
    B --> B4["Pseudogenes - some transcribed"]
    C --> C1["Promoters"]
    C --> C2["Enhancers and silencers"]
    C --> C3["Insulators and boundary elements"]
    C --> C4["Locus control regions"]
    D --> D1["Centromeres"]
    D --> D2["Telomeres"]
    D --> D3["Replication origins"]
    D --> D4["Matrix and scaffold attachment regions"]
    E --> E1["Transposable elements"]
    E --> E2["Tandem repeats - satellites, micro and minisatellites"]
    E --> E3["Segmental duplications"]
    F --> F1["Unconstrained intergenic DNA"]
    F --> F2["Ancient degraded relics"]
```

### Cis-Regulatory Elements

#### Promoters

A **promoter** is the DNA region that positions RNA polymerase and general transcription factors at a transcription start site (TSS).

- **Core promoter**: roughly −40 to +40 bp relative to the TSS. It may contain a TATA box (consensus TATAWAWR, about 25–30 bp upstream), an initiator (Inr), a downstream promoter element (DPE), and a TFIIB recognition element (BRE).
- **Proximal promoter**: up to a few hundred base pairs upstream, with binding sites for sequence-specific transcription factors (such as SP1, NF-Y, CTCF-independent factors).
- **CpG island promoters**: in vertebrates, about 70% of genes have promoters in CpG islands, which are GC-rich regions of ≥200 bp, typically unmethylated and associated with broad, multiple TSSs and widely expressed genes.
- **Focused versus dispersed promoters**: focused promoters (often TATA-containing) initiate at a narrow window and are associated with tissue-specific or developmentally regulated genes. Dispersed promoters initiate across a region and are associated with housekeeping genes.
- **Bidirectional promoters**: divergently transcribed gene pairs sharing a promoter region, with TSSs typically less than 1 kb apart.

#### Enhancers

**Enhancers** are cis-regulatory elements that increase transcription of target genes independent of orientation and, within limits, of distance.

- Typical size is 200–500 bp, composed of clustered binding sites for transcription factors.
- Enhancers act over distances ranging from a few kilobases to over a megabase. The classic example is the **ZRS** (zone of polarizing activity regulatory sequence), located about 1 Mb from the *SHH* gene within an intron of *LMBR1*, where mutations cause limb malformations such as preaxial polydactyly.
- **Chromatin signature**: open chromatin (DNase I hypersensitivity or ATAC-seq accessibility), H3K4me1, H3K27ac (active), and p300/CBP binding. Poised enhancers carry H3K4me1 with H3K27me3.
- **Enhancer RNAs (eRNAs)**: short, often unstable, bidirectional transcripts at active enhancers.
- **Shadow enhancers**: redundant enhancers with overlapping activity that buffer against mutation or environmental perturbation, as shown for developmental genes in *Drosophila*.
- **Super-enhancers**: clusters of enhancers with very high levels of Mediator and H3K27ac, often near cell identity genes. The functional distinction between super-enhancers and clusters of typical enhancers remains debated [Inference].
- **Enhancer–promoter communication** depends on 3D chromatin looping, mediated by cohesin and CTCF in many contexts, and by transcription factors, Mediator, and phase-separation-like condensates in others. The relative contribution of each mechanism is still under study.

#### Silencers

**Silencers** repress transcription, either by recruiting repressors or by promoting facultative heterochromatin (such as Polycomb group complexes at **Polycomb response elements, PREs**, which are well defined in *Drosophila*). Many elements act as dual-function enhancers or silencers depending on cellular context.

#### Insulators and Boundary Elements

**Insulators** block enhancer–promoter communication (**enhancer blocking**) or prevent heterochromatin spread (**barrier function**).

- **CTCF** is the major vertebrate insulator protein, binding a 20–35 bp motif with a defined orientation.
- Convergently oriented CTCF sites anchor chromatin loops, as described by the **loop extrusion model** involving cohesin.
- CTCF/cohesin define **topologically associating domains (TADs)**, which are megabase-scale regions with enriched internal contacts. TAD boundaries are enriched for CTCF sites and housekeeping genes. Their disruption can rewire enhancer–gene contacts and cause disease (for example, limb malformations from deletions at *EPHA4* TAD boundaries, and cancer from boundary disruption at oncogenes).
- The **chicken β-globin 5′HS4** element is a classic insulator containing both barrier and enhancer-blocking activity.
- In *Drosophila*, insulator proteins include Su(Hw), CP190, BEAF-32, and dCTCF.

```mermaid
flowchart LR
    A["Transcription factors bind enhancer motifs"] --> B["Recruit coactivators: p300/CBP, Mediator"]
    B --> C["Chromatin looping brings enhancer to promoter"]
    C --> D["Pre-initiation complex assembly and Pol II recruitment"]
    D --> E["Transcription initiation and pause release"]
    F["CTCF and cohesin loop anchors - TAD boundaries"] --> C
    G["Insulator between enhancer and promoter"] -.->|"blocks"| C
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="100%" role="img" aria-label="Cis-regulatory architecture of a gene locus">
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Cis-Regulatory Architecture of a Gene Locus (svg_diagram)</text>
<path d="M 130 120 C 130 60, 480 60, 480 120" fill="none" stroke="#cc0000" stroke-width="2" stroke-dasharray="6,3" />
<text x="305" y="68" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">long-range enhancer-promoter loop</text>
<line x1="30" y1="150" x2="750" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="40" y="130" width="24" height="40" rx="3" fill="#b6d7a8" stroke="currentColor" />
<text x="52" y="188" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">CTCF</text>
<rect x="110" y="132" width="40" height="36" rx="3" fill="#f9cb9c" stroke="currentColor" />
<text x="130" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Enh</text>
<rect x="200" y="132" width="40" height="36" rx="3" fill="#f9cb9c" stroke="currentColor" />
<text x="220" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Enh</text>
<rect x="290" y="132" width="40" height="36" rx="3" fill="#ea9999" stroke="currentColor" />
<text x="310" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Sil</text>
<rect x="370" y="130" width="24" height="40" rx="3" fill="#b6d7a8" stroke="currentColor" />
<text x="382" y="188" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">CTCF/insulator</text>
<rect x="450" y="132" width="60" height="36" rx="3" fill="#cfe2f3" stroke="currentColor" />
<text x="480" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Promoter</text>
<line x1="510" y1="120" x2="510" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#ncArrow)" />
<text x="524" y="116" font-family="sans-serif" font-size="11" fill="currentColor">TSS</text>
<rect x="520" y="132" width="40" height="36" fill="#d9d2e9" stroke="currentColor" />
<text x="540" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Ex1</text>
<rect x="600" y="132" width="40" height="36" fill="#d9d2e9" stroke="currentColor" />
<text x="620" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Ex2</text>
<rect x="690" y="130" width="24" height="40" rx="3" fill="#b6d7a8" stroke="currentColor" />
<text x="702" y="188" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">CTCF</text>
<text x="390" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Enh = enhancer, Sil = silencer, Ex = exon. Intron sequence (line) lies between exons.</text>
<text x="390" y="252" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only. Real loci vary widely in the number, order, and distance of elements.</text>
</svg>

#### Locus Control Regions

A **locus control region (LCR)** is a cluster of DNase-hypersensitive sites that confers high-level, copy-number-dependent, position-independent expression on linked genes. The best-known example is the β-globin LCR, which coordinates developmental switching among the β-like globin genes.

### Transcribed Noncoding DNA

#### Introns and UTRs

- **Introns** make up a large part of gene length in animals. They carry splicing signals (5′ splice site GU, branch point, polypyrimidine tract, 3′ splice site AG), enhancers, noncoding RNA genes (snoRNAs and miRNAs are frequently intronic), and sequences that promote exon definition.
- Introns can enhance expression (**intron-mediated enhancement**) and permit **alternative splicing**, which greatly expands the proteome.
- **5′ UTRs** carry upstream open reading frames (uORFs), internal ribosome entry sites (IRESs), and structured elements that regulate translation.
- **3′ UTRs** carry microRNA binding sites, AU-rich elements, polyadenylation signals (AAUAAA), and RNA-binding protein sites that control mRNA stability, localization, and translation. Alternative polyadenylation changes 3′ UTR length.

#### Noncoding RNA Genes

| Class | Typical size | Function | Example |
| --- | --- | --- | --- |
| **rRNA** | 120 nt to ~5 kb | Ribosome structure and catalysis | 28S, 18S, 5.8S, 5S |
| **tRNA** | ~76 nt | Amino acid adaptors in translation | tRNA-Ala |
| **snRNA** | ~100–200 nt | Spliceosome components | U1, U2, U4, U5, U6 |
| **snoRNA** | ~60–300 nt | Guide rRNA and snRNA modification (2′-O-methylation by C/D box, pseudouridylation by H/ACA box) | SNORD, SNORA families |
| **miRNA** | ~22 nt (mature) | Post-transcriptional repression through RISC | *let-7*, miR-21 |
| **siRNA** | ~21–23 nt | RNA interference | Endogenous siRNAs |
| **piRNA** | ~24–31 nt | Transposon silencing in the germline | Aubergine- and Piwi-bound |
| **lncRNA** | >200 nt | Diverse: chromatin regulation, scaffolding, decoys, enhancer-like action | *XIST*, *HOTAIR*, *MALAT1*, *NEAT1* |
| **circRNA** | Variable | Back-spliced circular RNAs, sponges and regulators in some cases | *CDR1as* |
| **Telomerase RNA (TERC)** | ~450 nt | Template for telomere synthesis | TERC |
| **SRP RNA (7SL)** | ~300 nt | Signal recognition particle | 7SL |

The number of annotated human lncRNA genes (tens of thousands in some catalogs) exceeds the number of protein-coding genes, but only a small fraction have been functionally characterized. Many lncRNAs are lowly expressed and poorly conserved, and it is unresolved how many have specific biological roles versus representing transcriptional noise [Inference].

Well-characterized examples:

- ***XIST***: a ~17 kb lncRNA that coats one X chromosome in female placental mammals, recruiting silencing complexes (including the SPEN/SHARP repressor and Polycomb) to initiate X-chromosome inactivation.
- ***HOTAIR***: reported to repress *HOXD* genes in trans via PRC2, but conflicting data from knockout mice illustrate the difficulty of attributing function [Inference regarding mechanism].
- ***MALAT1*** and ***NEAT1***: nuclear lncRNAs that organize nuclear speckles and paraspeckles. *Malat1* knockout mice are viable, which shows that conserved, abundant RNAs are not necessarily essential under laboratory conditions.
- **Imprinted lncRNAs** such as *H19* and *Airn*, which participate in parent-of-origin-specific gene regulation.

#### Pseudogenes

Pseudogenes are genomic sequences that resemble genes but lost coding capacity. A subset are transcribed and some have regulatory roles, such as *PTENP1*, which has been proposed to act as a microRNA decoy for *PTEN* (a model with limited generality).

### Structural and Chromosomal Elements

#### Telomeres

**Telomeres** cap chromosome ends. In vertebrates they consist of tandem **TTAGGG** repeats (several to tens of kilobases in humans) with a 3′ single-stranded overhang, bound by the shelterin complex (TRF1, TRF2, POT1, TIN2, TPP1, RAP1). Telomeres protect ends from being recognized as DNA breaks and solve the **end-replication problem**, mainly through **telomerase**, a ribonucleoprotein with TERT and TERC. Telomeres are also transcribed into **TERRA**, a noncoding RNA. In *Drosophila*, telomeres are maintained by retrotransposition of *HeT-A*, *TART*, and *TAHRE*.

The shortening of telomeres with each division, in cells without telomerase, limits proliferation (the Hayflick limit). Telomere biology disorders (e.g., dyskeratosis congenita) arise from mutations in telomerase and shelterin components, and about 85–90% of cancers reactivate telomerase while the remainder use the alternative lengthening of telomeres (ALT) pathway.

#### Centromeres

**Centromeres** are the chromosomal sites where kinetochores assemble and spindle microtubules attach.

- In humans, centromeres are built on **alpha satellite** DNA, which is a ~171 bp monomer arranged into higher-order repeats (HORs) in megabase-scale arrays. The T2T-CHM13 assembly provided the first complete sequences of all human centromeres.
- Centromere identity is largely **epigenetic**, specified by the histone H3 variant **CENP-A** (CENH3) and not by the DNA sequence per se. Evidence includes neocentromeres (functional centromeres that form at ectopic sites lacking alpha satellite) and dicentric chromosomes in which one centromere is epigenetically inactivated.
- Budding yeast has **point centromeres** of ~125 bp (CDEI, CDEII, CDEIII), fission yeast and most plants and animals have **regional centromeres**, and some organisms (nematodes) have **holocentric** chromosomes with diffuse kinetochore activity.
- Centromere DNA evolves rapidly, which is consistent with **centromere drive** in female meiosis, in which stronger centromeres bias their transmission into the egg [Inference regarding generality].

#### Replication Origins

**Origins of replication** are the sites where DNA replication begins. Budding yeast origins (ARS elements) have a conserved ~11 bp ARS consensus sequence (ACS) recognized by the origin recognition complex (ORC). Metazoan origins lack a strict consensus and are specified by chromatin context, such as nucleosome-depleted regions near promoters, G-quadruplex motifs, and CpG islands. Thousands of origins fire per human cell cycle, and the choice of which fire is stochastic and flexible.

#### Nuclear Architecture Elements

- **Lamina-associated domains (LADs)**: heterochromatic regions of ~0.1–10 Mb tethered to the nuclear lamina, gene-poor and repressive.
- **Matrix/scaffold attachment regions (MARs/SARs)**: AT-rich sequences proposed to anchor chromatin loops to the nuclear matrix. Their precise function and generality remain debated.
- **Nucleolar organizer regions**: tandem arrays of rRNA genes (45S rDNA) that nucleate the nucleolus.

### Repetitive and Mobile DNA

#### Transposable Elements as Noncoding Sequence and as Regulatory Reservoirs

Transposable elements (TEs) make up about half of the human genome and a much higher proportion of some plant genomes. They are typically classified as **retrotransposons** (LTR, LINE, SINE) and **DNA transposons**. Most copies are inactive, mutated relics.

TEs contribute functional noncoding sequence through **molecular domestication** or **exaptation**:

- Roughly 20% (some estimates range higher) of human regulatory elements, such as enhancers, promoters, and insulators, are derived from TEs, with more in lineage-specific regulatory networks.
- **Endogenous retrovirus LTRs** supply enhancers and promoters active in early embryos (HERVH, MERVL) and in placenta.
- **MER41** elements carry STAT1 binding sites that rewired interferon responses in primates.
- **SINE-derived CTCF binding sites** expanded insulator and loop anchor positions in rodent and primate lineages.
- **AmnSINE1** and other ultraconserved TE-derived elements function as developmental enhancers.
- Protein-coding genes were domesticated from TEs (syncytins from retroviral *env*, *RAG1/RAG2* from a *Transib* transposon).

TEs are also **mutagenic** and cause disease through insertion and recombination. Hosts control them with DNA methylation, histone H3K9me3 deposition (via KRAB zinc finger proteins and TRIM28), and small RNAs (piRNAs).

#### Tandem Repeats

| Type | Repeat unit | Approx. array size | Examples and relevance |
| --- | --- | --- | --- |
| **Microsatellites (STRs)** | 1–6 bp | <100 bp | Genotyping, forensics, repeat-expansion diseases |
| **Minisatellites (VNTRs)** | 10–100 bp | 0.1–20 kb | DNA fingerprinting (Jeffreys, 1985), *MUC1* VNTR |
| **Satellite DNA** | 5 bp to hundreds of bp | Mb scale | Alpha satellite (centromere), HSATII, beta satellite |
| **Telomeric repeats** | 6 bp (TTAGGG) | kb scale | Chromosome ends |

Repeat-expansion disorders illustrate the pathogenic potential of noncoding repeats:

| Disease | Repeat | Location | Mechanism |
| --- | --- | --- | --- |
| Fragile X syndrome | CGG | *FMR1* 5′ UTR | Hypermethylation and silencing at >200 repeats |
| Huntington disease | CAG | *HTT* exon 1 (coding) | Toxic polyglutamine protein (coding example for comparison) |
| Myotonic dystrophy type 1 | CTG | *DMPK* 3′ UTR | Toxic RNA gain of function sequesters MBNL |
| Friedreich ataxia | GAA | *FXN* intron 1 | Transcriptional repression |
| *C9orf72* ALS and frontotemporal dementia | GGGGCC | *C9orf72* intron 1 | RNA foci, dipeptide repeat proteins, and haploinsufficiency |
| Spinocerebellar ataxia type 10 | ATTCT | *ATXN10* intron 9 | Pentanucleotide repeat expansion |

#### Segmental Duplications

Segmental duplications (≥1 kb, ≥90% identity) make up about 5–7% of the human genome and are enriched at pericentromeric and subtelomeric regions. They are hotspots for nonallelic homologous recombination and have supplied lineage-specific gene families.

### Evidence of Function: Evolutionary Approaches

```mermaid
flowchart TD
    A["Evidence that a noncoding region is functional"] --> B["Evolutionary evidence"]
    A --> C["Biochemical evidence"]
    A --> D["Genetic evidence"]
    A --> E["Experimental perturbation"]
    B --> B1["Cross-species conservation: phastCons, phyloP, GERP"]
    B --> B2["Ultraconserved elements"]
    B --> B3["Population constraint: depletion of variants, LOEUF-like metrics for noncoding, gnomAD constraint"]
    B --> B4["Lineage-specific acceleration"]
    C --> C1["Open chromatin: DNase-seq, ATAC-seq"]
    C --> C2["TF binding: ChIP-seq, CUT&RUN"]
    C --> C3["Histone marks: H3K27ac, H3K4me1, H3K4me3"]
    C --> C4["Transcription: RNA-seq, CAGE, PRO-seq"]
    D --> D1["GWAS and fine-mapping"]
    D --> D2["eQTL and sQTL colocalization"]
    D --> D3["Pathogenic noncoding variants in rare disease"]
    E --> E1["Reporter assays and MPRA"]
    E --> E2["CRISPR deletion, CRISPRi and CRISPRa screens"]
    E --> E3["Base editing and saturation mutagenesis"]
    E --> E4["Transgenic and knock-in animals"]
```

#### Sequence Conservation

Purifying selection removes deleterious variants from functional sequence, so functional elements evolve more slowly than neutral sequence.

- **Constrained fraction**: comparison of 29 mammalian genomes estimated ~4.2% of the human genome to be under purifying selection, and larger alignments (Zoonomia, 240 mammals) estimated roughly 10% as evolutionarily constrained at base-level resolution using alternative definitions. Most constrained bases lie in noncoding sequence.
- **Conservation scores**: phastCons (probability of belonging to a conserved element), phyloP (site-wise conservation or acceleration), GERP (rejected substitutions).
- **Ultraconserved elements (UCEs)**: ≥200 bp with 100% identity between human, mouse, and rat (481 such elements were described in 2004). Many are noncoding enhancers near developmental transcription factor genes. Mouse knockouts of individual UCEs were often viable with mild phenotypes, which suggests redundancy and subtle fitness effects.
- **Conserved noncoding elements (CNEs)**: deeply conserved noncoding sequences, many in gene deserts flanking developmental regulators. **Genomic regulatory blocks** are regions in which target genes and their regulatory elements are kept in synteny.
- **Accelerated regions**: sequences conserved across vertebrates that show elevated substitution on a lineage, such as **human accelerated regions (HARs)**. *HAR1* overlaps a lncRNA expressed in the developing cortex.
- **Limits**: conservation misses recently evolved functions and functional elements with rapid turnover. Many enhancers and transcription factor binding sites diverge quickly in sequence while retaining functional output. Alignment failure at long distances also leads to false negatives.

#### Population Genetics Evidence

- Depletion of common variants in a region relative to expectation (**population constraint**) indicates selection within a species. Noncoding constraint metrics (for example, the Gnocchi score based on gnomAD) identify highly constrained noncoding regions, which are enriched in enhancers and near developmental genes.
- **Negative selection signatures** such as reduced nucleotide diversity, an excess of rare variants, and a skewed derived allele frequency spectrum identify constraint without requiring cross-species alignment.
- **Deleteriousness predictors** combine conservation, annotation, and machine learning (CADD, GERP, DANN, and deep learning sequence models such as Enformer and AlphaGenome-style architectures), and each has substantial error rates, particularly for noncoding variants.

#### Quantifying the Functional Fraction by Substitution Load

The genetic load argument limits how much of the genome can be under selection. If a fraction $f$ of sites is functional and each deleterious mutation reduces fitness, the load increases with the deleterious mutation rate $U$:

$$\bar{w} \approx e^{-U}$$

where $U = \mu \cdot L_{\text{func}}$ is the genome-wide deleterious mutation rate per generation, $\mu$ is the per-site mutation rate, and $L_{\text{func}}$ is the number of functional sites in which mutations are deleterious.

**Example**

Take $\mu = 1.2 \times 10^{-8}$ per site per generation, a haploid genome of $3.1 \times 10^{9}$ sites, and a functional fraction $f$. If $f = 0.10$ and every mutation in functional sites is deleterious:

$$U = 1.2\times10^{-8} \times 0.10 \times 3.1\times10^{9} \times 2 \approx 7.4$$

(the factor of 2 accounts for diploidy), giving $\bar{w} \approx e^{-7.4} \approx 6\times10^{-4}$. This is an unrealistic load, which was the basis of the argument that most of the genome cannot be functional in the selected-effect sense if most mutations in functional DNA were strongly deleterious. The calculation depends on assumptions: many mutations in functional sequence are only weakly deleterious or neutral, selection coefficients are distributed across a range, and fecundity and soft selection permit larger loads than the simple model implies. Estimates based on this logic therefore bound the fraction under strong selection, and they do not rule out additional weakly selected or lineage-specific function [Inference].

### Evidence of Function: Biochemical and High-Throughput Approaches

#### Consortium Projects

| Project | Scope | Contribution |
| --- | --- | --- |
| **ENCODE** | Encyclopedia of DNA Elements in human and mouse | Maps of accessibility, TF binding, histone marks, RNA, and chromatin interactions across cell types. Registry of candidate cis-regulatory elements (cCREs), about 1 million in human |
| **Roadmap Epigenomics** | Reference epigenomes of human tissues and cell types | Chromatin state maps (ChromHMM) |
| **FANTOM** | CAGE-based mapping of promoters and enhancers | Atlas of TSSs and eRNAs |
| **GTEx** | Gene expression and eQTLs across tissues | Links variants to expression changes |
| **modENCODE** | *Drosophila* and *C. elegans* | Functional element maps in model organisms |
| **4D Nucleome** | Nuclear organization | Hi-C, imaging, and nuclear architecture |
| **IGVF** | Impact of genomic variation on function | Systematic perturbation and prediction of variant effects |
| **GENCODE** | Reference gene annotation | Annotation of protein-coding genes, lncRNAs, and pseudogenes |

The 2012 ENCODE publication reported that about 80% of the human genome showed at least one biochemical signature, which sparked a debate. Critics argued that biochemical activity (such as transcription factor binding or transcription) does not establish fitness-relevant function, because a substantial amount of activity can be stochastic or tolerated noise. Supporters countered that regulatory annotation is useful independent of selection. The community has since moved toward reporting classes of evidence (biochemical, evolutionary, genetic, and perturbation) separately and using the term "candidate" for elements with biochemical support alone.

#### Assays for Regulatory Activity

| Assay | Measures | Notes |
| --- | --- | --- |
| **DNase-seq, ATAC-seq** | Chromatin accessibility | Marks active regulatory DNA, ATAC-seq needs far fewer cells |
| **ChIP-seq, CUT&RUN, CUT&Tag** | TF binding and histone modifications | Depends on antibody quality, CUT&Tag has low background |
| **Hi-C, Micro-C, Capture-C, HiChIP** | 3D contacts and loops | Resolution from kilobases (Hi-C) to nucleosome scale (Micro-C) |
| **CAGE, PRO-seq, GRO-seq** | TSSs and nascent transcription | Identifies eRNAs and unstable transcripts |
| **MPRA** (massively parallel reporter assay) | Regulatory activity of thousands to millions of sequences in parallel | Tests sequences outside native chromatin, so context is lost |
| **STARR-seq** | Enhancer activity of genomic fragments, genome-wide | Self-transcribing enhancers, plasmid context |
| **CRISPR deletion** | Effect of removing an element at its native locus | Gold standard but low throughput |
| **CRISPRi / CRISPRa screens** | Repression (dCas9-KRAB) or activation (dCas9-VP64 and derivatives) of regulatory elements at scale | Tiles elements, with readouts by expression or growth, but effects can spread across nearby sequence |
| **Saturation mutagenesis** | Effect of every possible single-nucleotide change in an element | Base-resolution function, as in *TERT* promoter and enhancer studies |
| **Perturb-seq** | CRISPR perturbation with single-cell RNA readout | Maps regulatory effects to transcriptomes |

#### Chromatin State Annotation

Combinations of histone marks define chromatin states, which are modeled with hidden Markov models (ChromHMM, Segway).

| Chromatin state | Typical marks | Interpretation |
| --- | --- | --- |
| Active promoter | H3K4me3, H3K27ac, DNase accessible | Transcription start site region of expressed gene |
| Active enhancer | H3K4me1, H3K27ac, accessible | Active distal regulatory element |
| Poised enhancer or bivalent promoter | H3K4me1 or H3K4me3 with H3K27me3 | Developmentally poised, common in stem cells |
| Transcribed gene body | H3K36me3 | Elongating Pol II |
| Polycomb-repressed | H3K27me3 | Facultative heterochromatin |
| Constitutive heterochromatin | H3K9me3, HP1 | Repeats, centromeres |
| Insulator | CTCF binding, cohesin | Loop anchor, domain boundary |
| Quiescent | No marks | Large portions of the genome |

#### Example: Scoring a Candidate Regulatory Element

A common first-pass analysis overlaps a candidate element with conservation and accessibility data. The Python example below computes the fraction of a region's bases above a conservation threshold and combines this with an accessibility overlap flag.

```python
import numpy as np

def conserved_fraction(phylop_scores, threshold=1.3):
    """Fraction of bases with phyloP above threshold (1.3 corresponds to p ~ 0.05 for conservation)."""
    scores = np.asarray(phylop_scores, dtype=float)
    return float(np.mean(scores >= threshold))

def candidate_score(phylop_scores, accessible, h3k27ac_signal,
                    ac_threshold=5.0, cons_cutoff=0.2):
    """Return a simple evidence tally for a regulatory element candidate.

    This is an illustrative heuristic. It is not a validated predictor.
    """
    cf = conserved_fraction(phylop_scores)
    evidence = {
        "conserved": cf >= cons_cutoff,
        "accessible": bool(accessible),
        "active_mark": h3k27ac_signal >= ac_threshold,
    }
    evidence["n_lines"] = sum(evidence.values())
    evidence["conserved_fraction"] = round(cf, 3)
    return evidence

# Toy 20-base element: a conserved core with a variable flank
phylop = [0.1, -0.4, 0.2, 1.8, 2.4, 3.1, 2.9, 1.5, 1.9, 2.2,
          2.7, 1.4, 0.3, -0.2, 0.5, 0.0, -0.8, 0.1, 0.2, 0.4]

result = candidate_score(phylop, accessible=True, h3k27ac_signal=8.2)
print(result)
```

**Output**

```text
{'conserved': True, 'accessible': True, 'active_mark': True, 'n_lines': 3, 'conserved_fraction': 0.4}
```

The thresholds, scales, and the three-line tally are illustrative. Real analyses use calibrated thresholds, tissue-matched data, and statistical enrichment tests, and a candidate element needs perturbation data to establish function.

#### Example: Command-Line Peak Calling and Overlap

```bash
# 1. Call open chromatin peaks from ATAC-seq alignments with MACS3
macs3 callpeak -t atac.bam -f BAMPE -g hs -n sample --nomodel \
    --shift -100 --extsize 200 -q 0.01

# 2. Overlap peaks with conserved elements (BED) and TSS-distal filter
bedtools intersect -a sample_peaks.narrowPeak -b conserved_elements.bed -wa -u \
    > conserved_open_regions.bed
bedtools intersect -a conserved_open_regions.bed -b tss_plusminus2kb.bed -v \
    > candidate_distal_enhancers.bed

# 3. Assign nearby genes (nearest-TSS rule, a heuristic)
bedtools closest -a candidate_distal_enhancers.bed -b tss_sorted.bed -d \
    > enhancer_nearest_gene.tsv
```

Parameters, preset names, and tool options vary between versions, so consult the documentation for the installed release. Assigning enhancers to the nearest gene is wrong in a substantial fraction of cases, because enhancers frequently skip nearer genes. Chromatin contact data or perturbation results are preferred for target assignment.

### Noncoding Variation and Disease

#### GWAS and Regulatory Variants

Roughly 90% of GWAS-associated variants lie outside protein-coding regions, and they are enriched in cell-type-specific enhancers and accessible chromatin. The standard approach to interpretation is:

1. **Fine-mapping** of the association signal to identify credible sets of candidate causal variants, taking linkage disequilibrium into account.
2. **Overlap with regulatory annotation** in relevant tissues or cell types.
3. **eQTL, caQTL, and splicing QTL colocalization**, to test whether the same variant drives a molecular trait and the disease trait.
4. **Functional testing** using MPRA, CRISPR perturbation, or allele-specific assays.

#### Well-Characterized Examples

| Locus | Variant or lesion | Mechanism | Phenotype |
| --- | --- | --- | --- |
| *FTO* intron 1 / *IRX3*, *IRX5* | rs1421085 T>C in an enhancer | Disrupts ARID5B binding, derepresses *IRX3/IRX5* in adipocyte precursors, shifting thermogenic to storing programs (proposed) | Obesity risk |
| *SORT1* (1p13) | rs12740374 | Creates a C/EBP binding site in a liver enhancer, raising *SORT1* expression | Lower LDL cholesterol and lower coronary risk |
| *BCL11A* enhancer | Common variants at an erythroid-specific enhancer | Reduces *BCL11A* expression, de-repressing fetal hemoglobin | Higher HbF. Basis of the CRISPR therapy exagamglogene autotemcel for sickle cell disease and β-thalassemia, which edits this enhancer |
| *TERT* promoter | C228T and C250T somatic mutations | Create ETS binding sites, activating telomerase | Common in melanoma, glioblastoma, and bladder cancer |
| *ZRS* (*SHH* limb enhancer) | Point mutations and duplications | Ectopic or increased *SHH* expression | Preaxial polydactyly and related limb malformations |
| *PAX6* downstream regulatory region (SIMO) | Deletions and translocations | Disrupt distal enhancers, reducing *PAX6* expression | Aniridia without coding mutation |
| *RET* enhancer | rs2435357 | Reduces *RET* enhancer activity | Hirschsprung disease risk |
| *LCT* enhancer (MCM6 intron) | −13910 C>T and others | Maintains lactase expression in adulthood | Lactase persistence, a classic example of recent selection on a regulatory variant |
| *Duffy* (*ACKR1*) promoter | GATA1 site variant (−67T>C) | Abolishes erythrocyte expression | Resistance to *Plasmodium vivax* |
| *HBB* locus deletion (δβ-thalassemia) | Deletions of LCR or intergenic elements | Silence β-globin genes | β-thalassemia |
| *FMR1* 5′ UTR CGG repeat | Expansion | Methylation and silencing | Fragile X syndrome |
| *MYC* 8q24 enhancer cluster | Risk SNPs | Alter long-range enhancer activity | Susceptibility to several cancers |

Noncoding variants can also act through **splicing** (deep intronic variants that activate cryptic exons, such as in *CFTR* and *ABCA4*), through **3′ UTR changes** that alter microRNA binding or polyadenylation, through **noncoding RNA genes** (for example mutations in *RNU4ATAC* in Taybi–Linder syndrome and in *RMRP* in cartilage–hair hypoplasia), and by **structural variants** that move enhancers (enhancer hijacking).

#### Disease Mechanisms Involving Noncoding Variants

- **Loss or gain of transcription factor binding sites** that change expression levels.
- **Altered chromatin architecture** through CTCF site disruption, which changes enhancer–promoter contacts.
- **Splicing disruption**, including creation of pseudo-exons.
- **Enhancer hijacking** by translocations or deletions, as in *IGH::MYC* and *GATA2* / *EVI1* rearrangements in leukemia.
- **Repeat expansion** with toxic RNA or epigenetic silencing.
- **Haploinsufficiency or dosage change** when regulatory deletions reduce expression of a dosage-sensitive gene.

#### Therapeutic Relevance

- **Enhancer editing**: the *BCL11A* erythroid enhancer edit is an approved ex vivo therapy for sickle cell disease and transfusion-dependent β-thalassemia (exagamglogene autotemcel).
- **Antisense oligonucleotides** can correct splicing created by deep intronic variants.
- **Noncoding RNA therapeutics** include siRNA and antisense drugs, plus miRNA mimics and inhibitors, though delivery and specificity remain challenges.
- **Variant interpretation** in clinical genetics increasingly includes noncoding regions, such as promoters, UTRs, and conserved enhancers, but the evidence standards for noncoding variants are less mature than for coding variants [Inference].

### The Debate over "Junk DNA"

The term **junk DNA** was popularized by Susumu Ohno in 1972, who argued that mutational load limits the fraction of DNA that can be under selection, and that much of the genome results from duplication and pseudogenization. Similar arguments appear in the "selfish DNA" proposals of Doolittle and Sapienza and of Orgel and Crick (1980), which treated transposons as genomic parasites that proliferate irrespective of benefit to the host.

Positions in the debate:

| View | Claim | Supporting evidence |
| --- | --- | --- |
| **Most of the genome is nonfunctional** (selected-effect) | Only ~5–15% is under selection | Genetic load arguments, C-value variation, onion test, constraint estimates, neutral theory |
| **Most of the genome is biochemically active and functional** | A large fraction has regulatory or RNA roles | ENCODE biochemical maps, pervasive transcription |
| **Middle position** | Functional elements are abundant, but the genome also contains substantial neutral and weakly selected DNA that serves no specific role | Combined evolutionary and experimental evidence. Many elements have weak or redundant effects |

Evidence and arguments often cited:

- **The onion test** (T. Ryan Gregory): any account of function must explain why an onion (*Allium cepa*, ~16 Gb) has about five times more DNA than a human. Pufferfish (*Takifugu rubripes*, ~400 Mb) have compact genomes with vertebrate-like gene complements and far less noncoding DNA, which shows that many vertebrates function with much smaller noncoding fractions.
- **Nucleotypic hypothesis**: genome size affects cell size, cell cycle duration, and developmental rate independently of the sequence, so bulk DNA might have functions as a structural mass without sequence-specific roles [Inference].
- **Neutral and nearly neutral theory**: in species with small effective population sizes (many eukaryotes), selection against slightly deleterious insertions is weak, so genome expansion by TE proliferation and noncoding accumulation is predicted to be more common (the **mutational hazard hypothesis** of Michael Lynch).
- **Pervasive transcription** is observed, but many transcripts are low abundance and rapidly degraded, and low-level transcription is expected to follow from transcription factor and polymerase binding at spurious sites.
- **Deletion studies**: knocking out multiple conserved noncoding regions in mice often yields subtle phenotypes. A large deletion of a ~1.5 Mb gene desert in mice (Nóbrega et al., 2004) produced viable animals with no obvious phenotype, though later work found functional consequences in some similar deserts, and the absence of laboratory phenotypes does not rule out fitness effects in nature.

Both extremes are poorly supported. The current consensus is that a substantial and growing set of noncoding elements is functional, the exact fraction depends on the definition, and a large part of many eukaryotic genomes probably has no specific function [Inference regarding the exact balance].

### Evolution of Noncoding Functional Elements

#### Enhancer and Binding-Site Turnover

Enhancer sequences often evolve rapidly while preserving expression patterns.

- **Binding site turnover**: individual transcription factor binding sites are gained and lost at high rates, with compensatory changes keeping the regulatory output (observed in *Drosophila* *even-skipped* stripe 2 enhancer orthologs and in comparative ChIP-seq across mammals, where a large fraction of binding events are species-specific).
- **Evolution of regulatory novelty**: changes in cis-regulatory elements are a major source of morphological evolution. Classic examples include loss of pelvic spines in freshwater stickleback fish via deletion of a *Pitx1* enhancer (*Pel*), pigmentation patterning in *Drosophila* (changes in *yellow* and *ebony* regulatory sequences), and eye loss in cave fish.
- **De novo gene birth and regulatory origin**: random sequences can contain transcription factor binding motifs at high rates, so new enhancers and promoters can arise from neutral sequence with few mutations [Inference regarding frequency].
- **Turnover estimates**: promoter-proximal binding is more conserved than distal enhancer binding, and enhancer turnover rates are lineage-dependent.

#### Quantifying Conservation Decay

For a neutral sequence, the expected fraction of conserved sites at divergence $d$ (substitutions per site) decays as the probability that no substitution occurred at a site. Under a simple Jukes–Cantor model, the probability that a site is identical in two sequences is:

$$P(\text{identical}) = \frac{1}{4} + \frac{3}{4}\,e^{-\frac{4}{3}d}$$

**Example**

For two neutral regions separated by a corrected distance $d = 0.5$ substitutions per site (roughly the divergence between human and mouse at neutral sites):

$$P(\text{identical}) = 0.25 + 0.75\,e^{-0.6667} = 0.25 + 0.75(0.5134) \approx 0.635$$

About 63% of neutral sites are expected to be identical in the alignment, and most of those matches are not functional signal. Functional elements are detected as stretches where identity far exceeds this expectation. Noncoding elements under moderate constraint, with short motifs, produce only modest elevation, which is why detection depends on statistical models with many species rather than on pairwise identity alone.

#### Exaptation and Origin of New Elements

- **TE-derived** regulatory sequences are the largest known source of new regulatory elements in mammalian lineages.
- **Gene duplication with regulatory subfunctionalization**: duplicated genes partition ancestral regulatory elements (the duplication–degeneration–complementation model).
- **Pseudogene to lncRNA conversion**: for example, *Xist* arose in the eutherian lineage from a protein-coding gene (*Lnx3*) combined with transposon-derived repeats.
- **Genome streamlining** in some lineages (pufferfish, birds, bats) is associated with reduced TE content and deletion bias, so genome size depends on the balance between insertion and deletion.

### Noncoding DNA in Prokaryotes and Compact Genomes

Bacterial and archaeal genomes are gene-dense (about 85–90% coding), but noncoding DNA there is overwhelmingly functional.

- **Promoters** with −10 (TATAAT) and −35 (TTGACA) elements recognized by σ factors.
- **Operators, terminators, attenuators, and riboswitches**: structured mRNA leader elements that bind metabolites and control transcription or translation.
- **Small regulatory RNAs (sRNAs)**, such as the Hfq-dependent sRNAs (*RyhB*, *MicF*, *DsrA*), which base-pair with target mRNAs.
- **CRISPR arrays**: repeats and spacers that store a record of past infections and guide Cas nucleases.
- **Origin of replication (*oriC*)** and **terminus** (*ter*) sites, with DnaA boxes at *oriC*.
- **REP and ERIC elements and insertion sequences**: repetitive elements that influence genome plasticity.
- **Intergenic regions** typically contain regulatory signals, and their length scales with regulatory complexity.

In bacteria with strong genome reduction, such as endosymbionts, noncoding DNA is lost rapidly, and pseudogenes accumulate then disappear, consistent with deletion bias.

### Methods for Discovering Functional Noncoding Elements

```mermaid
flowchart TD
    A["Goal: find and validate functional noncoding elements"] --> B["Discovery"]
    B --> B1["Comparative genomics: multispecies alignments, constraint scores"]
    B --> B2["Epigenomic profiling: ATAC-seq, ChIP-seq, CUT&Tag, Hi-C"]
    B --> B3["Population genetics: variant depletion"]
    B --> B4["Machine learning: sequence-to-function models"]
    B1 --> C["Candidate elements"]
    B2 --> C
    B3 --> C
    B4 --> C
    C --> D["Target gene assignment"]
    D --> D1["3D contacts: Capture-C, HiChIP, ABC model"]
    D --> D2["eQTL and CRISPRi screen links"]
    C --> E["Functional validation"]
    E --> E1["MPRA and STARR-seq"]
    E --> E2["CRISPR deletion, CRISPRi, base editing"]
    E --> E3["Transgenic reporters and animal models"]
    D1 --> F["Annotated regulatory element with target gene and effect size"]
    D2 --> F
    E1 --> F
    E2 --> F
    E3 --> F
```

**Activity-by-contact (ABC) model**: predicts enhancer–gene links by combining enhancer activity (from accessibility and H3K27ac) with contact frequency, and performs better than nearest-gene assignment when benchmarked against CRISPR perturbation data. Validation sets for such models are limited to the cell types and loci tested [Inference regarding generalization].

**Sequence-to-function deep learning**: convolutional and transformer-based models (DeepSEA, Basenji, Enformer, and later models) predict chromatin accessibility, TF binding, and expression from DNA sequence, and can score the effect of variants in silico. Their predictions for distal regulatory effects, and their performance on rare or unseen cell types, remain imperfect, and in silico predictions require experimental confirmation.

### Common Misconceptions

- Noncoding DNA is not the same as junk DNA. Noncoding DNA includes both well-established functional elements and sequences with no known function.
- Lack of conservation does not prove lack of function, and conservation does not prove a specific function. Rapidly turning-over enhancers and lineage-specific elements are functional but poorly conserved.
- Biochemical activity does not prove fitness-relevant function. Transcription factor binding and transcription occur at many nonfunctional sites.
- The nearest gene is not necessarily the target gene of an enhancer.
- Enhancers do not always act at a distance. Many act within a few kilobases, and distance is not by itself a mark of enhancer identity.
- Noncoding RNAs are not all functional, and not all are regulatory. Many are rapidly degraded, and the functional lncRNA fraction is uncertain.
- A viable knockout with no obvious phenotype does not mean that an element is dispensable in natural environments, because subtle fitness effects and redundancy are common.
- Genome size is not a measure of biological complexity.
- Introns are not all useless. They contain regulatory signals, noncoding RNA genes, and splicing control sequences, though much intronic sequence is probably neutral.

**Conclusion**

Noncoding DNA comprises the large majority of the human genome and includes cis-regulatory elements (promoters, enhancers, silencers, and insulators), genes for functional noncoding RNAs, structural elements (centromeres, telomeres, replication origins), and a large reservoir of transposable element-derived and repetitive sequence. Function can be defined by selected effect or by causal biochemical role, and this distinction explains much of the disagreement over how much of the genome is functional. Evidence for function comes from cross-species conservation, population constraint, biochemical profiling, genetic association, and direct perturbation, and each has distinct strengths and blind spots. Noncoding variants underlie most GWAS signals and several well-characterized diseases, and enhancer editing has reached clinical use. The current evidence supports a middle position, in which a substantial and still incompletely mapped set of noncoding elements is functional, whereas a considerable share of many eukaryotic genomes is probably neutral or only weakly selected.

**Related Topics**

- Transposable elements and regulatory innovation
- Enhancer–promoter communication and 3D genome organization
- Topologically associating domains, CTCF, and cohesin
- Long noncoding RNAs and microRNA biology
- Centromere and telomere structure and evolution
- Chromatin states, histone modifications, and epigenomic annotation
- Comparative genomics and evolutionary constraint
- Ultraconserved elements and human accelerated regions
- Massively parallel reporter assays and CRISPR regulatory screens
- GWAS fine-mapping and noncoding variant interpretation
- Repeat-expansion disorders
- The C-value paradox and genome size evolution
- Neutral theory and the mutational hazard hypothesis
- Sequence-to-function deep learning models
- Regulatory evolution and morphological change