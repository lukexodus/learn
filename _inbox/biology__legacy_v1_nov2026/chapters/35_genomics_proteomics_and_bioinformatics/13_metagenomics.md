## Metagenomics


### Overview

**Metagenomics** is the study of genetic material recovered directly from environmental or host-associated samples, without first isolating and culturing individual organisms. A **metagenome** is the collective genomic content of all organisms (bacteria, archaea, viruses, fungi, protists and sometimes host cells) in a sample. A **microbiome** is the community of microorganisms together with their habitat, and a **microbiota** is the community of organisms itself. These terms are often used loosely and interchangeably.

The field developed because the great majority of microbial species in most environments have not been cultivated in the laboratory, a observation often called the "great plate count anomaly". Sequencing DNA straight from a sample bypasses that limit and lets researchers ask who is present, what genes they carry, and what they might be doing.

**Key Points**

- Two broad families of approach exist: **amplicon (marker-gene) sequencing**, which targets one conserved gene, and **shotgun metagenomics**, which sequences all DNA in the sample.
- Amplicon sequencing answers "who is there?" (taxonomic composition). Shotgun sequencing can additionally answer "what can they do?" (functional gene content) and can recover genomes.
- DNA shows **potential**, not **activity**. Gene presence does not prove expression. Metatranscriptomics, metaproteomics and metabolomics address activity.
- Metagenomic data are **compositional**: sequencing yields relative, not absolute, abundances, which strongly affects statistics.
- Results depend on every step, including sampling, DNA extraction, library preparation, sequencing platform, reference database and software.

---

### Prerequisites

**We need these first because** every later step (reading taxonomy tables, interpreting diversity, assembling genomes) depends on them.

#### DNA sequencing and reads

- DNA sequencing converts DNA into digital strings of bases (A, C, G, T). Each string is a **read**. Reads are stored in **FASTQ** format, which pairs each base with a **Phred quality score** $Q$:

$$Q = -10\log_{10}(P_{\text{error}})$$

For example, $Q=20$ means a 1% error probability and $Q=30$ means 0.1%.

- **Short-read platforms** (for example Illumina) produce reads of roughly 100 to 300 bases with low per-base error. **Long-read platforms** (for example PacBio HiFi and Oxford Nanopore) produce reads from thousands to tens of thousands of bases (and longer), which helps assembly and resolving repeats. Error profiles and accuracy of long-read chemistry have improved over time and vary by version, so check current specifications.

#### The 16S rRNA gene

Bacteria and archaea carry ribosomal RNA genes whose sequences contain **conserved regions** (nearly identical across taxa, usable as primer-binding sites) interspersed with **variable regions** (V1 to V9, which differ between taxa and act as a fingerprint). The 16S rRNA gene is about 1,500 bases long. Fungi are commonly profiled using the **ITS (internal transcribed spacer)** region and 18S rRNA gene instead.

#### Taxonomy

Organisms are classified in a ranked hierarchy: domain, phylum, class, order, family, genus, species (and strain below species). Short marker-gene reads often cannot be resolved reliably to species level, so genus is a common reporting rank for amplicon data.

#### Diversity vocabulary

- **Richness**: the number of distinct taxa in a sample.
- **Evenness**: how equally abundant those taxa are.
- **Alpha diversity**: diversity *within* one sample.
- **Beta diversity**: difference in composition *between* samples.
- **Relative abundance**: the fraction of a sample's reads assigned to a taxon, so values within a sample sum to 1.

#### Genome assembly and k-mers

- A **k-mer** is a substring of length $k$. A read of length $L$ contains $L-k+1$ k-mers.
- **Assembly** merges overlapping reads into longer sequences called **contigs**. Reads are overlapped directly (overlap-layout-consensus) or via a **de Bruijn graph**, in which nodes are k-mers and edges link k-mers that overlap by $k-1$ bases.
- **Coverage (depth)** is the average number of reads covering each base of a genome:

$$\text{coverage} = \frac{N \times L}{G}$$

where $N$ is the number of reads, $L$ the read length and $G$ the genome length.

**Worked example:** 2 million reads of 150 bases drawn from a 5 Mb genome give $\text{coverage} = \frac{2{,}000{,}000 \times 150}{5{,}000{,}000} = 60\times$.

In a metagenome this idea becomes harder, because each species has its own, different coverage that depends on its abundance in the sample.

---

### Core Concept: Why Metagenomics Is Not Just "Genomics, Bigger"

**Concrete before abstract.** Imagine a stool sample containing three bacterial species, A, B and C, present in a 10:3:1 ratio, and you sequence 1,300,000 reads.

- Expected reads from A: about 1,000,000. From B: about 300,000. From C: about 100,000 (assuming equal genome sizes and unbiased extraction).
- Species A therefore gets deep coverage and assembles well. Species C gets shallow coverage and may fragment into many short contigs or be missed entirely.

This produces the field's defining difficulties:

1. **Uneven coverage:** rare organisms are poorly sampled. Sequencing deeper helps with diminishing returns.
2. **Mixed genomes:** reads from different species can be assembled together incorrectly (**chimeras**), especially at conserved genes.
3. **Closely related strains:** near-identical genomes collapse into one contig or fragment the assembly at points of difference.
4. **Compositional data:** if A doubles in absolute number, the relative fractions of B and C *appear* to fall even though their absolute numbers did not change.
5. **Host and contaminant DNA:** human samples may be dominated by host reads, and low-biomass samples are strongly affected by reagent contamination.

---

### Approaches

| Approach | What is sequenced | Typical question | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Amplicon / marker-gene** (16S, 18S, ITS) | PCR product of one gene | Who is present? How do communities differ? | Inexpensive, works with low DNA and high host content, mature pipelines | Primer bias, copy-number variation, genus-level resolution, no direct functional information |
| **Shotgun metagenomics** | Fragments of all DNA | What taxa and genes are present? | Taxonomy plus function, strain-level analysis, genome recovery, includes viruses and eukaryotes | Costlier, needs more DNA, heavy computation, host DNA dilutes microbial signal |
| **Long-read metagenomics** | Long reads of all DNA | Complete genomes, mobile elements, structural variants | Better contiguity, resolves repeats | Higher DNA input and cost, error and throughput considerations |
| **Metatranscriptomics** | RNA (as cDNA) | Which genes are expressed? | Activity | RNA is unstable, host and rRNA removal needed |
| **Viromics** | Virus-enriched fraction | Which viruses are present? | Viral discovery | No universal marker gene, enrichment bias |
| **Hi-C / proximity ligation metagenomics** | Cross-linked DNA | Which contigs belong to the same cell, which plasmids belong to which host? | Links mobile elements to hosts | Specialized protocol |
| **Functional (expression-based) metagenomics** | Cloned environmental DNA tested for phenotype | Which clones confer an activity (for example antibiotic resistance)? | Discovers novel genes without sequence similarity | Low throughput, host expression limitations |

---

### Study Design and Sample Handling

**Design principles**

- Define the question first, since it determines whether amplicon or shotgun sequencing is suitable.
- Use adequate **biological replication**. Repeated sampling of the same individual is not independent replication of a population.
- Record **metadata** (collection time, site, storage, subject covariates, antibiotic or medication use, diet, geography). Metadata are what make the data interpretable.
- **Randomize** samples across extraction and sequencing batches so that batch is not confounded with the variable under study.

**Sampling and storage**

- Preserve community composition at collection, through rapid freezing (commonly at −80 °C) or chemical stabilizers designed for DNA. Storage conditions can shift community profiles, so keep them uniform across a study.
- Avoid repeated freeze-thaw cycles.

**DNA extraction**

- Extraction method strongly influences results. Gram-positive bacteria, spores and fungi have tough cell walls, and **bead-beating** (mechanical lysis) improves their recovery relative to purely chemical lysis.
- Different kits produce different community profiles, so one method must be used for all samples in a comparison.

**Controls**

| Control | Purpose |
| --- | --- |
| **Negative (blank) controls** (extraction blank, PCR water blank) | Reveal reagent and laboratory contaminants. Essential for low-biomass samples (for example blood, tissue, cleanrooms, air) |
| **Positive controls / mock communities** (defined mixtures of known organisms) | Measure bias in extraction, amplification and bioinformatics. Staggered or even-composition mock communities each give different information |
| **Spike-ins** (known quantities of exogenous cells or DNA) | Enable estimates of absolute abundance |

**Low biomass warning.** When true microbial DNA is scarce, contaminant DNA from reagents can dominate the data. Claims about microbes in sites formerly thought sterile require stringent controls and decontamination analysis.

---

### Amplicon Sequencing Workflow

1. **Primer selection:** primers target conserved sites flanking variable regions (for example V4 or V3–V4 of 16S). Different regions and primer pairs capture different taxa with different efficiency.
2. **PCR amplification and barcoding:** each sample gets a unique index so many samples can be pooled into one sequencing run (**multiplexing**).
3. **Sequencing:** commonly paired-end short reads. Full-length 16S sequencing with long reads is also used and improves taxonomic resolution.
4. **Demultiplexing and quality control:** assign reads to samples, trim primers and low-quality ends.
5. **Denoising or clustering:** convert reads to feature units (below).
6. **Chimera removal:** remove artificial hybrid sequences formed during PCR.
7. **Taxonomic assignment** against a reference database.
8. **Feature table construction** (samples by features, counts).
9. **Downstream analysis** (diversity, differential abundance).

#### OTUs versus ASVs

| Unit | Definition | Notes |
| --- | --- | --- |
| **OTU (operational taxonomic unit)** | Sequences clustered at a similarity threshold (traditionally 97% identity) | Cluster boundaries depend on the dataset and algorithm. Hides single-nucleotide variation |
| **ASV (amplicon sequence variant)** | An exact sequence inferred after error modeling (denoising) | Resolution to single-nucleotide differences. Comparable across studies using the same marker region |

Denoising tools include DADA2 and Deblur. Pipelines such as QIIME 2 and mothur wrap these steps.

#### Marker-gene databases

| Database | Marker | Notes |
| --- | --- | --- |
| SILVA | 16S/18S (and 23S/28S) rRNA | Large, curated alignments |
| Greengenes2 | 16S rRNA | Updated successor to the original Greengenes |
| RDP | 16S rRNA | Classic classifier and database |
| UNITE | Fungal ITS | Species hypotheses for fungi |
| GTDB | Genome-based taxonomy | Taxonomy built from genomes, differs in some names from NCBI taxonomy |

*Taxonomic names and database versions change, so report which database and version were used.*

**Limitations specific to 16S**

- **Copy number variation:** bacterial genomes carry from one to over a dozen 16S copies, so read counts do not map directly onto cell counts. Some pipelines apply copy number correction, with limited accuracy.
- **Resolution:** closely related species or strains can share identical 16S sequence over a short region.
- **Functional inference** from 16S (with tools such as PICRUSt2) predicts gene content from related reference genomes. [Inference] These predictions are a hypothesis-generating approximation and are less reliable for poorly represented taxa or for strain-specific functions.

---

### Shotgun Metagenomics Workflow

```mermaid
flowchart TD
    A["Sample collection and DNA extraction"] --> B["Library preparation and sequencing"]
    B --> C["Raw reads: FASTQ"]
    C --> D["Quality control and adapter trimming"]
    D --> E["Host and contaminant read removal"]
    E --> F{"Analysis route"}
    F -->|Read-based| G["Taxonomic profiling: marker genes or k-mers"]
    F -->|Read-based| H["Functional profiling: gene and pathway abundance"]
    F -->|Assembly-based| I["Metagenome assembly into contigs"]
    I --> J["Gene prediction and annotation"]
    I --> K["Binning contigs into MAGs"]
    K --> L["MAG quality assessment and taxonomy"]
    G --> M["Statistics and interpretation"]
    H --> M
    J --> M
    L --> M
```

#### Step-by-step

1. **Quality control:** examine read quality (for example with FastQC and MultiQC), remove adapters and low-quality bases (for example Trimmomatic, fastp, Cutadapt).
2. **Host removal:** align reads to the host genome (for example human) and discard matches, which reduces storage, compute and privacy concerns for human samples.
3. **Choose read-based, assembly-based, or both.**

#### Read-based profiling

Reads are compared directly with reference collections, without assembling.

| Strategy | Principle | Example tools |
| --- | --- | --- |
| **Marker-gene based** | Map reads to clade-specific marker genes. Fast and fairly precise | MetaPhlAn |
| **k-mer based** | Match k-mers of each read against a database of genomes, assign to lowest common ancestor (LCA) | Kraken2 (often with Bracken to re-estimate abundance), Centrifuge |
| **Alignment based** | Align reads to reference genomes or protein databases | Bowtie2, BWA, DIAMOND (protein level) |

**Strengths:** fast, no assembly needed, works for low-abundance organisms that would not assemble. **Weaknesses:** limited to organisms represented in the reference database. Novel organisms are assigned too coarsely or not at all.

**Lowest common ancestor (LCA).** When a k-mer or read matches several taxa, it is assigned to the deepest taxonomic rank shared by all matches. A read matching two species of one genus is assigned to that genus.

#### Functional profiling

- Reads or predicted genes are annotated against functional databases and summarized as abundances of gene families or pathways.

| Resource | Content |
| --- | --- |
| KEGG (KOs, modules) | Orthologous gene groups and pathways |
| eggNOG | Orthologous groups with functional annotation |
| COG | Clusters of orthologous groups |
| Pfam, InterPro | Protein domains and families |
| CAZy | Carbohydrate-active enzymes |
| CARD, ResFinder | Antibiotic resistance genes |
| UniRef | Clustered protein sequences |
| MetaCyc | Metabolic pathways |

HUMAnN is a widely used pipeline that combines taxonomic profiling with pathway abundance estimates. Functional annotation is transferred by sequence similarity, so annotation can be wrong or missing, and many predicted genes in environmental samples have no known function (**hypothetical proteins**).

**Normalization of functional abundance.** Longer genes capture more reads, so counts are length-normalized. A common measure is reads per kilobase per million (RPKM) or transcripts per million (TPM), where for gene $i$ with read count $c_i$ and length $l_i$ (in kilobases):

$$\text{RPK}_i = \frac{c_i}{l_i}, \qquad \text{TPM}_i = \frac{\text{RPK}_i}{\sum_j \text{RPK}_j}\times 10^{6}$$

#### Assembly-based analysis

**Assembly.** Metagenome assemblers (for example MEGAHIT and metaSPAdes for short reads, metaFlye and hifiasm-meta for long reads) build de Bruijn or overlap graphs from mixed communities. Typical consequences:

- Abundant organisms assemble into long contigs, rare ones into fragments or not at all.
- Strain mixtures produce branching ("bubbles") in the graph that assemblers must resolve or break.
- Assemblies are evaluated by metrics such as **N50** (the contig length such that contigs of at least that length contain half the assembled bases) and by mapping reads back to the contigs.

**Gene prediction.** Prokaryotic genes are predicted with tools such as Prodigal (metagenome mode) and annotated with pipelines such as Prokka or Bakta.

**Binning to metagenome-assembled genomes (MAGs).** Contigs from the same organism are grouped using signals that tend to be shared across a genome:

| Signal | Rationale |
| --- | --- |
| **Tetranucleotide frequency (composition)** | Genomes have characteristic k-mer usage biases |
| **Differential coverage across samples** | Contigs from one organism rise and fall in abundance together across several samples |
| **Hi-C / linkage information (optional)** | Contigs physically in the same cell are cross-linked |
| **Single-copy marker genes** | Assist in assessing and refining bins |

Common binners include MetaBAT 2, MaxBin2, CONCOCT, VAMB and SemiBin2. Bin refinement tools (for example DAS Tool, MetaWRAP) combine results from several binners. Binning works best with multiple samples that provide coverage variation.

**MAG quality assessment.** Tools such as **CheckM2** and **CheckM** estimate **completeness** (fraction of expected single-copy marker genes present) and **contamination** (fraction present more than once). The **MIMAG standard** (Minimum Information about a Metagenome-Assembled Genome) defines tiers.

| Tier | Completeness | Contamination | Additional requirements |
| --- | --- | --- | --- |
| High-quality draft | > 90% | < 5% | Presence of 5S, 16S and 23S rRNA genes and at least 18 tRNAs |
| Medium-quality draft | ≥ 50% | < 10% | None beyond the thresholds |
| Low-quality draft | < 50% | < 10% | None beyond the thresholds |

Taxonomy of MAGs is commonly assigned with GTDB-Tk. Dereplication tools (for example dRep) group near-identical genomes, with 95% average nucleotide identity (ANI) as a widely used species-level boundary:

$$\text{ANI} = \frac{\sum \text{aligned identical bases (over aligned fragments)}}{\sum \text{aligned bases}}\times 100$$

[Inference] Because MAGs are composites built from fragments assigned by statistical signals, a MAG can contain misassigned contigs even when its checks look good, and it may collapse multiple closely related strains into one representative sequence.

**Read-based versus assembly-based**

| Feature | Read-based | Assembly-based |
| --- | --- | --- |
| Speed and compute | Lower | Higher |
| Dependence on references | High | Lower (can find novel organisms) |
| Detects rare taxa | Better, if in the database | Poorer, they may not assemble |
| Novel genomes | No | Yes (MAGs) |
| Gene context (operons, mobile elements) | No | Yes |
| Strain-level resolution | Limited | Possible (with careful analysis) |

---

### Viruses, Plasmids and Mobile Elements

- Viruses lack a universal marker gene, so detection relies on similarity to known viral sequences, protein-family signatures, genomic features and machine learning classifiers. Tools such as geNomad, VirSorter2 and DeepVirFinder identify viral and plasmid sequences in assemblies, and CheckV assesses viral genome quality.
- **Bacteriophages** are abundant in many environments, and a large fraction of viral sequences in metagenomes lack close relatives in databases (sometimes called viral "dark matter").
- **Prophages** (phage genomes integrated into bacterial chromosomes) can be hard to distinguish from host sequence.
- **Plasmids** and other mobile genetic elements carry traits such as antibiotic resistance, so linking them to hosts (through Hi-C, long reads or co-abundance) is informative.
- CRISPR spacer sequences in bacterial genomes record past viral encounters, so matching spacers to viral contigs can link viruses to hosts.

---

### Antimicrobial Resistance and Other Functional Targets

- The collection of antibiotic resistance genes in a community is its **resistome**. Tools and databases such as CARD (with RGI), ResFinder and AMRFinderPlus screen reads or contigs for resistance determinants.
- Detecting a resistance gene does not prove phenotypic resistance in the host organism, since expression, regulation and genetic context matter.
- Other targeted analyses include **biosynthetic gene clusters** (BGCs) for natural products (for example antiSMASH), **carbohydrate-active enzymes** (CAZymes), virulence factors, and metal or xenobiotic resistance genes.

---

### Diversity and Statistical Analysis

#### Preparing the feature table

- A feature table holds counts for each taxon or gene in each sample. Sequencing depth differs between samples, so raw counts are not directly comparable.
- Options include **rarefaction** (subsampling every sample to the same depth), normalization (for example total-sum scaling), and compositional transformations. Each has trade-offs, and the choice should be justified.
- Filter features with very low prevalence or abundance, and remove contaminants identified through negative controls (for example with the decontam R package).

#### Alpha diversity

| Metric | Formula | What it emphasizes |
| --- | --- | --- |
| **Observed richness** | $S$ (number of taxa) | Presence only |
| **Shannon index** | $H' = -\sum_{i=1}^{S} p_i \ln p_i$ | Richness and evenness, sensitive to rare taxa |
| **Simpson index** | $D = \sum_{i=1}^{S} p_i^{2}$ (often reported as $1-D$) | Dominant taxa |
| **Pielou's evenness** | $J = H'/\ln S$ | Evenness only |
| **Faith's phylogenetic diversity** | Sum of branch lengths on a phylogenetic tree spanned by the sample's taxa | Evolutionary breadth |

where $p_i$ is the relative abundance of taxon $i$.

**Worked example.** A sample with three taxa at relative abundances 0.5, 0.3 and 0.2:

$$H' = -(0.5\ln0.5 + 0.3\ln0.3 + 0.2\ln0.2) = 0.3466 + 0.3612 + 0.3219 = 1.0297$$



$$J = \frac{1.0297}{\ln 3} = \frac{1.0297}{1.0986} \approx 0.937$$

An evenly split sample (each 1/3) gives $H' = \ln 3 = 1.0986$ and $J = 1$. The shifted sample is slightly less diverse because of its unevenness.

**Rarefaction curves** plot the number of taxa observed against sequencing depth. A curve that has plateaued suggests that further sequencing of that sample would add few new taxa.

#### Beta diversity

| Metric | Notes |
| --- | --- |
| **Bray–Curtis dissimilarity** | $BC_{jk} = 1 - \dfrac{2\sum_i \min(x_{ij},x_{ik})}{\sum_i x_{ij} + \sum_i x_{ik}}$. Abundance-based. Ranges from 0 (identical) to 1 (no shared taxa) |
| **Jaccard distance** | Presence and absence only |
| **UniFrac (unweighted and weighted)** | Phylogeny-aware. Weighted version also uses abundance |
| **Aitchison distance** | Euclidean distance on centered log-ratio transformed data. Respects compositional structure |

**Worked example (Bray–Curtis).** Sample 1 has counts (10, 5, 0) for taxa A, B, C and sample 2 has (6, 5, 4).

$$\sum_i \min = \min(10,6)+\min(5,5)+\min(0,4) = 6+5+0 = 11$$



$$BC = 1 - \frac{2\times 11}{15 + 15} = 1 - \frac{22}{30} \approx 0.267$$

**Ordination and testing**

- **PCoA** (principal coordinates analysis) or **NMDS** visualizes distances between samples in low dimensions. **PCA** on transformed data is also used.
- **PERMANOVA** tests whether group centroids differ in a distance space, using permutations. Because PERMANOVA is sensitive to differences in dispersion, a companion test of homogeneity of dispersion (for example PERMDISP) should be run, since a significant result can reflect unequal spread rather than a shift in center.
- Interpret PERMANOVA's $R^2$ as the fraction of variance explained by the grouping, with the caveat that it is not directly comparable across different studies.

#### Differential abundance

Finding taxa or genes that differ between groups is one of the hardest statistical problems in the field because of three data properties:

1. **Compositionality:** abundances are relative, so an increase in one taxon produces apparent decreases in others.
2. **Sparsity:** most taxa are absent from most samples (many zeros).
3. **Overdispersion** and varying sequencing depth.

Common approaches include:

| Method | Idea |
| --- | --- |
| **ANCOM-BC, ALDEx2, LinDA** | Explicitly model compositionality |
| **MaAsLin 2/3** | Flexible linear models with covariates and random effects |
| **DESeq2, edgeR** (adapted from RNA-seq) | Negative binomial models, may be sensitive to compositional effects |
| **CLR + linear model** | Centered log-ratio transformation, then standard models |

The **centered log-ratio (CLR)** transformation for a sample with $D$ features and values $x_1,\dots,x_D$ is:

$$\text{clr}(x_i) = \ln\!\left(\frac{x_i}{g(\mathbf{x})}\right), \qquad g(\mathbf{x}) = \left(\prod_{j=1}^{D}x_j\right)^{1/D}$$

Zeros must be handled first (commonly by adding a pseudocount or using a replacement method), and that choice can influence results. [Unverified] Published benchmarks show that different differential abundance methods can give noticeably different lists of significant taxa on the same dataset, so using more than one method and reporting agreement is a recommended practice rather than a guarantee of correctness.

**Multiple testing.** Correct for testing many features, for example with the Benjamini–Hochberg false discovery rate procedure: sort the $m$ $p$-values and reject hypotheses up to the largest $i$ such that:

$$p_{(i)} \le \frac{i}{m}\,\alpha$$

**Association is not causation.** Microbiome associations with disease may reflect reverse causation (the disease changes the microbiome), diet, medication or other confounders. Causal claims need interventional or mechanistic evidence (for example gnotobiotic animal models or controlled trials).

#### Absolute versus relative abundance

Sequencing gives proportions. Absolute abundances can be approximated by combining proportions with an independent estimate of total microbial load (for example quantitative PCR, flow cytometry, or spike-in standards). Conclusions can differ substantially between relative and absolute views of the same data.

---

### Strain-Level and Population Analysis

- **Strain-level profiling** distinguishes organisms within a species, using single-nucleotide variants in marker genes or whole genomes, or gene presence and absence. Tools include StrainPhlAn, inStrain and others.
- **Pangenome** analysis separates **core genes** (present in all strains of a species) from **accessory genes** (present in some). Open pangenomes keep gaining new genes as more strains are sequenced.
- **Horizontal gene transfer** (transfer of genes between organisms by plasmids, phages or uptake of DNA) shapes the accessory genome and spreads traits such as antibiotic resistance.
- **Strain tracking** applies the same idea to ask whether a strain found in one sample (for example a donor) is also found in another (for example a recipient after fecal transplant).

---

### Quality Control, Contamination and Bias

| Issue | Description | Mitigation |
| --- | --- | --- |
| **Reagent and lab contaminants** | Microbial DNA in kits and reagents ("kitome") | Negative controls, decontamination tools, report control results |
| **Cross-sample contamination ("well-to-well" or index hopping)** | Reads assigned to the wrong sample | Unique dual indexing, plate layout controls |
| **Extraction bias** | Differential lysis of cell types | One consistent method, mock community controls |
| **PCR bias (amplicon)** | Primer mismatch, GC content, chimeras | Primer evaluation, mock communities, chimera removal |
| **Database bias** | Over-representation of well-studied organisms (for example human pathogens) | Use up-to-date, appropriate databases, report version |
| **Host DNA** | Fraction of reads from the host | Host depletion in wet lab or computational removal |
| **Batch effects** | Technical variation between runs or extraction batches | Randomization, batch as covariate, bridging samples |
| **Index of sequencing depth** | Insufficient depth to capture rare taxa or assemble genomes | Depth estimates (for example Nonpareil for metagenome coverage) |

**Nonpareil** and similar tools estimate how much of the community's diversity a dataset has captured, based on read redundancy.

---

### Reference Resources and Data Sharing

| Resource | Purpose |
| --- | --- |
| NCBI SRA, ENA | Raw sequence archives |
| MGnify (EMBL-EBI) | Analysis and archive of microbiome data |
| MG-RAST | Metagenome analysis server and repository |
| JGI IMG/M | Genome and metagenome comparative analysis |
| Qiita | Microbiome study management and analysis |
| Earth Microbiome Project, Human Microbiome Project, MetaHIT | Large reference datasets and protocols |
| GTDB, UHGG (Unified Human Gastrointestinal Genome collection) | Genome catalogs |

Studies should deposit raw reads and metadata using community standards such as **MIxS** (Minimum Information about any (x) Sequence) checklists, and share code and parameter settings.

---

### Illustration: Amplicon versus Shotgun

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img" aria-label="Comparison of amplicon and shotgun metagenomic workflows">
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Amplicon versus Shotgun Metagenomics (svg_diagram)</text>
<text x="225" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f5fbf">Amplicon (marker gene)</text>
<rect x="95" y="70" width="260" height="38" rx="6" fill="#e8f1fb" stroke="#444444" />
<text x="225" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Community DNA</text>
<rect x="95" y="128" width="260" height="38" rx="6" fill="#e8f1fb" stroke="#444444" />
<text x="225" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PCR of 16S/ITS region only</text>
<rect x="95" y="186" width="260" height="38" rx="6" fill="#e8f1fb" stroke="#444444" />
<text x="225" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ASVs and taxonomic table</text>
<rect x="95" y="244" width="260" height="46" rx="6" fill="#ffffff" stroke="#1f5fbf" stroke-dasharray="4 3" />
<text x="225" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Answers: who is there?</text>
<text x="225" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Function only inferred</text>
<line x1="225" y1="108" x2="225" y2="126" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="225" y1="166" x2="225" y2="184" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="225" y1="224" x2="225" y2="242" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<text x="675" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c0392b">Shotgun (all DNA)</text>
<rect x="545" y="70" width="260" height="38" rx="6" fill="#fbe9e9" stroke="#444444" />
<text x="675" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Community DNA</text>
<rect x="545" y="128" width="260" height="38" rx="6" fill="#fbe9e9" stroke="#444444" />
<text x="675" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fragment and sequence all DNA</text>
<rect x="545" y="186" width="260" height="38" rx="6" fill="#fbe9e9" stroke="#444444" />
<text x="675" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Profile reads and/or assemble MAGs</text>
<rect x="545" y="244" width="260" height="46" rx="6" fill="#ffffff" stroke="#c0392b" stroke-dasharray="4 3" />
<text x="675" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Answers: who is there and what genes?</text>
<text x="675" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Genomes, strains, resistance genes</text>
<line x1="675" y1="108" x2="675" y2="126" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="675" y1="166" x2="675" y2="184" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="675" y1="224" x2="675" y2="242" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
</svg>

---

### Python Example: Diversity Metrics

The script below computes the alpha and beta diversity values worked out above, plus a CLR transformation. It uses NumPy only. Numerical formatting may vary slightly between environments.

```python
import numpy as np


def shannon(counts):
    p = np.asarray(counts, dtype=float)
    p = p[p > 0] / p.sum()
    return -np.sum(p * np.log(p))


def pielou(counts):
    s = np.count_nonzero(counts)
    return shannon(counts) / np.log(s) if s > 1 else 0.0


def simpson_index(counts):
    p = np.asarray(counts, dtype=float)
    p = p / p.sum()
    return 1.0 - np.sum(p ** 2)  # Gini-Simpson (1 - D)


def bray_curtis(x, y):
    x, y = np.asarray(x, dtype=float), np.asarray(y, dtype=float)
    return 1.0 - 2.0 * np.minimum(x, y).sum() / (x.sum() + y.sum())


def clr(counts, pseudocount=0.5):
    x = np.asarray(counts, dtype=float) + pseudocount
    logx = np.log(x)
    return logx - logx.mean()  # log of x / geometric mean


def coverage(n_reads, read_len, genome_len):
    return n_reads * read_len / genome_len


if __name__ == "__main__":
    sample = [50, 30, 20]
    print("Shannon:", round(shannon(sample), 4))
    print("Pielou J:", round(pielou(sample), 4))
    print("Gini-Simpson:", round(simpson_index(sample), 4))

    s1, s2 = [10, 5, 0], [6, 5, 4]
    print("Bray-Curtis:", round(bray_curtis(s1, s2), 4))

    print("CLR (sample 1):", np.round(clr(s1), 3))
    print("Coverage (x):", coverage(2_000_000, 150, 5_000_000))
```

**Output**

```text
Shannon: 1.0297
Pielou J: 0.9373
Gini-Simpson: 0.62
Bray-Curtis: 0.2667
CLR (sample 1): [ 1.226  0.526 -1.752]
Coverage (x): 60.0
```

CLR values within a sample sum to zero by construction, which reflects the compositional (relative) nature of the data.

---

### Applications

- **Human health:** associations between the gut microbiome and conditions such as inflammatory bowel disease, obesity, diabetes and responses to therapy. Fecal microbiota transplantation for recurrent *Clostridioides difficile* infection is an established clinical use, and mechanistic studies of other conditions are ongoing.
- **Clinical diagnostics:** unbiased pathogen detection from patient samples (for example cerebrospinal fluid, respiratory samples) when targeted tests fail, with careful attention to contamination, host background and clinical interpretation.
- **Infectious disease surveillance:** wastewater metagenomics to track pathogens and antimicrobial resistance genes at population scale.
- **Antimicrobial resistance:** resistome surveys in humans, animals, food and the environment.
- **Environmental microbiology:** soil, ocean, freshwater, extreme environments, biogeochemical cycling (carbon, nitrogen, sulfur). Ocean sampling expeditions and soil surveys have revealed many uncultured lineages.
- **Agriculture:** soil and plant microbiomes, nitrogen fixation, biocontrol, animal gut microbiomes (including rumen).
- **Biotechnology and natural products:** discovery of novel enzymes (for example from compost, hot springs and gut communities) and biosynthetic gene clusters.
- **Evolution and tree of life:** metagenome-assembled genomes have expanded known microbial diversity, including candidate phyla lacking cultured representatives.
- **Food safety and fermentation:** characterizing fermented food communities and spoilage organisms.
- **Forensics, ancient DNA and built environments:** ancient microbiomes from dental calculus or coprolites, and microbial surveys of indoor spaces.

---

### Common Pitfalls

1. **Treating relative abundance as absolute.** A rise in one taxon makes others appear to fall.
2. **Skipping negative controls**, especially in low-biomass samples.
3. **Mixing extraction or sequencing batches with the study variable.**
4. **Over-interpreting species-level labels from short 16S regions.**
5. **Inferring function from 16S taxonomy** as though it were measured.
6. **Equating gene presence with activity.**
7. **Using outdated or unsuitable reference databases**, so unknown organisms are missed or mislabeled.
8. **Reporting MAGs without quality metrics**, or treating medium-quality bins as complete genomes.
9. **Applying RNA-seq statistics without considering compositionality and sparsity.**
10. **Interpreting PERMANOVA without checking dispersion.**
11. **Pseudoreplication**, such as treating multiple samples from one subject as independent.
12. **Confusing correlation with causation** in host-microbiome associations.
13. **Ignoring host DNA fraction** when planning sequencing depth.
14. **Not reporting software versions, parameters and database versions**, which prevents reproduction.

---

### Self-Check Questions

Use these to verify understanding before advancing. Answers follow.

1. Why can 16S sequencing not directly tell you which metabolic genes a community carries?
2. A sample has three taxa with relative abundances 0.6, 0.3 and 0.1. Compute Shannon $H'$ (natural log).
3. Why does a taxon that did not change in absolute number appear to decrease when another taxon blooms?
4. What do the completeness and contamination values of a MAG measure?
5. Why are differential coverage patterns across samples useful for binning?
6. Why do low-biomass studies require negative controls?
7. When would you prefer read-based profiling over assembly-based analysis?

**Answers**

1. 16S amplicon sequencing reads only one marker gene, so it reports taxonomy. Metabolic genes are not sequenced, and any functional predictions from tools such as PICRUSt2 are inferences from related reference genomes.
2. $H' = -(0.6\ln0.6 + 0.3\ln0.3 + 0.1\ln0.1) = 0.3065 + 0.3612 + 0.2303 = 0.8979$.
3. Sequencing data are compositional, so each taxon is reported as a fraction of the total. When one taxon takes a larger share, the fractions of all others shrink even if their absolute numbers are unchanged.
4. Completeness is the fraction of expected single-copy marker genes found in the bin, and contamination is the fraction found in more than one copy, indicating contigs from other organisms.
5. Contigs from the same organism vary in abundance together across samples, so correlated coverage profiles group them, supplementing composition signals.
6. When true microbial DNA is scarce, reagent and laboratory contaminant DNA can account for much of the signal, and only blanks processed in parallel reveal which sequences are contaminants.
7. Read-based profiling is faster and more sensitive to low-abundance organisms when the community is well represented in reference databases and when genomes or novel gene discovery are not required.

---

### Conclusion

Metagenomics allows microbial communities to be studied as they exist in nature, revealing composition, functional potential, genomes, strains and mobile genetic elements without culturing. Its reliability rests on careful sampling and extraction, appropriate controls, a method matched to the question (amplicon versus shotgun, read-based versus assembly-based), recognition that the data are compositional and sparse, and transparent reporting of databases, software and parameters. DNA-based results describe potential, and linking that potential to activity or causal effect requires complementary methods.

**Related Topics**

- Metatranscriptomics and metaproteomics
- Microbiome-host interactions and gnotobiotic models
- Genome assembly and annotation
- Phylogenomics and microbial taxonomy (GTDB)
- Antimicrobial resistance genomics
- Compositional data analysis
- Long-read sequencing technologies
- Single-cell and strain-resolved microbial genomics
- Wastewater-based epidemiology
- Natural product and biosynthetic gene cluster discovery