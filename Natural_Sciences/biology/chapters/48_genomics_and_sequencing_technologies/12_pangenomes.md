## Pangenomes

### Overview and Rationale

A pangenome is a representation of the complete set of genomic sequence and variation found across a collection of individuals within a species (or, in microbial contexts, across a group of related strains), rather than relying on a single individual's genome as the sole reference. The pangenome concept addresses a fundamental limitation of single-reference genomics: any one reference genome, however high-quality, captures only one individual's specific complement of sequence and cannot represent structural variation, novel insertions, or alternative haplotypes present in other individuals of the same species.

**Key Points**

- The term "pangenome" originated in microbial genomics, where it describes the full complement of genes present across a bacterial species' strains, and has since been extended to human and other eukaryotic genomics as sequencing costs have fallen enough to generate many high-quality individual genomes
- A pangenome typically distinguishes a **core genome** (sequence/genes shared by all or nearly all individuals in the group) from an **accessory (or dispensable) genome** (sequence/genes present in only some individuals)
- Human pangenome efforts specifically aim to address **reference bias**, the tendency for analyses using a single linear reference genome to systematically underrepresent or misrepresent genetic variation not present in that particular reference individual

### The Reference Bias Problem

**Key Points**

- A traditional single linear reference genome (such as the original human genome reference derived predominantly from a limited number of individuals) inherently reflects that individual's or those individuals' specific genetic makeup, including their particular set of structural variants, insertions, and haplotypes
- Sequencing reads from an individual carrying genomic sequence not present in the reference (a novel insertion, a divergent haplotype, or sequence entirely absent from the reference) may align poorly, incompletely, or not at all, causing that variation to be systematically missed or misrepresented in standard reference-based analysis
- Reference bias disproportionately affects individuals whose ancestry is more genetically distant from the specific individuals used to construct the original reference genome, a particular concern for equitable representation in genomic medicine given historical underrepresentation of non-European ancestries in reference genome construction

```mermaid
flowchart TD
    A[Single linear reference genome] --> B[Reflects one or few individuals' specific sequence]
    B --> C[Reads with novel/divergent sequence align poorly]
    C --> D[Structural variants and novel sequence missed or misrepresented]
    D --> E[Reference bias - especially pronounced for underrepresented ancestries]
    F[Pangenome reference] --> G[Represents structural variation across many individuals]
    G --> H[Reads align to whichever haplotype/variant they match]
    H --> I[Reduced reference bias, more complete variant detection]
```

### Pangenome Representation Structures

#### Linear Collections and Reference Panels

**Key Points**

- The simplest pangenome representations catalog variation as a collection of separate sequences or a reference genome supplemented by a database of known alternative alleles/structural variants, without fundamentally restructuring the reference itself
- This approach is computationally simpler to implement within existing bioinformatics pipelines designed around a linear reference, but does not fully solve the underlying alignment bias problem for reads deriving from structurally divergent regions

#### Graph-Based Pangenomes

**Key Points**

- Graph-based pangenome representations encode the reference not as a single linear sequence, but as a graph structure in which shared sequence is represented once, and points of variation (SNPs, insertions, deletions, structural variants) are represented as alternative paths (branches) through the graph
- Sequencing reads can then be aligned directly to this graph structure, allowing a read to match whichever path (haplotype) it is most similar to, rather than being forced to align against a single fixed linear sequence, substantially reducing reference bias for individuals carrying variation not present on the graph's "primary" path
- Graph-based approaches require specialized alignment, variant calling, and visualization tools distinct from those designed for standard linear reference genomes, and represent an active area of ongoing bioinformatics tool development

$$\text{Linear reference: one path through sequence space}$$



$$\text{Graph pangenome: many paths, representing population-wide haplotype diversity}$$

### The Human Pangenome Reference Consortium

**Key Points**

- A major international collaborative effort has worked to construct a graph-based human pangenome reference incorporating high-quality, long-read-based genome assemblies from a genetically diverse panel of individuals, explicitly designed to better represent global human genetic diversity than the original single/limited-donor-derived reference
- This effort has relied heavily on long-read sequencing technologies (PacBio HiFi and Oxford Nanopore), since accurately resolving structural variation and complex, repetitive genomic regions across many diverse individuals requires the long-range contiguity these platforms provide, complementing the earlier Telomere-to-Telomere Consortium's achievement of a single complete, gap-free reference
- The explicit goal of incorporating ancestrally diverse individuals directly addresses the reference bias concern, aiming to provide a reference resource that performs more equitably across the full range of human genetic ancestry rather than privileging genetic backgrounds similar to the original reference donors

### Microbial Pangenomes

**Key Points**

- In bacterial genomics, pangenome analysis compares gene content across many sequenced strains of the same species, revealing that even closely related bacterial strains can differ substantially in gene complement, particularly regarding genes related to antibiotic resistance, virulence, and niche-specific metabolic capability
- **Core genome**: Genes present in essentially all strains of the species, generally encoding fundamental cellular machinery and processes
- **Accessory (dispensable) genome**: Genes present in only a subset of strains, often acquired through horizontal gene transfer, and frequently associated with strain-specific adaptations
- **Open vs. closed pangenomes**: A species' pangenome is described as "open" if newly sequenced strains continue to reveal previously unobserved accessory genes (indicating an extensive, still-incompletely-sampled gene pool, often associated with organisms with high rates of horizontal gene transfer or ecological versatility), versus "closed" if additional sequencing reveals diminishingly few new genes (suggesting the accessory gene pool has been largely captured by existing sampling)

### Benefits of Pangenome Approaches

**Key Points**

- More complete and equitable variant detection across ancestrally diverse individuals, directly addressing reference bias in human genomics
- Improved detection and characterization of structural variants, which are often poorly resolved or entirely missed by standard single-reference alignment approaches
- In microbial genomics, pangenome analysis reveals functionally important accessory gene content (e.g., antibiotic resistance genes) that would be entirely invisible if only a single representative strain genome were used as reference
- Provides a more complete substrate for comparative and population genomic analysis, capturing the fuller range of genomic diversity present within a species rather than treating any single individual as uniquely representative

### Challenges and Practical Considerations

**Key Points**

- Constructing and maintaining a comprehensive pangenome reference is computationally and logistically more demanding than maintaining a single linear reference, requiring high-quality, typically long-read-based assemblies from many individuals
- Graph-based bioinformatics tools (alignment, variant calling, visualization) are less mature and less universally adopted than the extensive, well-established tool ecosystem built around linear reference genomes, representing a practical transitional challenge for widespread pangenome adoption
- **[Inference]** As long-read sequencing costs continue to decrease and graph-based bioinformatics tools mature, pangenome references are generally expected to become progressively more central to both human clinical genomics and microbial genomic surveillance, though the transition from single linear reference-based infrastructure (deeply embedded across existing clinical and research pipelines) is likely to be gradual rather than immediate.

### Comparison: Single Linear Reference vs. Pangenome

| Feature | Single Linear Reference | Pangenome (Graph-Based) |
| --- | --- | --- |
| Represents population diversity | No (one individual's sequence) | Yes (multiple haplotypes/individuals) |
| Reference bias | Present, especially for divergent ancestries | Substantially reduced |
| Structural variant representation | Limited | Improved |
| Tooling maturity | Extensive, well-established | Developing, less standardized |
| Computational complexity | Lower | Higher |

### Applications

- Improving equity and accuracy of clinical genomic variant calling across diverse human populations
- Enhanced structural variant discovery and characterization in both research and clinical contexts
- Bacterial strain comparison for outbreak surveillance, antibiotic resistance gene tracking, and virulence factor identification
- Agricultural genomics, capturing the fuller genetic diversity of crop and livestock species' germplasm collections beyond a single reference cultivar or breed
- Foundational infrastructure supporting more equitable and comprehensive future population genomic and precision medicine initiatives

### Related Topics

- Human Genome Project and its legacy (including the Telomere-to-Telomere Consortium)
- Long-read sequencing technologies
- Genome assembly and annotation
- Population genomics and human genetic diversity
- Comparative genomics
- Metagenomics and microbial genomic diversity
- Bioinformatics pipeline design and reference bias correction