## Metagenomics


### Overview and Rationale

Metagenomics is the study of genetic material recovered directly from environmental or biological samples, capturing the collective genomes of entire microbial communities without requiring individual organisms to be isolated or cultured beforehand. Because the vast majority of microorganisms cannot be readily cultured under standard laboratory conditions, metagenomics has fundamentally expanded the scope of microbiology, revealing the taxonomic composition, functional potential, and ecological dynamics of microbial communities across virtually every environment on Earth.

**Key Points**

- Metagenomics bypasses the historical "great plate count anomaly" — the observation that only a small fraction of microorganisms present in a sample can typically be cultured, meaning culture-based methods dramatically underrepresent true microbial diversity
- Two broad approaches exist: **targeted amplicon sequencing** (sequencing a specific marker gene, such as 16S rRNA, from all organisms in a sample) and **shotgun metagenomic sequencing** (sequencing all genomic DNA present in a sample, regardless of organism)
- Applications span environmental microbiology (soil, ocean, extreme environments), human and animal microbiome research, agricultural and industrial microbiology, and public health surveillance (pathogen detection, antimicrobial resistance monitoring)

### Targeted Amplicon Sequencing (Marker Gene Sequencing)

#### Principle

A specific, taxonomically informative gene — most commonly the bacterial/archaeal 16S ribosomal RNA (rRNA) gene, or the fungal internal transcribed spacer (ITS) region — is PCR-amplified directly from total community DNA using primers targeting conserved flanking sequences, then sequenced to identify and quantify the taxa present.

**Key Points**

- The 16S rRNA gene is widely used because it is universally present across bacteria and archaea, contains both highly conserved regions (allowing universal primer design) and variable regions (providing taxonomic discriminatory power), and has a large, well-curated reference database supporting taxonomic classification
- Different variable regions of the 16S gene (commonly designated V1–V9) offer differing taxonomic resolution and are chosen based on the specific research question and the read length constraints of the sequencing platform used
- This approach provides relatively low-cost, high-throughput community composition profiling but is limited to organisms possessing the targeted marker gene (excluding viruses, and providing limited resolution for eukaryotic microbes unless a different marker is targeted) and generally cannot resolve species- or strain-level distinctions as precisely as shotgun approaches

```mermaid
flowchart TD
    A[Extract total community DNA from sample] --> B[PCR amplify marker gene - e.g. 16S rRNA V3-V4 region]
    B --> C[Sequence amplicons - typically short-read platform]
    C --> D[Cluster reads into Operational Taxonomic Units - OTUs, or resolve Amplicon Sequence Variants - ASVs]
    D --> E[Compare against reference taxonomic database]
    E --> F[Assign taxonomy and calculate relative abundance per taxon]
```

**Key Points**

- **Operational Taxonomic Units (OTUs)**: Historically, sequences were clustered at a fixed similarity threshold (commonly 97%) into OTUs as an approximation of species-level groupings
- **Amplicon Sequence Variants (ASVs)**: A more recent and increasingly standard approach that resolves exact sequence differences (down to single-nucleotide resolution) rather than clustering at an arbitrary similarity threshold, offering improved resolution, reproducibility, and comparability across studies

### Shotgun Metagenomic Sequencing

#### Principle

All DNA present in a sample is randomly fragmented and sequenced without any prior targeted amplification, capturing genomic sequence from every organism present, including bacteria, archaea, viruses, fungi, and other eukaryotic microbes, in proportion to their relative abundance and genome size.

```mermaid
flowchart TD
    A[Extract total community DNA from sample] --> B[Fragment DNA and prepare sequencing library]
    B --> C[Shotgun sequence entire community DNA]
    C --> D[Quality filter and remove host/contaminant sequence if applicable]
    D --> E[Taxonomic classification - assign reads to taxa]
    D --> F[Functional annotation - assign reads/assembled genes to functional categories]
    D --> G[Optional: metagenome assembly - reconstruct genomes from reads]
    G --> H[Recover Metagenome-Assembled Genomes - MAGs]
```

**Key Points**

- Shotgun metagenomics provides both taxonomic composition (via comparison of reads to reference genome databases) and direct functional information (via comparison of reads or assembled sequences to functional gene/protein databases), since actual coding sequence — not just a single marker gene — is captured
- Because shotgun sequencing captures genomic content from all organisms without amplification bias inherent to PCR-based marker gene approaches, it generally provides more accurate estimates of relative abundance and enables species- or even strain-level taxonomic resolution
- Shotgun approaches require substantially greater sequencing depth (and therefore cost) than amplicon sequencing to achieve adequate coverage of less abundant community members, and computational analysis is considerably more complex

#### Metagenome Assembly and Metagenome-Assembled Genomes (MAGs)

**Key Points**

- Shotgun metagenomic reads can be computationally assembled (using specialized metagenome assembly algorithms that account for the presence of multiple organisms of varying abundance within a single sample) to reconstruct longer contiguous sequences
- **Binning** algorithms group assembled contigs believed to originate from the same source organism, based on features such as sequence composition (k-mer frequency patterns), coverage depth, and, when available, sequence similarity to reference genomes, producing **metagenome-assembled genomes (MAGs)** that approximate individual organism genomes without requiring that organism to have ever been cultured
- MAGs have dramatically expanded the known diversity of microbial genomes, including entire novel phyla identified exclusively through metagenomic reconstruction rather than culture-based isolation
- Long-read sequencing technologies have been increasingly applied to metagenomics to improve assembly contiguity and MAG quality, particularly for resolving closely related strains within a community that short-read assembly struggles to distinguish

### Comparison: Amplicon vs. Shotgun Metagenomics

| Feature | Amplicon (Marker Gene) Sequencing | Shotgun Metagenomic Sequencing |
| --- | --- | --- |
| Target | Single marker gene (e.g., 16S rRNA) | All community DNA |
| Taxonomic resolution | Genus-level typically; species-level limited | Species/strain-level often achievable |
| Functional information | None directly (inferred computationally from taxonomy) | Direct (actual functional genes captured) |
| Cost/sequencing depth required | Lower | Higher |
| PCR amplification bias | Present (primer bias affects representation) | Absent (no targeted amplification step) |
| Detects viruses/eukaryotes without specific marker | No | Yes (if present and captured) |

### Data Analysis Considerations

**Key Points**

- Taxonomic classification of shotgun reads relies on comparison against comprehensive reference genome/protein databases, with classification confidence and resolution limited by how well-represented a given organism's lineage is in existing reference databases
- **Reference database bias** is a persistent challenge: environments or organism groups that are underrepresented in reference databases (common for many understudied environmental or non-model host-associated microbiomes) are more difficult to classify accurately, and novel or highly divergent organisms may be classified only to a coarse taxonomic level, or remain unclassified
- Functional annotation similarly depends on comparison to curated functional gene/protein/pathway databases, and functional potential (genes present) does not necessarily reflect actual functional activity (genes actively expressed), a distinction addressed by complementary meta-omics approaches
- Diversity metrics (alpha diversity, describing diversity within a single sample; beta diversity, describing compositional differences between samples) are standard quantitative measures used to compare microbial community structure across samples, conditions, or treatment groups

### Complementary Meta-Omics Approaches

**Key Points**

- **Metatranscriptomics**: Sequences community RNA (via reverse transcription to cDNA) to capture which genes are actively being transcribed, providing a functional activity snapshot rather than just genomic potential
- **Metaproteomics**: Directly identifies proteins present in a community sample (typically via mass spectrometry), reflecting an even more direct measure of active functional output
- **Metabolomics**: Characterizes small-molecule metabolites present in a sample, capturing the downstream chemical products of community metabolic activity
- **[Inference]** Because DNA-based metagenomics captures functional potential rather than confirmed activity, integrating multiple meta-omics layers is generally considered necessary for a complete picture of an active microbial community's functional state, though the added cost and analytical complexity of multi-omics integration means DNA-based metagenomics alone remains the most common and accessible starting approach for most studies.

### Applications

- **Human microbiome research**: Characterizing gut, skin, oral, and other body-site microbial communities and their associations with health and disease states
- **Environmental microbiology**: Surveying soil, marine, freshwater, and extreme environment (e.g., hydrothermal vent, polar) microbial communities and their ecological roles in nutrient cycling
- **Agricultural microbiology**: Studying plant-associated (rhizosphere, phyllosphere) microbial communities relevant to crop health and productivity
- **Public health and clinical microbiology**: Culture-independent pathogen detection, outbreak source tracing, and surveillance of antimicrobial resistance gene prevalence across environments
- **Bioprospecting**: Discovery of novel enzymes, natural products, or biosynthetic gene clusters from previously inaccessible, unculturable organisms
- **Wastewater and environmental monitoring**: Community-level and pathogen-specific surveillance in water treatment and environmental health contexts

### Related Topics

- Next-generation sequencing platforms
- Long-read sequencing and metagenome assembly
- Genome assembly and annotation (metagenome-specific considerations)
- Human microbiome and host-microbe interactions
- Comparative genomics and phylogenetics
- Bioinformatics pipelines for taxonomic and functional classification
- Antimicrobial resistance surveillance