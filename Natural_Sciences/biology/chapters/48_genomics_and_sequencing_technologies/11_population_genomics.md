## Population Genomics


### Overview and Rationale

Population genomics is the study of genome-wide genetic variation within and between populations, using large-scale sequencing and genotyping data to understand evolutionary processes, demographic history, and the genetic basis of phenotypic and disease variation across individuals and groups. By extending classical population genetics theory (originally developed around single loci) to genome-wide scale, population genomics enables far more powerful and comprehensive analysis of how genetic variation arises, spreads, and is shaped by evolutionary forces.

**Key Points**

- Core evolutionary forces shaping population-level genetic variation include mutation, genetic drift, migration (gene flow), natural selection, and non-random mating
- Population genomic analyses require large sample sizes and genome-wide variant data, made practically feasible by decreasing sequencing and genotyping costs and by large collaborative reference projects
- Applications span human evolutionary history and migration, medical genetics and disease-variant discovery, conservation genetics, agricultural breeding, and understanding adaptation in natural populations

### Sources of Genome-Wide Variant Data

**Key Points**

- **Whole-genome sequencing (WGS)**: Provides comprehensive detection of essentially all variant types (single nucleotide variants, small insertions/deletions, and structural variants) across the entire genome, though at higher per-sample cost than targeted approaches
- **SNP genotyping arrays**: Directly assay a pre-selected panel of common single nucleotide polymorphisms (SNPs) across the genome at much lower per-sample cost than sequencing, historically enabling very large sample-size studies (hundreds of thousands to millions of individuals) at the cost of missing rare or novel variation outside the array's designed content
- **Imputation**: A computational method that infers likely genotypes at variant positions not directly measured by an array, using patterns of correlation (linkage disequilibrium) with a reference panel of more comprehensively sequenced genomes, substantially expanding the effective variant coverage of array-based studies

### Key Population Genetic Concepts at Genomic Scale

#### Allele Frequency and the Site Frequency Spectrum

**Key Points**

- **Allele frequency**: The proportion of a specific allele among all allele copies at a given locus within a population, a foundational quantity for essentially all population genomic analysis
- **Site frequency spectrum (SFS)**: The distribution of allele frequencies across all variant sites in a genome or dataset, a summary statistic whose shape reflects the population's demographic history (population size changes, bottlenecks, expansions) and the action of natural selection

#### Linkage Disequilibrium (LD)

**Key Points**

- Linkage disequilibrium refers to the non-random association of alleles at different loci, typically arising because physically nearby variants tend to be co-inherited together on the same chromosome across generations, with recombination gradually breaking down this association over evolutionary time
- LD patterns underlie the imputation methods described above and are central to interpreting genome-wide association study (GWAS) signals, since an associated variant identified in a GWAS is often not itself the causal variant, but rather a marker in strong LD with the true causal variant

#### Genetic Drift and Effective Population Size

**Key Points**

- Genetic drift refers to random fluctuation in allele frequencies from generation to generation due to chance sampling of gametes, an effect that is proportionally stronger in smaller populations
- **Effective population size (Ne)**: A theoretical population size parameter reflecting the strength of genetic drift actually observed in a population's genetic data, which can differ substantially from the population's simple census size due to factors such as unequal sex ratios, variance in reproductive success, and historical population size fluctuations

### Population Structure and Ancestry Analysis

**Key Points**

- **Population structure**: Refers to systematic genetic differences between subpopulations within a broader sample, typically arising from historical patterns of geographic separation, migration, and non-random mating
- **Principal component analysis (PCA)**: Commonly applied to genome-wide genotype data to visualize and quantify the major axes of genetic variation within a sample, often revealing clusters or gradients corresponding to geographic or ancestral population groupings
- **Admixture analysis**: Computational methods that model each individual's genome as a mixture of ancestry components derived from a specified or inferred number of ancestral source populations, quantifying the proportional genetic contribution from each source
- Accounting for population structure is a critical methodological consideration in genetic association studies, since unaccounted structure can produce spurious associations between a variant and a trait if both happen to vary systematically across the same subpopulations (confounding rather than reflecting a true causal relationship)

```mermaid
flowchart TD
    A[Genome-wide variant data across many individuals] --> B[Principal component analysis]
    A --> C[Admixture/ancestry modeling]
    B --> D[Visualize major axes of genetic variation]
    C --> E[Estimate proportional ancestry per individual]
    D --> F[Identify/correct for population structure in downstream analysis]
    E --> F
    F --> G[Association studies, demographic inference, selection scans]
```

### Detecting Natural Selection

**Key Points**

- **Purifying (negative) selection**: Removes deleterious variants from a population; genomic regions under strong purifying selection show reduced genetic diversity and are often identifiable through comparative genomic conservation analysis as well as population-level diversity metrics
- **Positive selection**: Favors advantageous variants, which increase in frequency faster than expected under neutral drift; genomic signatures include unusually long haplotypes of extended linkage disequilibrium around a rapidly rising allele (since recombination has not yet had time to break down the association), and localized reductions in genetic diversity around a selected site (a "selective sweep")
- **Balancing selection**: Maintains multiple alleles at a locus for extended periods (e.g., through heterozygote advantage), producing elevated genetic diversity at the affected locus relative to neutral expectation
- Well-documented examples of detected positive selection in human populations include variants related to lactase persistence (allowing digestion of lactose into adulthood), high-altitude adaptation, and certain pathogen-resistance alleles

$$F_{ST} = \frac{\text{Variance in allele frequency between subpopulations}}{\text{Total allele frequency variance}}$$

**Key Points**

- **$F_{ST}$ (fixation index)**: A widely used measure of population differentiation, quantifying the proportion of total genetic variation attributable to differences between subpopulations relative to variation within them; elevated $F_{ST}$ at a specific locus, relative to genome-wide background levels, can indicate that the locus has been subject to differential selective pressure between the compared populations

### Demographic History Inference

**Key Points**

- Genome-wide patterns of variation, including the site frequency spectrum, linkage disequilibrium decay, and patterns of shared haplotypes between individuals, can be used to statistically infer historical population size changes (bottlenecks, expansions), split times between populations, and migration events, even in the absence of any direct historical or fossil record
- Methods analyzing patterns of coalescence (the process by which genetic lineages trace back to shared common ancestors) across the genome, such as the Pairwise Sequentially Markovian Coalescent (PSMC) approach and its extensions, allow reconstruction of population size history over deep evolutionary timescales from even a small number of high-quality genomes
- Ancient DNA analysis, when available, provides direct temporal sampling that substantially strengthens demographic and migration inference relative to modeling based solely on present-day genetic variation

### Large-Scale Population Genomic Resources

**Key Points**

- The **1000 Genomes Project** produced a foundational catalog of human genetic variation across multiple global populations, widely used as a reference panel for imputation and population genetic analysis
- The **UK Biobank** and similar large national biobank initiatives combine genome-wide genotyping (and increasingly whole-genome sequencing) with extensive health and phenotypic data across very large sample sizes, enabling well-powered genetic association studies
- The **Human Genome Diversity Project** and related initiatives have specifically focused on sampling genetic diversity across a broad range of global populations, addressing historical underrepresentation of non-European populations in genomic reference datasets
- **[Inference]** Because much of the foundational human genomic reference data has historically been generated predominantly from populations of European ancestry, findings and clinical tools (such as polygenic risk scores) derived primarily from such data are generally understood to transfer less accurately to individuals from underrepresented ancestral backgrounds, motivating ongoing efforts to expand the ancestral diversity of population genomic reference resources.

### Applications

- **Human evolutionary history and migration**: Reconstructing patterns of ancient human migration, admixture with archaic hominins, and demographic history from genome-wide variation data
- **Genome-wide association studies (GWAS)**: Identifying genetic variants statistically associated with disease risk or other traits across large population cohorts, relying fundamentally on population genomic principles (linkage disequilibrium, population structure correction)
- **Conservation genomics**: Assessing genetic diversity and population structure in endangered species to inform conservation management strategies
- **Agricultural genomics**: Understanding genetic diversity and selection history in crop and livestock breeding populations
- **Forensic genetics**: Applying population allele frequency data to interpret genetic evidence in forensic contexts
- **Pharmacogenomics**: Understanding how population-level variation in drug-metabolism-related genes informs differential drug response across ancestral groups

### Related Topics

- Comparative genomics and evolutionary functional inference
- Human Genome Project and subsequent large-scale sequencing initiatives
- Genome-wide association studies and complex trait genetics
- Next-generation sequencing platforms
- Metagenomics (population-level analysis in microbial communities)
- Paleogenomics and ancient DNA analysis
- Statistical genetics and quantitative trait analysis