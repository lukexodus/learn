## Biological Databases


### Overview

A **biological database** is an organized, searchable collection of biological data (sequences, structures, expression measurements, pathways, literature, variants, ontologies, images, clinical or ecological records) stored so that it can be queried, retrieved, cross-referenced and reused. Modern biology depends on them: a sequencing run, a mass-spectrometry experiment or a crystallographic dataset is only scientifically useful once it is deposited, annotated, linked to related records and made findable.

Databases differ along several axes:

- **Primary versus secondary:** a **primary database** holds data as submitted by experimenters (for example a raw nucleotide sequence). A **secondary database** holds derived, curated or computed information built from primary data (for example protein families or pathway maps).
- **Archival versus curated:** an **archive** stores submissions largely unchanged and permanently. A **curated knowledgebase** has experts or pipelines reviewing, merging and annotating records.
- **General versus specialized:** some cover all organisms and data types, others focus on one organism, one disease, one molecule class or one technique.

**Key Points**

- The core international archives are coordinated so that major sequence submissions are exchanged and mirrored, and no single institution is the sole holder.
- Identifiers (**accession numbers**) are the stable handles that let records be cited and linked. Names and descriptions change, accessions persist.
- Database content, schemas, release schedules, access rules and URLs change over time. [Unverified] Specific counts and version numbers quoted from memory may be outdated, so confirm against the current release notes of each resource.
- Annotation quality varies. A large share of functional annotation in sequence databases is **inferred computationally** by similarity, and errors can propagate between records.
- Reproducible analysis requires recording **which database, which release, and which accession version** was used.

---

### Prerequisites

**We need these first because** every database entry, query and identifier below is built from these concepts.

#### Biological data types

| Data type | What it is | Typical format |
| --- | --- | --- |
| **Nucleotide sequence** | Ordered A, C, G, T (or U) | FASTA, GenBank flat file, FASTQ (reads with quality) |
| **Protein sequence** | Ordered amino acid residues | FASTA, UniProt flat file |
| **3D structure** | Atomic coordinates | PDB, mmCIF |
| **Expression data** | Transcript or protein abundance per sample | Count matrices, MAGE-TAB, mzML |
| **Variant data** | Differences from a reference genome | VCF |
| **Annotation** | Features located on a sequence (genes, exons) | GFF3, GTF, BED |
| **Interactions and pathways** | Relationships among molecules | PSI-MI XML, BioPAX, SBML |
| **Ontology terms** | Controlled vocabulary with relations | OBO, OWL |

#### Sequence files and FASTA

A **FASTA** record has a header line beginning with `>` followed by the sequence on one or more lines:

```text
>sp|P69905|HBA_HUMAN Hemoglobin subunit alpha OS=Homo sapiens OX=9606 GN=HBA1 PE=1 SV=2
MVLSPADKTNVKAAWGKVGAHAGEYGAEALERMFLSFPTTKTYFPHFDLSHGSAQVKGHG
KKVADALTNAVAHVDDMPNALSALSDLHAHKLRVDPVNFKLLSHCLLVTLAAHLPAEFTP
AVHASLDKFLASVSTVLTSKYR
```

The header's content is conventionally structured by each database, but FASTA itself does not enforce a format, so parsers must be tolerant.

#### Accession numbers and versions

An **accession number** uniquely identifies a record. Many databases append a **version** to the accession (for example `NM_000518.5`): the accession stays the same while the version number increments each time the underlying sequence changes. Citing the accession without the version can lead to ambiguity because the sequence may have been revised.

#### Sequence similarity and homology

- **Similarity** is a measurable quantity (for example percent identity or an alignment score). **Homology** is an evolutionary conclusion (shared ancestry) and is either true or false, not a percentage.
- **BLAST** (Basic Local Alignment Search Tool) searches a database for sequences similar to a query. Its **E-value** is the number of hits with at least that score expected by chance in a database of that size:

$$E = K\,m\,n\,e^{-\lambda S}$$

where $m$ is the query length, $n$ the total database length, $S$ the raw alignment score, and $K$ and $\lambda$ are constants set by the scoring system. A smaller E-value indicates a less likely chance match. Because $E$ scales with $n$, the same alignment gets a worse E-value in a larger database.

**Worked example.** If a hit has $E = 10^{-30}$, then about $10^{-30}$ equally good matches would be expected by chance in a database of this size, so chance is an implausible explanation. A hit with $E = 5$ would be expected about five times by chance and is not evidence of relatedness.

#### Relational and non-relational storage

- A **relational database** stores data in tables (rows and columns) linked by keys and is queried with **SQL**. It suits well-defined, structured records.
- **Flat files** (text records with line codes) are common for distribution of bulk releases.
- **Graph databases** and **RDF triple stores** represent entities as nodes and relationships as edges, queried by Cypher or **SPARQL**. They suit heavily interlinked data (ontologies, knowledge graphs).
- **Document and key-value stores** handle semi-structured data such as JSON metadata.

---

### Core Concept: A Worked Example Following One Gene Through Many Databases

**Concrete before abstract.** Consider the human gene *HBB* (beta-globin), mutated in sickle cell disease and beta-thalassemia. The same biological entity appears in many databases, each holding a different slice of information.

| Question | Database type | Example resource | Example identifier |
| --- | --- | --- | --- |
| What is the DNA sequence of the gene region? | Nucleotide archive | GenBank / ENA / DDBJ | Accession for the genomic record |
| What is the curated reference mRNA? | Curated reference collection | RefSeq | `NM_000518` (versioned) |
| What is the gene, its location and its aliases? | Gene-centric database | NCBI Gene, Ensembl, HGNC | Gene ID 3043 (NCBI), symbol `HBB` (HGNC) |
| What is the protein, its domains, variants and function? | Protein knowledgebase | UniProtKB | `P68871` |
| What is its 3D structure? | Structure archive | PDB, with predicted models in AlphaFold DB | Four-character PDB IDs |
| Which variants cause disease? | Variant database | ClinVar, dbSNP, gnomAD | rs numbers, VCV accessions |
| In which tissues is it expressed? | Expression resource | GTEx, Expression Atlas | Gene-level expression |
| Which pathways and processes involve it? | Pathway and ontology | Reactome, KEGG, Gene Ontology | Pathway IDs, GO terms |
| What disease is it linked to? | Disease and phenotype | OMIM, MONDO, HPO | MIM numbers, ontology IDs |
| What literature supports this? | Literature | PubMed, Europe PMC | PMID |

No single resource answers all of these. Competence in bioinformatics means knowing which database holds which kind of evidence, and how to move between them using **cross-references** and **identifier mapping**.

**Key Points**

- Gene, transcript and protein have **different identifiers** in different databases. Mapping between them is a routine and error-prone task.
- Each resource has its own update cycle, so the same gene can briefly look different across databases.

---

### Taxonomy of Biological Databases

```mermaid
flowchart TD
    A["Biological databases"] --> B["Sequence"]
    A --> C["Structure"]
    A --> D["Genome and gene annotation"]
    A --> E["Functional and expression"]
    A --> F["Pathways, interactions, networks"]
    A --> G["Variation and disease"]
    A --> H["Ontologies and vocabularies"]
    A --> I["Literature and metadata"]
    A --> J["Omics and specialized domains"]
    B --> B1["Nucleotide archives"]
    B --> B2["Protein knowledgebases"]
    B --> B3["Protein families and domains"]
    C --> C1["Experimental structures"]
    C --> C2["Predicted models"]
    C --> C3["Classification of folds"]
    E --> E1["Transcriptomics repositories"]
    E --> E2["Proteomics repositories"]
    E --> E3["Metabolomics repositories"]
    G --> G1["Population variation"]
    G --> G2["Clinical significance"]
    G --> G3["Somatic cancer variation"]
```

---

### Sequence Databases

#### The International Nucleotide Sequence Database Collaboration (INSDC)

Three partner archives exchange data daily so that a submission to one appears in all:

| Partner | Host |
| --- | --- |
| **GenBank** | NCBI (United States) |
| **ENA** (European Nucleotide Archive) | EMBL-EBI (Europe) |
| **DDBJ** (DNA Data Bank of Japan) | National Institute of Genetics (Japan) |

Sequence reads are archived in parallel in the **Sequence Read Archive (SRA)** (NCBI), ENA and DDBJ Sequence Read Archive. A typical submission hierarchy in these archives is:

| Level | Meaning | Accession pattern (typical) |
| --- | --- | --- |
| **BioProject** | Overall study | `PRJNA…`, `PRJEB…`, `PRJDB…` |
| **BioSample** | Biological material and its metadata | `SAMN…`, `SAMEA…`, `SAMD…` |
| **Experiment / Run** | Library and sequencing run | `SRX…/SRR…`, `ERX…/ERR…`, `DRX…/DRR…` |
| **Assembly** | Assembled genome | `GCA_…` (GenBank), `GCF_…` (RefSeq) |

The prefix letters for the sequence run accessions indicate the archive (SRR from NCBI, ERR from ENA, DRR from DDBJ).

#### GenBank record anatomy

A GenBank flat file has a header (LOCUS, DEFINITION, ACCESSION, VERSION, SOURCE, REFERENCE), a **FEATURES table** (annotated genes, coding sequences, regulatory elements with coordinates) and the sequence under ORIGIN. Features locate annotations using coordinates, for example `join(100..250,400..600)` for a coding sequence spanning two exons.

#### RefSeq

**RefSeq** (NCBI) provides curated, non-redundant reference sequences. A few accession prefixes convey record type:

| Prefix | Type |
| --- | --- |
| `NC_` | Chromosome or complete genomic molecule |
| `NM_` | Curated mRNA |
| `NR_` | Curated non-coding RNA |
| `NP_` | Curated protein |
| `XM_`, `XR_`, `XP_` | Computationally predicted mRNA, ncRNA, protein |
| `NG_` | Genomic region (for example a gene with flanking sequence) |

**MANE** (Matched Annotation from NCBI and EMBL-EBI) designates a single agreed transcript per human protein-coding gene shared by RefSeq and Ensembl/GENCODE, to reduce ambiguity in clinical reporting.

#### UniProt

**UniProt** (Universal Protein Resource) is the central protein sequence and annotation resource, run by a consortium of EMBL-EBI, SIB (Swiss Institute of Bioinformatics) and PIR (Protein Information Resource).

| Component | Content |
| --- | --- |
| **UniProtKB/Swiss-Prot** | Manually curated and reviewed entries |
| **UniProtKB/TrEMBL** | Computationally annotated, unreviewed entries (far more numerous) |
| **UniRef** | Sequences clustered at 100%, 90% and 50% identity to reduce redundancy |
| **UniParc** | Non-redundant archive of all publicly available protein sequences |
| **Proteomes** | Sets of proteins for completely sequenced organisms |

A UniProt accession such as `P68871` identifies the entry. Entry names (for example `HBB_HUMAN`) are mnemonic and can change. Evidence for annotations is labeled with **Evidence and Conclusion Ontology (ECO)** codes, which distinguish experimental from inferred assertions, and users should read them.

#### Choosing a sequence database

| Task | Suitable choice |
| --- | --- |
| Find an authoritative reference transcript | RefSeq (or MANE Select for human clinical work) |
| Search for any deposited sequence | GenBank/ENA/DDBJ (nr/nt collections) |
| Look up reliable protein function | UniProtKB/Swiss-Prot |
| Fast protein search with less redundancy | UniRef90 or UniRef50 |
| Re-analyze raw reads | SRA / ENA |

---

### Genome Browsers and Annotation Databases

| Resource | Role |
| --- | --- |
| **Ensembl** | Automated genome annotation for vertebrates and, via Ensembl Genomes, other taxa. Genes, transcripts, regulatory features, comparative genomics, variation. Provides REST API, BioMart and FTP |
| **UCSC Genome Browser** | Visual browser with a very large collection of annotation "tracks" and the Table Browser for extraction |
| **NCBI Genome Data Viewer / NCBI Datasets** | Genome assemblies, annotation and download tooling |
| **GENCODE** | Comprehensive human and mouse gene annotation, the basis for the Ensembl human gene set |
| **Model organism databases (MODs)** | Community-curated resources: SGD (yeast), FlyBase (*Drosophila*), WormBase (*C. elegans*), ZFIN (zebrafish), MGI (mouse), RGD (rat), TAIR (*Arabidopsis*), Xenbase (*Xenopus*) and the umbrella **Alliance of Genome Resources** |
| **ENCODE, Roadmap Epigenomics, 4D Nucleome** | Functional and epigenomic genomics data |
| **GTEx** | Gene expression and regulatory variation across human tissues |

#### Genome assemblies and coordinates

Genomic coordinates are only meaningful relative to a specific **assembly** (for example GRCh38 for human, GRCm39 for mouse; older builds include GRCh37/hg19). Using coordinates from one build on another is a classic error, so results must be **lifted over** with tools such as UCSC LiftOver or CrossMap, and the conversion verified. Coordinate systems also differ: **0-based, half-open** intervals (BED) versus **1-based, closed** intervals (GFF, VCF, most browsers). For a BED interval `chr1 99 200`, the equivalent 1-based, closed interval is `chr1:100-200` (length 101 − 1 = 100 + ... see example below).

**Example (coordinate conversion).** BED `chr1 99 200` covers bases 100 through 200 in 1-based coordinates inclusive, a length of $200 - 99 = 101$ bases. The conversion is: 1-based start = BED start + 1, 1-based end = BED end.

---

### Structure Databases

| Resource | Content |
| --- | --- |
| **wwPDB (Protein Data Bank)** | Archive of experimentally determined structures of proteins, nucleic acids and complexes. Run by the worldwide PDB partnership: RCSB PDB, PDBe, PDBj, BMRB (NMR data) and EMDB for electron microscopy maps |
| **EMDB / EMPIAR** | Cryo-EM maps and raw image data |
| **BMRB** | NMR chemical shifts and related data |
| **AlphaFold Protein Structure Database** | Predicted structures for very large numbers of proteins, with per-residue confidence scores (pLDDT) |
| **ModelArchive, ESM Metagenomic Atlas** | Computed models |
| **SCOP / SCOPe, CATH** | Hierarchical classification of protein folds and domains |
| **PDBsum, PDBe-KB** | Per-entry summaries, ligands, interactions, annotations |
| **PubChem, ChEMBL, DrugBank, ZINC** | Small molecules, bioactivity, drugs and purchasable compounds |

**PDB identifiers** are four characters (digit followed by three alphanumerics, for example `1HHO`). The wwPDB has planned a move to longer extended identifiers (prefixed `pdb_`) when four-character codes are exhausted. [Unverified] Timing depends on deposition volume, so check current wwPDB announcements.

**Format notes.** The legacy **PDB format** is fixed-column text and cannot represent very large structures. **mmCIF/PDBx** is the current archival format.

```text
ATOM      1  N   VAL A   1      6.204  16.869   4.854  1.00 49.05           N
ATOM      2  CA  VAL A   1      6.913  17.759   4.607  1.00 43.14           C
```

Columns give record type, atom serial, atom name, residue, chain, residue number, x, y, z coordinates (in Å), occupancy, temperature factor (B-factor) and element.

**Interpreting quality.** Experimental structures carry quality metrics (resolution, R-free for crystallography, validation reports with clashscores and Ramachandran outliers). **Resolution** is a measure of detail where a smaller number means finer detail, and a structure at 1.5 Å resolution shows atomic positions more precisely than one at 3.5 Å. Predicted models have confidence scores that must be inspected before use.

---

### Protein Families, Domains and Functional Classification

| Resource | Approach |
| --- | --- |
| **Pfam** (now integrated into InterPro) | Profile hidden Markov models (HMMs) for protein families and domains |
| **InterPro** | Integrates signatures from many member databases (Pfam, PROSITE, SMART, PANTHER, CDD, PRINTS, Gene3D, SUPERFAMILY, TIGRFAMs, HAMAP and others) into unified entries |
| **PROSITE** | Patterns and profiles for functional sites |
| **SMART, CDD** | Domain annotation resources |
| **eggNOG, OrthoDB, OMA, PANTHER, OrthoFinder results** | Orthologous groups and gene family classification |
| **KEGG Orthology (KO)** | Functional orthologs linked to KEGG pathways |
| **MEROPS, CAZy, TCDB, CARD** | Specialized classification: peptidases, carbohydrate-active enzymes, transporters, antibiotic resistance |
| **Rfam** | RNA families (covariance models) |

**Orthologs versus paralogs.** **Orthologs** are genes in different species that diverged by speciation. **Paralogs** diverged by gene duplication. Function is more reliably transferred between orthologs than between paralogs, which is why orthology databases are used to propagate annotation.

**Profile HMM scoring (concept).** A profile HMM assigns a log-odds score comparing the probability of a sequence under the family model with its probability under a null model:

$$\text{score}=\log_2\frac{P(\text{sequence}\mid\text{family model})}{P(\text{sequence}\mid\text{null model})}$$

A positive score means the family model explains the sequence better than random background. Domain databases set **gathering thresholds** that define the cutoff for reporting membership.

---

### Variation, Disease and Clinical Databases

| Resource | Content |
| --- | --- |
| **dbSNP** | Catalog of short variants with reference SNP (`rs`) identifiers |
| **ClinVar** | Submitted interpretations of clinical significance of variants, with review status |
| **gnomAD** | Allele frequencies from large exome and genome cohorts, plus gene-level constraint metrics |
| **1000 Genomes, HGDP, TOPMed, UK Biobank, All of Us** | Population and cohort-level resources (access terms differ, some are controlled access) |
| **dbVar, DGV, gnomAD-SV** | Structural variation |
| **COSMIC, cBioPortal, TCGA/GDC, ICGC/ARGO** | Somatic mutations and multi-omic data from tumors |
| **GWAS Catalog** | Published genome-wide association results |
| **OMIM** | Curated human gene and genetic disorder entries |
| **Orphanet, MONDO, HPO** | Rare disease knowledge and phenotype ontologies |
| **PharmGKB, ClinPGx** | Pharmacogenomics |
| **dbGaP, EGA** | Controlled-access repositories for human individual-level data |
| **ClinGen** | Expert curation of gene-disease validity and variant pathogenicity |

#### Variant nomenclature

The **HGVS** (Human Genome Variation Society) syntax describes a change relative to a stated reference sequence. Examples:

| Notation | Meaning |
| --- | --- |
| `NM_000518.5:c.20A>T` | Coding DNA reference. At coding position 20, adenine replaced by thymine |
| `NP_000509.1:p.(Glu7Val)` | Protein level. Residue 7 glutamate replaced by valine (the classic sickle cell change) |
| `NC_000011.10:g.5227002T>A` | Genomic reference. A substitution at a chromosomal position |

The reference accession **including its version** is part of the variant's definition. The same codon change can be numbered differently on different transcripts, which is why MANE Select transcripts are preferred for clinical reporting.

**VCF** files record variants with columns CHROM, POS, ID, REF, ALT, QUAL, FILTER, INFO and per-sample genotype fields. VCF positions are 1-based, and indels are anchored to a preceding base, so left-alignment and normalization (for example `bcftools norm`) matter when comparing variant sets.

**Allele frequency.** For a diploid population of $N$ individuals, the allele frequency of allele $a$ with $n_a$ observed copies is:

$$f_a = \frac{n_a}{2N}$$

**Worked example.** In a sample of 10,000 people where 40 copies of a variant are observed, $f = 40/20{,}000 = 0.002$ (0.2%). Variants rare in gnomAD are more plausible as causes of rare severe disease than common ones, but frequency thresholds depend on disease prevalence, inheritance model and penetrance.

#### Interpreting clinical significance

ClinVar classifications include pathogenic, likely pathogenic, uncertain significance, likely benign and benign. Each submission has a **review status** (for example single submitter, multiple submitters with no conflict, expert panel). **Conflicting interpretations** are common, and a classification can change as evidence accumulates. Database classifications are inputs to, not replacements for, formal variant interpretation (for example following ACMG/AMP guidelines).

---

### Expression and Omics Repositories

| Domain | Repository | Notes |
| --- | --- | --- |
| **Functional genomics (microarray and sequencing)** | **GEO** (NCBI), **ArrayExpress / BioStudies** (EMBL-EBI) | Accessions `GSE` (series), `GSM` (sample), `GPL` (platform) |
| **Curated expression** | **Expression Atlas**, **GTEx**, **Human Protein Atlas**, **Single Cell Expression Atlas**, **CZ CELLxGENE**, **Human Cell Atlas Data Portal** | Re-analyzed, standardized or single-cell data |
| **Proteomics** | **PRIDE**, MassIVE, jPOST, iProX (all in **ProteomeXchange**), PeptideAtlas | Mass spectrometry raw data and search results |
| **Metabolomics** | **MetaboLights**, Metabolomics Workbench, **HMDB**, **GNPS** | Spectra, metabolite identification, reference compounds |
| **Epigenomics** | GEO, ENCODE portal, IHEC data portal | Methylation, histone marks, accessibility, 3D genome |
| **Metagenomics** | **MGnify**, MG-RAST, JGI IMG/M, Qiita | Microbiome sequence data and analyses |
| **Imaging** | **BioImage Archive**, IDR (Image Data Resource), EMPIAR | Microscopy datasets |
| **Phenotypes and biodiversity** | IMPC, MorphoBank, GBIF, BOLD | Mouse knockout phenotypes, morphology, specimen records, barcodes |

**Metadata is as important as the data.** Without sample descriptions (organism, tissue, treatment, library type, platform), a dataset cannot be reused. Standards such as **MIAME** (microarray), **MINSEQE** (sequencing), **MIAPE** (proteomics), and **MIxS** (genome and metagenome contextual data) define what to report.

---

### Pathway, Interaction and Network Databases

| Resource | Content | Notes |
| --- | --- | --- |
| **KEGG** | Pathway maps, orthologs, compounds, diseases | Free for academic browsing, with licensing terms on bulk FTP downloads. [Unverified] Licensing terms change, so check KEGG's current policy |
| **Reactome** | Peer-reviewed, open human pathways and reactions, extended to other species by inference | Hierarchical event model |
| **WikiPathways** | Community-curated pathways | Open editing |
| **MetaCyc / BioCyc** | Experimentally elucidated metabolic pathways and enzymes across organisms | Tiered curation levels |
| **Rhea, BRENDA** | Biochemical reactions and enzyme kinetics | Reaction-level detail |
| **STRING** | Functional protein association networks combining experiments, curated pathways, co-expression, text mining, genomic context | Edges have confidence scores, and an edge does not necessarily mean a physical interaction |
| **BioGRID, IntAct, MINT, HuRI** | Curated physical and genetic interactions | Evidence code per interaction (method, publication) |
| **Gene Ontology (GO) annotations** | Functional annotation of gene products | See next section |
| **SIGNOR, OmniPath** | Signaling and regulatory interactions | Directed, signed edges |
| **JASPAR, TRANSFAC, ChEA, TRRUST** | Transcription factor binding motifs and regulatory interactions | Motif models (position weight matrices) |
| **STITCH, DrugBank, DGIdb, ChEMBL** | Drug-target interactions | Linking chemistry to biology |

**Interaction evidence caution.** Large interaction networks combine high-throughput assays (which have notable false-positive and false-negative rates) with small-scale experiments and computational predictions. Reporting the evidence type and score is essential, and a network edge should be read as a hypothesis weighted by its evidence.

---

### Ontologies and Controlled Vocabularies

An **ontology** is a formal, structured vocabulary of terms with defined relationships, allowing consistent annotation and computational reasoning.

| Ontology | Scope |
| --- | --- |
| **Gene Ontology (GO)** | Three aspects: **Molecular Function**, **Biological Process**, **Cellular Component** |
| **Sequence Ontology (SO)** | Terms for sequence features (for example `exon`, `missense_variant`) |
| **ChEBI** | Chemical entities of biological interest |
| **Cell Ontology, UBERON, EFO** | Cell types, anatomy, experimental factors |
| **HPO, MONDO, Disease Ontology** | Phenotypes and diseases |
| **NCBI Taxonomy, GTDB** | Organism classification (GTDB is genome-based and differs from NCBI Taxonomy for many prokaryotes) |
| **ECO** | Evidence and Conclusion Ontology: types of evidence supporting an assertion |
| **OBO Foundry** | Coordinated set of interoperable open ontologies |

**GO structure.** GO is a **directed acyclic graph (DAG)**: each term can have multiple parents, and relations such as `is_a` and `part_of` define the hierarchy. Annotation of a gene to a term implies annotation to all ancestor terms (the **true path rule**).

**GO annotation evidence codes** (for example EXP, IDA, IMP for experimental, ISS and IEA for inferred or electronic). `IEA` annotations are produced without manual review and are the most numerous, so analyses sometimes exclude them when high reliability is required.

**Over-representation analysis (ORA).** To test whether a gene set of size $n$ is enriched for a GO term, with background of $N$ genes of which $K$ carry the term, and $k$ of the $n$ carrying it, use the hypergeometric probability:

$$P(X \ge k)=\sum_{i=k}^{\min(n,K)}\frac{\binom{K}{i}\binom{N-K}{n-i}}{\binom{N}{n}}$$

**Worked example.** Background $N=20{,}000$ genes, $K=200$ carry a term (1%). A gene list of $n=100$ contains $k=8$ with the term. The expected count is $nK/N = 1$. Observing 8 is far above expectation, giving a small $P$. Because thousands of terms are tested, adjust for multiple testing (for example Benjamini–Hochberg), and choose the background to be the genes actually measured in the experiment, not the whole genome.

---

### Literature, Metadata and Knowledge Resources

| Resource | Content |
| --- | --- |
| **PubMed / MEDLINE** | Index of biomedical literature (PMID identifiers) |
| **PubMed Central, Europe PMC** | Full-text open and free articles, text-mining annotations |
| **bioRxiv, medRxiv** | Preprint servers |
| **Crossref, DataCite** | DOI registration for articles and datasets |
| **Zenodo, Figshare, Dryad** | General-purpose research data repositories |
| **GitHub / Software Heritage** | Code, with persistent archiving options |
| **FAIRsharing, re3data** | Registries of standards and databases |
| **Nucleic Acids Research (NAR) Database Issue and online database catalog** | Annual descriptions of new and updated resources |

**Medical Subject Headings (MeSH)** is the controlled vocabulary used to index PubMed.

---

### How Databases Are Built and Curated

```mermaid
flowchart TD
    A["Experiment or computation"] --> B["Submission with metadata"]
    B --> C["Automated validation checks"]
    C --> D{"Passes checks?"}
    D -->|No| E["Return to submitter for correction"]
    E --> B
    D -->|Yes| F["Accession assigned"]
    F --> G["Archive: stored, versioned, released"]
    G --> H["Data exchange between partner archives"]
    G --> I["Curation and annotation"]
    I --> J["Manual expert review"]
    I --> K["Computational annotation"]
    J --> L["Knowledgebase release"]
    K --> L
    L --> M["Cross-references to other databases"]
    M --> N["Access: web, API, bulk download, FTP"]
    N --> O["Users: analysis, citation, feedback and error reports"]
    O --> I
```

**Stages in detail**

1. **Submission:** data and metadata are entered through a web portal or command-line tool, often with a spreadsheet template. Embargoes (**hold dates**) can delay release until publication.
2. **Validation:** format, completeness and consistency checks. Some archives also screen for contamination or vector sequence, and check sample metadata against controlled vocabularies.
3. **Accessioning:** a permanent identifier is assigned.
4. **Curation:** manual (expert reading of literature, resolving conflicts) or automatic (rule-based pipelines, machine learning). Manual curation is accurate but slow, so large databases combine both.
5. **Release:** versioned snapshots at regular intervals, or continuous updates.
6. **Integration:** cross-references and shared identifiers link records across databases.
7. **Feedback:** users report errors, which curators review.

**Annotation propagation and its hazard.** Automatic annotation transfers function from a similar, already-annotated sequence. If the source annotation was wrong, the error spreads to everything that was annotated by similarity to it, producing **error propagation** and **transitive annotation** problems. Checking the **evidence code** and whether an annotation is experimental is the main defense.

---

### Data Access Methods

| Method | Typical use | Example |
| --- | --- | --- |
| **Web interface** | Interactive lookup and browsing | UniProt website, NCBI search |
| **Search syntax** | Field-specific queries | UniProt query fields, Entrez field tags such as `[Organism]` |
| **Bulk download (FTP/HTTPS)** | Local copies for large-scale analysis | NCBI and EBI FTP sites, release flat files |
| **REST API** | Programmatic retrieval of records | UniProt REST, Ensembl REST, PDBe API, RCSB data and search APIs |
| **Entrez Programming Utilities (E-utilities)** | Scripted access to NCBI databases | `esearch`, `efetch`, `elink`, `esummary` |
| **NCBI Datasets / command-line tools** | Genome, gene and virus data packages | `datasets`, `dataformat` |
| **SRA Toolkit** | Download and convert sequencing reads | `prefetch`, `fasterq-dump` |
| **BioMart, UCSC Table Browser** | Query-builder style extraction | Gene lists with attributes |
| **SPARQL endpoints** | Federated semantic queries | UniProt, Bgee, Wikidata, Rhea |
| **GraphQL APIs** | Flexible structured queries | Open Targets, PDB (RCSB) |
| **Cloud-hosted public datasets** | Analysis next to the data | SRA and other datasets hosted on commercial cloud storage |
| **Workflow-aware tools** | Reproducible retrieval inside pipelines | Biopython `Bio.Entrez`, Bioconductor packages, `bioservices`, `nf-core` pipelines |

**Rate limits and etiquette.** Public APIs restrict request frequency (for example NCBI E-utilities limits requests per second, and a larger allowance applies with an API key). Heavy use should use bulk downloads or local copies rather than repeated calls, and a contact email or tool name should be included in requests where requested.

**Controlled access.** Human individual-level genomic data (dbGaP, EGA, UK Biobank, All of Us) require an application, an approved research purpose and compliance with data use agreements and privacy rules.

---

### Identifier Mapping and Integration

Different databases use different identifiers for related entities, so integration depends on mapping.

| Entity | Common identifiers |
| --- | --- |
| **Gene** | NCBI Gene ID, Ensembl gene ID (`ENSG…`), HGNC ID and symbol, MGI ID, other organism-specific IDs |
| **Transcript** | RefSeq `NM_`, Ensembl `ENST…`, with version |
| **Protein** | UniProt accession, RefSeq `NP_`, Ensembl `ENSP…` |
| **Variant** | `rs` ID, ClinVar VCV/RCV, HGVS string, genomic coordinates plus alleles (CHROM-POS-REF-ALT) |
| **Compound** | PubChem CID, ChEBI ID, InChIKey, ChEMBL ID |
| **Publication** | PMID, DOI, PMCID |

**Mapping pitfalls**

- **One-to-many and many-to-many** relationships: one gene can have many transcripts and proteins, and one UniProt entry can map to several gene models.
- **Obsolete or merged identifiers:** records are retired or merged between releases. Resources such as the Ensembl ID history converter and UniProt ID mapping help track them.
- **Gene symbols are unstable and ambiguous.** The well-known case is that spreadsheet software converts gene symbols such as `SEPT2` or `MARCH1` to dates, which corrupted published supplementary tables. HGNC renamed several genes in response. Use stable IDs, not symbols, as primary keys.
- **Version mismatches:** annotation from one assembly or Ensembl release does not match another.

**Semantic integration.** Linked-data approaches publish records as **RDF triples** (subject–predicate–object), using persistent URIs and shared ontologies so that distinct databases can be queried together with **SPARQL**. A minimal example query structure:

```sparql
PREFIX up: <http://purl.uniprot.org/core/>
SELECT ?protein ?name
WHERE {
  ?protein a up:Protein ;
           up:organism <http://purl.uniprot.org/taxonomy/9606> ;
           up:recommendedName/up:fullName ?name .
}
LIMIT 5
```

[Unverified] Endpoint availability, URIs and the schema (class and property names) change between releases, so verify the query against the current documentation of the endpoint.

---

### FAIR Principles and Data Quality

The **FAIR** principles state that data should be:

| Principle | Meaning in practice |
| --- | --- |
| **Findable** | Persistent identifiers, rich metadata, indexed in searchable resources |
| **Accessible** | Retrievable through standard, open protocols, with metadata persisting even if the data are no longer available |
| **Interoperable** | Standard formats, shared vocabularies and ontologies, qualified cross-references |
| **Reusable** | Clear license, provenance, community-standard metadata |

Related frameworks include the **CARE** principles (collective benefit, authority to control, responsibility, ethics) for Indigenous data governance, the **Nagoya Protocol** concerning access and benefit-sharing for genetic resources, and **TRUST** principles for repositories. The **Core Trust Seal** and designation as a **Global Core Biodata Resource** (by the Global Biodata Coalition) or an **ELIXIR Core Data Resource** are examples of recognition that a resource is stable and well run.

**Common data quality problems**

| Problem | Example |
| --- | --- |
| **Contamination** | Genome assemblies contaminated by bacteria, vectors or adapter sequences |
| **Misannotation** | Wrong species, wrong gene function, wrongly predicted gene model |
| **Redundancy** | Near-identical entries inflating counts and biasing statistics |
| **Incomplete or inconsistent metadata** | Missing tissue, treatment or platform |
| **Sample mix-ups and mislabeled cell lines** | Cell lines found to be misidentified (the ICLAC register lists known cases) |
| **Batch effects** | Technical differences confounded with biology in re-used datasets |
| **Outdated records** | Retired genes or superseded assemblies still cited |
| **Bias in what is deposited** | Over-representation of human, model organisms and well-studied pathogens, under-representation of many lineages and ancestries |

[Inference] Reference databases built mainly from European-ancestry cohorts can give less accurate variant interpretation for other populations. Many studies have documented this for variant classification, though the magnitude varies by gene and resource.

---

### Practical Workflow: Using Databases Responsibly

1. **Define the question** and the entity type (gene, transcript, protein, variant, structure, dataset).
2. **Choose the authoritative resource** for that type (see the gene example table).
3. **Record the exact release or access date**, assembly version and accession versions.
4. **Retrieve by stable accession**, not by name or gene symbol.
5. **Check the evidence behind annotation** (manual versus automatic, experimental versus inferred).
6. **Cross-check across at least two independent resources** for critical facts.
7. **Handle ID mapping explicitly**, and report unmapped or ambiguous identifiers.
8. **Download bulk data once** and keep a local, versioned copy for reproducibility.
9. **Deposit your own data** in a standard repository with full metadata, and cite accessions in the manuscript.
10. **Report all of this** (database names, versions, queries, filters) in the methods section.

---

### Python Example: Parsing FASTA, Querying an API, and Counting Records

The first part is self-contained and runs offline. The second part (a network call) is wrapped in a function and shown for illustration, since it requires internet access and the endpoint's output format may change.

```python
import io
import re
from collections import Counter

FASTA = """>sp|P69905|HBA_HUMAN Hemoglobin subunit alpha OS=Homo sapiens OX=9606 GN=HBA1 PE=1 SV=2
MVLSPADKTNVKAAWGKVGAHAGEYGAEALERMFLSFPTTKTYFPHFDLSHGSAQVKGHG
KKVADALTNAVAHVDDMPNALSALSDLHAHKLRVDPVNFKLLSHCLLVTLAAHLPAEFTP
AVHASLDKFLASVSTVLTSKYR
>sp|P68871|HBB_HUMAN Hemoglobin subunit beta OS=Homo sapiens OX=9606 GN=HBB PE=1 SV=2
MVHLTPEEKSAVTALWGKVNVDEVGGEALGRLLVVYPWTQRFFESFGDLSTPDAVMGNPK
VKAHGKKVLGAFSDGLAHLDNLKGTFATLSELHCDKLHVDPENFRLLGNVLVCVLAHHFG
KEFTPPVQAAYQKVVAGVANALAHKYH
"""


def read_fasta(handle):
    """Yield (header, sequence) tuples from a FASTA file handle."""
    header, chunks = None, []
    for line in handle:
        line = line.strip()
        if not line:
            continue
        if line.startswith(">"):
            if header is not None:
                yield header, "".join(chunks)
            header, chunks = line[1:], []
        else:
            chunks.append(line)
    if header is not None:
        yield header, "".join(chunks)


def parse_uniprot_header(header):
    """Split a UniProt-style FASTA header into fields."""
    db, acc, rest = header.split("|", 2)
    entry_name, desc = rest.split(" ", 1)
    gene = re.search(r"GN=(\S+)", desc)
    return {
        "db": db, "accession": acc, "entry_name": entry_name,
        "gene": gene.group(1) if gene else None,
    }


def composition(seq):
    c = Counter(seq)
    n = len(seq)
    return {aa: round(c[aa] / n, 3) for aa in sorted(c)}


# Standard average residue masses (Da), plus one water for the intact chain
AVG = {"G": 57.0519, "A": 71.0788, "S": 87.0782, "P": 97.1167, "V": 99.1326,
       "T": 101.1051, "C": 103.1388, "L": 113.1594, "I": 113.1594, "N": 114.1038,
       "D": 115.0886, "Q": 128.1307, "K": 128.1741, "E": 129.1155, "M": 131.1926,
       "H": 137.1411, "F": 147.1766, "R": 156.1875, "Y": 163.1760, "W": 186.2132}


def avg_mass(seq):
    return sum(AVG[a] for a in seq) + 18.0153


if __name__ == "__main__":
    for header, seq in read_fasta(io.StringIO(FASTA)):
        meta = parse_uniprot_header(header)
        print(meta["accession"], meta["gene"], "length", len(seq),
              "mass", round(avg_mass(seq), 1))
        top = sorted(composition(seq).items(), key=lambda kv: -kv[1])[:3]
        print("  top residues:", top)


# Illustration only (needs internet access and the `requests` package):
def fetch_uniprot_fasta(accession):
    import requests
    url = f"https://rest.uniprot.org/uniprotkb/{accession}.fasta"
    r = requests.get(url, timeout=30)
    r.raise_for_status()
    return r.text
```

**Output** (offline portion; masses are approximate and depend on the mass table used)

```text
P69905 HBA1 length 142 mass 15126.4
  top residues: [('A', 0.176), ('L', 0.134), ('S', 0.106)]
P68871 HBB1 length 147 mass 15867.2
  top residues: [('V', 0.129), ('L', 0.122), ('H', 0.095)]
```

[Unverified] The gene field printed for the second record depends on the header text. In the sequence header shown above it reads `GN=HBB`, so the program prints `HBB`, not `HBB1`, and the composition and mass values quoted here should be treated as indicative until the script is run in your own environment.

---

### Self-Check Questions

Use these to verify understanding before advancing. Answers follow.

1. What is the difference between a primary and a secondary database? Give one example of each.
2. Why should an accession be cited with its version?
3. What does a BLAST E-value of $10^{-30}$ mean?
4. Why are gene symbols unreliable as primary keys when merging datasets?
5. How does UniProtKB/Swiss-Prot differ from UniProtKB/TrEMBL?
6. A BED interval is `chr2 499 600`. What is the equivalent 1-based, inclusive interval?
7. Why should a GO enrichment analysis use the measured genes as background?
8. A variant is observed in 12 alleles among 6,000 diploid individuals. What is its allele frequency?

**Answers**

1. A primary database holds data as submitted (for example GenBank). A secondary database holds curated or derived information built from primary data (for example InterPro or Pfam, which derive family models from sequences).
2. The same accession can point to a sequence that was later revised. The version number identifies the exact sequence used, so results are reproducible and variant coordinates are unambiguous.
3. About $10^{-30}$ hits as good as the observed one are expected by chance in a database of that size, so chance is an implausible explanation and the similarity is statistically significant (a statement about similarity, with homology as the usual interpretation).
4. Symbols are renamed, are shared by multiple genes or species, can be misread by software (for example converted into dates), and are not guaranteed to be unique across databases. Stable identifiers (for example Ensembl or NCBI Gene IDs, HGNC IDs) avoid these issues.
5. Swiss-Prot entries are manually reviewed by curators, with evidence-tagged annotation. TrEMBL entries are annotated automatically, are far more numerous, and have not been manually reviewed.
6. 1-based start = 499 + 1 = 500, end = 600. The interval is `chr2:500-600` and has length 101 bases.
7. Genes that were not measurable could never appear in the result list, so including them in the background inflates apparent enrichment. The background must reflect the population from which the gene list could have been drawn.
8. There are $2\times6{,}000=12{,}000$ alleles, so $f=12/12{,}000=0.001$ (0.1%).

---

### Common Pitfalls

1. **Citing names instead of accessions**, and omitting versions and release dates.
2. **Mixing genome assemblies** (for example GRCh37 coordinates with GRCh38 annotation) without liftover.
3. **Confusing 0-based and 1-based coordinates** when moving between BED, VCF and GFF.
4. **Trusting inferred annotation** (IEA, TrEMBL, similarity-based) as if it were experimental.
5. **Using a gene symbol as an identifier** and losing records to renames, aliases or spreadsheet auto-formatting.
6. **Treating one transcript or protein per gene** as the only one, or picking the wrong transcript for variant naming.
7. **Ignoring review status and conflicts in ClinVar**, or using a single database for clinical decisions.
8. **Reading STRING or other network edges as physical interactions** without checking the evidence channel.
9. **Using the wrong background set** in enrichment analysis.
10. **Not accounting for redundancy and ascertainment bias** when training or benchmarking models on database content.
11. **Assuming a database is current**, and failing to record the version.
12. **Violating access terms or privacy**, for example attempting to re-identify participants in controlled-access data.
13. **Ignoring licensing** of derived content (for example some resources restrict redistribution or commercial use).
14. **Hitting APIs aggressively** instead of using bulk download.
15. **Not depositing your own data**, or depositing with poor metadata.

---

### Conclusion

Biological databases are the shared memory of the life sciences. They range from archival repositories of raw sequence and structure data to expert-curated knowledgebases, ontologies and integrative networks, linked by accession numbers and cross-references. Reliable use means choosing the authoritative resource for each data type, reading the evidence behind annotations, using stable versioned identifiers, handling coordinate systems and identifier mapping carefully, recording releases for reproducibility, and respecting access and licensing rules. Equally, contributors have a duty to deposit well-described, standards-compliant data so the collective resource continues to grow in value.

**Related Topics**

- Sequence alignment and BLAST statistics
- Genome annotation and gene prediction
- Variant calling, annotation and clinical interpretation
- Ontologies, semantic web and knowledge graphs
- Workflow management and reproducible bioinformatics
- Data standards, metadata and the FAIR principles
- Identifier mapping and cross-database integration
- Public cloud genomics and large-scale data access
- Privacy, consent and controlled-access genomic data
- Text mining of biomedical literature