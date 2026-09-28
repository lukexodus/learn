## Biological Databases


### Overview

Biological databases are structured, curated repositories that store, organize, and provide access to biological data — sequences, structures, pathways, literature, and experimental results. They form the data infrastructure underlying nearly all computational biology, enabling reproducible research through standardized formats, cross-referencing, and version control of biological knowledge.

### Classification by Data Type

#### 1. Primary Sequence Databases

Store raw nucleotide and protein sequences submitted directly by researchers, with minimal curation beyond format validation.

- **GenBank** (NCBI, USA) — nucleotide sequence archive; part of the International Nucleotide Sequence Database Collaboration (INSDC)
- **EMBL-Bank/ENA** (EMBL-EBI, Europe) — European nucleotide archive, INSDC partner
- **DDBJ** (Japan) — DNA Data Bank of Japan, third INSDC partner
- **UniProt/TrEMBL** — automatically annotated, unreviewed protein sequences

These three INSDC members synchronize records daily, so a sequence submitted to any one is mirrored in the others.

#### 2. Secondary (Curated) Databases

Apply expert curation, cross-referencing, and quality control to primary data.

- **UniProtKB/Swiss-Prot** — manually curated, non-redundant protein sequence database with extensive functional annotation
- **RefSeq** (NCBI) — non-redundant, curated reference sequences for genomes, transcripts, and proteins
- **Ensembl** — curated genome annotation and comparative genomics across vertebrates and model organisms

#### 3. Structural Databases

- **Protein Data Bank (PDB)** — repository of experimentally determined 3D structures (X-ray crystallography, NMR, cryo-EM)
- **AlphaFold DB** — predicted protein structures generated computationally, covering essentially the full proteomes of many species
- **PDBe / PDBj** — regional mirrors and value-added services built atop the PDB

#### 4. Pathway and Interaction Databases

- **KEGG** (Kyoto Encyclopedia of Genes and Genomes) — metabolic and signaling pathway maps
- **Reactome** — manually curated, peer-reviewed pathway database
- **STRING** — protein-protein interaction networks, combining experimental and predicted associations
- **BioGRID** — curated protein and genetic interaction data

#### 5. Genome Browsers and Variant Databases

- **UCSC Genome Browser** — genome assembly visualization with extensive annotation tracks
- **Ensembl Genome Browser** — comparative genome browsing with variant effect prediction
- **dbSNP / ClinVar** — single nucleotide polymorphism and clinical variant significance databases
- **gnomAD** — population-scale allele frequency database from aggregated sequencing data

#### 6. Literature and Ontology Databases

- **PubMed / PubMed Central** — biomedical literature abstracts and full text
- **Gene Ontology (GO)** — controlled vocabulary describing gene product function, process, and cellular location
- **MeSH** (Medical Subject Headings) — controlled vocabulary for indexing biomedical literature

### Database Ecosystem Map (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
<text x="450" y="20" font-size="16" text-anchor="middle" font-weight="bold">Biological Database Ecosystem (svg_diagram)</text>
<rect x="30" y="50" width="180" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="120" y="75" font-size="12" text-anchor="middle" font-weight="bold">Primary Sequence</text>
<text x="120" y="92" font-size="10" text-anchor="middle">GenBank / ENA / DDBJ</text>
<text x="120" y="106" font-size="10" text-anchor="middle">(INSDC)</text>
<rect x="30" y="150" width="180" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="120" y="175" font-size="12" text-anchor="middle" font-weight="bold">Secondary/Curated</text>
<text x="120" y="192" font-size="10" text-anchor="middle">Swiss-Prot / RefSeq</text>
<text x="120" y="206" font-size="10" text-anchor="middle">Ensembl</text>
<rect x="30" y="250" width="180" height="70" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="120" y="275" font-size="12" text-anchor="middle" font-weight="bold">Structural</text>
<text x="120" y="292" font-size="10" text-anchor="middle">PDB / AlphaFold DB</text>
<rect x="350" y="100" width="200" height="70" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="450" y="125" font-size="12" text-anchor="middle" font-weight="bold">Pathway/Interaction</text>
<text x="450" y="142" font-size="10" text-anchor="middle">KEGG / Reactome</text>
<text x="450" y="156" font-size="10" text-anchor="middle">STRING / BioGRID</text>
<rect x="350" y="220" width="200" height="70" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="450" y="245" font-size="12" text-anchor="middle" font-weight="bold">Variant/Clinical</text>
<text x="450" y="262" font-size="10" text-anchor="middle">dbSNP / ClinVar</text>
<text x="450" y="276" font-size="10" text-anchor="middle">gnomAD</text>
<rect x="670" y="160" width="200" height="70" rx="6" fill="#f0fdf4" stroke="#15803d" />
<text x="770" y="185" font-size="12" text-anchor="middle" font-weight="bold">Ontology/Literature</text>
<text x="770" y="202" font-size="10" text-anchor="middle">Gene Ontology</text>
<text x="770" y="216" font-size="10" text-anchor="middle">PubMed / MeSH</text>
<line x1="210" y1="85" x2="350" y2="130" stroke="#666" stroke-width="1.5" />
<line x1="210" y1="185" x2="350" y2="135" stroke="#666" stroke-width="1.5" />
<line x1="210" y1="285" x2="350" y2="150" stroke="#666" stroke-width="1.5" />
<line x1="550" y1="135" x2="670" y2="185" stroke="#666" stroke-width="1.5" />
<line x1="550" y1="255" x2="670" y2="205" stroke="#666" stroke-width="1.5" />
<line x1="450" y1="170" x2="450" y2="220" stroke="#666" stroke-width="1.5" />
</svg>

### Data Formats and Interoperability

#### Sequence Formats

- **FASTA**: header line prefixed with `>` followed by raw sequence characters on subsequent lines.
- **FASTQ**: FASTA-like format augmented with per-base quality scores (Phred scale), standard for next-generation sequencing reads.
- **GenBank flat file**: rich annotation format including features, source organism, and literature references alongside sequence.

#### Variant and Alignment Formats

- **VCF** (Variant Call Format): tab-delimited format for representing genomic variants relative to a reference.
- **SAM/BAM**: Sequence Alignment/Map format (text and compressed binary) for storing read alignments to a reference genome.
- **GFF/GTF**: General Feature Format for genome annotation coordinates (genes, exons, features).

### Programmatic Access

#### Entrez Programming Utilities (E-utilities)

NCBI's E-utilities provide REST-style access to GenBank, PubMed, and related databases.



```
https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi?db=nucleotide&term=BRCA1[gene]
https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=nucleotide&id=NM_007294&rettype=fasta
```

#### Biopython Example

```python
from Bio import Entrez, SeqIO

Entrez.email = "researcher@example.org"
handle = Entrez.efetch(db="nucleotide", id="NM_007294", rettype="fasta", retmode="text")
record = SeqIO.read(handle, "fasta")
print(record.id, len(record.seq))
```

#### REST API Access (UniProt Example)

```python
import requests

response = requests.get("https://rest.uniprot.org/uniprotkb/P04637.json")
data = response.json()
print(data["proteinDescription"]["recommendedName"]["fullName"]["value"])
```

### Database Query Pipeline

```mermaid
flowchart TD
    Q[User Query: Gene/Protein ID] --> A[API/REST Endpoint]
    A --> B{Database Type}
    B -->|Sequence| C[GenBank/UniProt]
    B -->|Structure| D[PDB/AlphaFold DB]
    B -->|Pathway| E[KEGG/Reactome]
    C --> F[Parse Response: FASTA/JSON/XML]
    D --> F
    E --> F
    F --> G[Downstream Analysis Pipeline]
```

### Cross-Referencing and Identifier Mapping

Because the same biological entity often has different identifiers across databases (e.g., a gene may have an Entrez Gene ID, an Ensembl Gene ID, a UniProt accession, and an HGNC symbol simultaneously), identifier mapping services are essential infrastructure.

- **HGNC** (HUGO Gene Nomenclature Committee) — authoritative human gene symbol registry
- **UniProt ID Mapping service** — cross-references UniProt accessions to over 100 other database identifier systems
- **MyGene.info** — REST API for aggregated gene annotation across sources

### Database Curation Tiers

**Key Points**

- **Automated/unreviewed** (e.g., TrEMBL): computationally annotated, high volume, lower per-record confidence
- **Manually curated** (e.g., Swiss-Prot): literature-reviewed by expert biocurators, lower volume, higher confidence
- **Community-curated** (e.g., Wikipedia-style models like WikiPathways): crowd-maintained with editorial oversight
- Database choice should match the required confidence level: exploratory/high-throughput analysis often favors comprehensive unreviewed sets, while claims intended for publication typically rely on curated records. [Inference: appropriate database choice is context-dependent on the specific research question and downstream use]

### Version Control and Reproducibility

Biological databases are continuously updated as new evidence accumulates (e.g., reference genome assembly revisions such as GRCh37 to GRCh38). Reproducible analyses require recording the exact database version/release and, where applicable, the genome build used, since coordinate systems are not interchangeable across assembly versions.

### Data Submission Standards

Many journals and funding bodies mandate deposition of primary data (sequences, structures, expression data) into public databases prior to publication:

- Sequences → GenBank/ENA/DDBJ
- Structures → PDB
- Gene expression → GEO (Gene Expression Omnibus) or ArrayExpress
- Proteomics → PRIDE (PRoteomics IDEntifications database)

**Related Topics**

- FASTA/FASTQ/VCF file format parsing and manipulation
- REST API design principles for bioinformatics tools
- Gene Ontology enrichment analysis
- Genome assembly versions and liftover between coordinate systems
- Biopython and Bioconductor ecosystem
- Sequence alignment algorithms (BLAST, local vs. global alignment)
- Database normalization principles in relational biological data models