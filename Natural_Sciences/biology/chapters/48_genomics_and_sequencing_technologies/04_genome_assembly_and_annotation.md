## Genome Assembly and Annotation


### Overview and Rationale

Genome assembly is the computational process of reconstructing a genome's original sequence from many short or long sequencing reads, while genome annotation is the subsequent process of identifying and labeling functional elements within that assembled sequence — genes, regulatory regions, repetitive elements, and other features. Together, these two processes convert raw sequencing data into a usable, biologically interpretable genomic resource.

**Key Points**

- Assembly reconstructs the underlying DNA sequence itself; annotation adds biological meaning and functional labels to that sequence
- Assembly strategies fall into two broad categories: **reference-guided (mapping-based) assembly**, which aligns reads to an existing reference genome, and **de novo assembly**, which reconstructs the genome sequence without any prior reference
- Annotation similarly divides into **structural annotation** (identifying the location and structure of genes and other features) and **functional annotation** (assigning biological function or role to identified features)

### Reference-Guided vs. De Novo Assembly

**Key Points**

- **Reference-guided assembly**: Sequencing reads are aligned directly to an existing, closely related reference genome; this approach is computationally simpler and highly effective when a high-quality reference genome for the same or a closely related species already exists, but cannot identify sequences absent from the reference (novel insertions, structural variants unique to the sample, or entirely novel genomic regions)
- **De novo assembly**: Reads are assembled purely from their own overlapping sequence information, without reliance on any existing reference; this is required for sequencing entirely new species, for capturing structural variation and novel sequence not present in a reference, or for constructing an improved reference genome in the first place
- De novo assembly is computationally far more demanding than reference-guided assembly, particularly for large, repeat-rich genomes

### De Novo Assembly Algorithms

#### Overlap-Layout-Consensus (OLC)

A classical assembly strategy well suited to longer reads (historically Sanger reads, now also applied to long-read NGS data).

```mermaid
flowchart TD
    A[All-vs-all read comparison] --> B[Identify overlapping reads - Overlap]
    B --> C[Construct overlap graph and determine read order - Layout]
    C --> D[Generate final consensus sequence per contig - Consensus]
```

**Key Points**

- All reads are compared pairwise to identify overlapping sequence, an overlap graph is constructed representing these relationships, and the graph is used to determine the most probable linear order (layout) of reads, from which a final consensus sequence is derived
- This approach scales poorly with very large numbers of short reads due to the computational cost of all-vs-all comparison, making it more practical for long-read data where far fewer, longer reads are needed to span a genome

#### De Bruijn Graph Assembly

The dominant approach for assembling large volumes of short-read data, used by most modern short-read assemblers.

```mermaid
flowchart TD
    A[Break all reads into overlapping k-mers of fixed length k] --> B[Construct de Bruijn graph - k-mers as edges, k-1 mers as nodes]
    B --> C[Identify Eulerian-like path through graph]
    C --> D[Resolve graph structure - branches, repeats, sequencing errors]
    D --> E[Output contiguous sequence segments - contigs]
```

**Key Points**

- Reads are decomposed into overlapping subsequences of fixed length *k* (k-mers), and a graph is built in which each unique (k-1)-mer is a node and each k-mer defines an edge connecting two nodes; identical k-mers from different reads collapse onto the same graph edge, avoiding the need for explicit all-vs-all read comparison
- k-mer size is a critical parameter: smaller k values increase sensitivity to detecting overlaps (useful with lower coverage or higher error rates) but increase ambiguity in graphs from repetitive sequence, while larger k values improve repeat resolution but require higher sequencing depth and are more sensitive to sequencing errors breaking expected k-mer continuity
- Repetitive genomic regions longer than the read length (or effectively longer than can be resolved by the graph structure) create ambiguous branch points in the graph that cannot be unambiguously resolved using short reads alone, fragmenting the resulting assembly into shorter contigs at these points

#### String Graph and Long-Read Assembly Approaches

**Key Points**

- Long-read assemblers (used for PacBio and Oxford Nanopore data) commonly use string graph or related overlap-based approaches adapted to long-read length and error characteristics, since the much longer reads can span many repetitive regions that fragment short-read de Bruijn graph assemblies
- Long-read assembly, particularly with highly accurate consensus reads (e.g., PacBio HiFi), has enabled substantially more contiguous, "telomere-to-telomere" style assemblies for complex genomes previously intractable with short reads alone

### Assembly Output Terminology and Quality Metrics

**Key Points**

- **Contig**: A contiguous stretch of assembled sequence with no gaps, representing the assembler's best reconstruction of a continuous genomic region
- **Scaffold**: An ordered and oriented series of contigs, with estimated gap sizes between them, typically established using additional long-range information (paired-end/mate-pair reads, long-read spanning data, or chromosome conformation capture data such as Hi-C)
- **N50**: A standard assembly contiguity metric defined as the contig (or scaffold) length such that 50% of the total assembled genome length is contained in contigs of that length or longer; higher N50 generally indicates a more contiguous assembly
- **Coverage/depth**: The average number of reads covering each genomic position, a key determinant of assembly quality and the ability to resolve sequencing errors through consensus
- **Completeness assessment** (e.g., using conserved single-copy ortholog databases) evaluates whether an assembly captures the expected complement of core genes, providing a functional check on assembly quality beyond contiguity statistics alone

### Scaffolding and Gap Filling

**Key Points**

- Scaffolding uses long-range linking information — mate-pair libraries, long reads spanning contig boundaries, or Hi-C chromosome conformation capture data (which captures physical proximity information reflecting chromosomal organization) — to order and orient contigs into larger scaffolds, even when the exact intervening sequence in gaps remains unresolved
- Gap-filling algorithms attempt to resolve the sequence within scaffold gaps using additional read data, improving assembly contiguity and completeness
- **Chromosome-scale scaffolding** using Hi-C data has become a standard approach for assembling scaffolds that correspond to full chromosome-length sequences

### Genome Annotation

#### Structural Annotation

Identifies the location and structural boundaries of genomic features, particularly protein-coding genes and their component exon/intron structure.

**Key Points**

- **Ab initio (evidence-independent) gene prediction**: Uses statistical models of coding sequence characteristics (codon usage bias, splice site motifs, open reading frame structure) trained on known genes to predict gene structures directly from genomic sequence alone
- **Evidence-based (homology/transcript-supported) annotation**: Uses external evidence — RNA-seq transcript data, known protein sequences from related species, or existing gene models from closely related organisms — aligned back to the genome to directly support and refine gene structure predictions
- **Combined/integrative approaches**: Most modern annotation pipelines combine ab initio prediction with available transcript and protein homology evidence, generally producing more accurate gene models than either approach alone
- Non-coding functional elements (regulatory regions, non-coding RNAs, repetitive elements) require distinct, specialized annotation approaches beyond standard protein-coding gene prediction tools

```mermaid
flowchart TD
    A[Assembled genome sequence] --> B[Repeat masking - identify and mask repetitive elements]
    B --> C[Ab initio gene prediction - statistical models]
    B --> D[RNA-seq/transcript alignment evidence]
    B --> E[Protein homology evidence - related species]
    C --> F[Integrate evidence - consensus gene models]
    D --> F
    E --> F
    F --> G[Structural annotation - gene/exon/intron boundaries]
    G --> H[Functional annotation - assign putative gene function]
    H --> I[Final annotated genome - GFF/GTF format]
```

#### Repeat Masking

**Key Points**

- Repetitive DNA elements (transposable elements, satellite DNA, simple sequence repeats) are typically identified and computationally "masked" (marked as low-complexity/repetitive) prior to gene prediction, since repeats can otherwise be mistakenly predicted as coding sequence or interfere with accurate gene model construction
- Repeat identification relies on comparison against curated repeat element databases as well as de novo repeat-finding algorithms applied directly to the genome sequence itself

#### Functional Annotation

Assigns biological function, protein domain content, or pathway membership to structurally identified genes.

**Key Points**

- Sequence similarity searches (e.g., against curated protein databases) allow inference of likely function based on homology to genes of known function in other organisms
- Protein domain and motif databases allow assignment of functional domains even in the absence of a full-length homologous match
- Gene Ontology (GO) term assignment provides a standardized, hierarchical vocabulary describing molecular function, biological process, and cellular component associations for annotated genes, facilitating comparative and systems-level analysis across genomes

### Quality Assessment of Annotation

**Key Points**

- Annotation completeness is commonly assessed using conserved single-copy ortholog benchmarking, similar in principle to assembly completeness assessment, evaluating whether expected conserved genes are correctly identified in the annotation
- Manual curation and expert review remain important, particularly for reference-quality annotations intended for widespread community use, since fully automated pipelines can produce gene model errors (missed exons, incorrect splice boundaries, fused or split gene models) that benefit from targeted correction

### Comparison: Reference-Guided vs. De Novo Assembly

| Feature | Reference-Guided | De Novo |
| --- | --- | --- |
| Requires existing reference | Yes | No |
| Computational cost | Lower | Higher (especially for repeat-rich genomes) |
| Detects novel/absent sequence | No (limited to reference content) | Yes |
| Typical use case | Resequencing known species, variant calling | New species, reference genome construction, structural variant discovery |

### Applications

- Constructing reference genomes for previously unsequenced species
- Comparative genomics across species or populations
- Identifying structural variation and novel genomic content in resequencing studies
- Providing the foundational gene annotation set used by nearly all downstream functional genomics analyses (RNA-seq quantification, variant effect prediction, ChIP-seq peak annotation)
- Agricultural and conservation genomics, informing breeding programs and biodiversity assessment

### Related Topics

- Next-generation sequencing platforms
- Long-read sequencing technologies
- RNA sequencing and transcript quantification
- Comparative genomics and phylogenetics
- Gene Ontology and functional enrichment analysis
- Chromosome conformation capture (Hi-C) methods
- Bioinformatics pipeline design and variant calling