## Prokaryotic Taxonomy and Classification


### Introduction and Scope

Prokaryotic taxonomy is the scientific discipline concerned with describing, naming, and organizing members of the domains **Bacteria** and **Archaea**. The term "prokaryote" describes a cellular organization (no membrane-bound nucleus), not a monophyletic group. Bacteria and Archaea are separate domains, so "prokaryote" is a *grade* rather than a *clade*.

Taxonomy relies on three distinct but interdependent activities:

| Activity | Question answered | Output |
| --- | --- | --- |
| **Classification** | How are organisms grouped into taxa based on similarity or ancestry? | Hierarchy of taxa (domain to species) |
| **Nomenclature** | What is the correct, unique name of each taxon? | Formal Latinized names governed by a Code |
| **Identification** | To which existing taxon does an unknown isolate belong? | Assignment of an isolate to a named taxon |

**Key Points**

- Prokaryotes lack a universally accepted biological species concept because they reproduce asexually and exchange DNA by horizontal gene transfer (HGT).
- Modern practice is *polyphasic*: it integrates phenotypic, chemotaxonomic, and genotypic data, with genome sequence comparison now the dominant source of evidence.
- Multiple taxonomic frameworks coexist (LPSN/ICNP, NCBI Taxonomy, GTDB, SILVA). Names and ranks can differ between them, so every taxonomic statement should name the framework and, ideally, the release used.

### Historical Development

| Period | Milestone | Significance |
| --- | --- | --- |
| 1670s | Leeuwenhoek's microscopy | First observations of "animalcules" |
| 1872-1875 | Ferdinand Cohn's classification of bacteria into genera | Morphology-based systematics |
| 1884 | Hans Christian Gram's staining method | Division into Gram-positive and Gram-negative cells |
| 1923 | *Bergey's Manual of Determinative Bacteriology* (first edition) | Standard reference for identification |
| 1960s | Numerical taxonomy (Sneath and Sokal) | Quantitative similarity coefficients and clustering |
| 1962 | Stanier and van Niel formalize the prokaryote/eukaryote dichotomy | Cellular organization as a primary division |
| 1977 | Woese and Fox use 16S rRNA oligonucleotide catalogs | Discovery of Archaea as a distinct lineage |
| 1980 | Approved Lists of Bacterial Names | Nomenclatural "clean slate" |
| 1987 | Wayne et al. adopt DNA-DNA hybridization (DDH) as the species criterion | Genomic species definition (about 70% DDH) |
| 1990 | Woese, Kandler, and Wheelis propose domains Bacteria, Archaea, and Eucarya | Three-domain system |
| 2001-2012 | *Bergey's Manual of Systematic Bacteriology*, 2nd ed. (5 volumes) | 16S-based phylogenetic framework |
| 2005-2014 | Multilocus sequence analysis (MLSA), ANI, and digital DDH (dDDH) | Genome-scale species delineation |
| 2018-present | Genome Taxonomy Database (GTDB) | Phylogenomically normalized taxonomy |
| 2021 | Valid publication of 42 phylum names (Oren and Garrity) | Phylum rank brought into the nomenclatural framework, with the suffix *-ota* |
| 2022 | SeqCode proposed | Nomenclatural code allowing sequence-based type material |

### Taxonomic Hierarchy

Prokaryotic classification uses a nested hierarchy of ranks. Names above genus level are formed by adding a standard suffix to the stem of the type genus.

| Rank | Suffix | Example (*Escherichia coli*) |
| --- | --- | --- |
| Domain | none | Bacteria |
| Phylum | *-ota* | Pseudomonadota (formerly Proteobacteria) |
| Class | *-ia* | Gammaproteobacteria |
| Order | *-ales* | Enterobacterales |
| Family | *-aceae* | Enterobacteriaceae |
| Genus | none (capitalized Latin noun) | *Escherichia* |
| Species | none (binomial) | *Escherichia coli* |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 410" width="680" height="410" role="img">
<title>Prokaryotic Taxonomic Ranks with Escherichia coli Example (svg_diagram)</title>
<rect x="0" y="0" width="680" height="410" fill="#ffffff" stroke="#cbd5e1" />
<text x="340" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Prokaryotic Taxonomic Ranks: Escherichia coli Example (svg_diagram)</text>
<text x="115" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#475569">Rank</text>
<text x="280" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#475569">Typical suffix</text>
<text x="505" y="52" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#475569">Example</text>
<rect x="30" y="60" width="170" height="38" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Domain</text>
<rect x="210" y="60" width="140" height="38" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="280" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">(none)</text>
<rect x="360" y="60" width="290" height="38" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="505" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Bacteria</text>
<rect x="30" y="104" width="170" height="38" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Phylum</text>
<rect x="210" y="104" width="140" height="38" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="280" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">-ota</text>
<rect x="360" y="104" width="290" height="38" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="505" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Pseudomonadota</text>
<rect x="30" y="148" width="170" height="38" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Class</text>
<rect x="210" y="148" width="140" height="38" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="280" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">-ia</text>
<rect x="360" y="148" width="290" height="38" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="505" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Gammaproteobacteria</text>
<rect x="30" y="192" width="170" height="38" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="216" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Order</text>
<rect x="210" y="192" width="140" height="38" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="280" y="216" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">-ales</text>
<rect x="360" y="192" width="290" height="38" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="505" y="216" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Enterobacterales</text>
<rect x="30" y="236" width="170" height="38" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Family</text>
<rect x="210" y="236" width="140" height="38" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="280" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">-aceae</text>
<rect x="360" y="236" width="290" height="38" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="505" y="260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Enterobacteriaceae</text>
<rect x="30" y="280" width="170" height="38" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Genus</text>
<rect x="210" y="280" width="140" height="38" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="280" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">(none)</text>
<rect x="360" y="280" width="290" height="38" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="505" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-style="italic" fill="#0f172a">Escherichia</text>
<rect x="30" y="324" width="170" height="38" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="115" y="348" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">Species</text>
<rect x="210" y="324" width="140" height="38" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="280" y="348" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#0f172a">(binomial)</text>
<rect x="360" y="324" width="290" height="38" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="505" y="348" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-style="italic" fill="#0f172a">Escherichia coli</text>
<text x="340" y="392" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">Suffixes follow ICNP conventions; the domain rank itself is not regulated by the Code.</text>
</svg>

**Key Points**

- Subspecies, subclass (*-idae*), suborder (*-ineae*), subfamily (*-oideae*), and tribe (*-eae*) ranks also exist. Some historical class names (for example, Bacilli and Clostridia) do not follow the *-ia* pattern strictly.
- Taxon names are capitalized from genus upward and italicized at genus and species level (and often for all ranks in journals).
- The species epithet is never used alone. After first use the genus may be abbreviated (*E. coli*).

### Nomenclature and Naming Codes

#### The International Code of Nomenclature of Prokaryotes (ICNP)

The ICNP (formerly the *Bacteriological Code*) governs the names of prokaryotic taxa from subspecies up to class, and since the 2021 revisions it covers the phylum rank as well. The Approved Lists of Bacterial Names (effective 1 January 1980) are the starting point for priority. A name has standing in nomenclature only if it has been **validly published**.

| Concept | Meaning |
| --- | --- |
| **Effective publication** | The name appears in a publicly accessible, permanent scientific record |
| **Valid publication** | Effective publication in the *International Journal of Systematic and Evolutionary Microbiology* (IJSEM), or inclusion in an IJSEM Validation List, with the required nomenclatural information |
| **Protologue** | The original formal description, including etymology and diagnosis |
| **Priority** | The earliest validly published legitimate name for a taxon takes precedence |
| **Nomenclatural type** | The reference element that fixes a name (type strain for species, type species for genus, type genus for family) |

Common Latin tags used when proposing or revising names:

- ***sp. nov.***, ***gen. nov.***, ***fam. nov.***: a new species, genus, or family.
- ***comb. nov.***: a new combination (an existing epithet moved to another genus), for example *Clostridioides difficile* comb. nov.
- ***nom. rev.***: a revived name.
- ***Candidatus***: a provisional status for uncultured taxa (see below).

#### The Type Concept

A **type strain** is the living culture that permanently carries a species name. Under the ICNP, type strains must be deposited in at least two publicly accessible culture collections in different countries (version-dependent; check the current Code). Type strain citations list equivalent culture-collection numbers with a superscript T, for example *E. coli* ATCC 11775ᵀ = DSM 30083ᵀ. A **type species** is the species that anchors a genus name, and a **type genus** anchors a family name. If a genus is split, the portion containing the type species retains the original name.

#### *Candidatus* and SeqCode

Most prokaryotic diversity has never been cultivated, so the culture-based type strain requirement excludes most lineages from the ICNP. Two mechanisms address this:

- ***Candidatus***: A provisional status for taxa characterized by sequence data and other evidence but lacking a pure culture. These names are not validly published under the ICNP.
- **SeqCode**: A separate code (Hedlund et al., 2022) that allows a genome sequence (from an isolate, metagenome-assembled genome, or single-cell genome) to serve as the nomenclatural type.

```mermaid
flowchart LR
    A["Newly characterized lineage"] --> B{"Pure culture available?"}
    B -->|"Yes"| C["ICNP: deposit type strain in two collections in two countries"]
    C --> D["Valid publication in IJSEM or Validation List"]
    B -->|"No"| E{"High-quality genome available?"}
    E -->|"Yes"| F["Candidatus status or SeqCode name with genome as type"]
    E -->|"No"| G["Informal designation only"]
```

### Defining Species and Higher Ranks

#### The Prokaryotic Species Problem

The biological species concept (interbreeding populations) fails for organisms that divide clonally and acquire DNA across species boundaries. The working definition is the **phylogenetic-genomic species concept**: a category of strains sharing a high degree of genomic similarity and a diagnostic phenotypic trait set, with measurable genomic coherence.

Genomes within a species vary substantially in gene content. The **pan-genome** is the union of all genes found in a species, and the **core genome** is the subset present in all strains.

#### Operational Species Thresholds

| Method | Same-species guideline | Notes |
| --- | --- | --- |
| DNA-DNA hybridization (DDH) | ≥ 70% reassociation and ΔTm ≤ 5 °C | Historical gold standard; laborious and not cumulative |
| Digital DDH (dDDH, GGDC) | ≥ 70% | In silico replacement for wet-lab DDH |
| Average nucleotide identity (ANI) | ≈ 95-96% | Approximates 70% DDH; observed discontinuity near 95% in large genome surveys |
| 16S rRNA gene identity | Evidence for *distinct* species if < 98.65% | Not sufficient for same-species assignment |
| G+C content (mol%) | Species variation commonly ≤ 1% | Guideline only; genus variation commonly ≤ about 10% |

**Average nucleotide identity** is the mean identity over orthologous genomic fragments shared between two genomes:

$$\text{ANI} = \frac{1}{n}\sum_{i=1}^{n} \text{id}_i$$

where $n$ is the number of reciprocal best-match orthologous fragments and $\text{id}_i$ is the nucleotide identity of fragment $i$.

**Digital DDH** (GGDC formula 2) is computed from high-scoring segment pairs (HSPs) as:

$$\text{dDDH} = \frac{\text{identities}}{\text{HSP length}}$$

This formula is recommended because it is relatively insensitive to genome incompleteness.

**G+C content** is:

$$\text{G+C mol\%} = \frac{G + C}{A + T + G + C} \times 100$$

16S rRNA gene sequence identity has a low resolving power at the species level. Two strains with ≥ 98.65% 16S identity may still be different species, so genome comparison is required for confirmation.

#### Delimiting Genera and Higher Ranks

No universal threshold exists above species. Common practices include:

- **Percentage of conserved proteins (POCP)**: A genus-level guideline of about 50% (Qin et al., 2014).

$$\text{POCP} = \frac{C_1 + C_2}{T_1 + T_2} \times 100\%$$

Here $C_1$ and $C_2$ are the numbers of conserved proteins in genomes 1 and 2 (BLASTP, E-value < $10^{-5}$, identity > 40%, aligned coverage > 50%), and $T_1$ and $T_2$ are the total protein counts.

- **Average amino acid identity (AAI)**: Used for genus and family level comparisons.
- **Relative evolutionary divergence (RED)**: A tree-based metric used by GTDB to normalize ranks (described below).
- **Monophyly in a robust phylogenomic tree**: The preferred criterion for acceptance of genera and higher ranks.

### Polyphasic Taxonomy

A polyphasic description integrates multiple independent data types. The following evidence categories are standard in a species protologue.

#### Phenotypic Characterization

| Character | Methods | Discriminatory value |
| --- | --- | --- |
| Cell morphology | Light and electron microscopy | Shape (coccus, bacillus, spirillum, filament), size, arrangement |
| Gram reaction | Gram stain, KOH string test | Reflects envelope structure (not phylogeny) |
| Motility and flagella | Wet mount, soft agar, flagellar stain | Flagellar arrangement (monotrichous, peritrichous, etc.) |
| Endospore formation | Malachite green stain, heat resistance | Characteristic of many Bacillota |
| Oxygen relationship | Thioglycolate tube, anaerobic jar | Obligate aerobe, facultative, aerotolerant, obligate anaerobe |
| Growth ranges | Temperature, pH, NaCl gradients | Psychrophile to hyperthermophile; acidophile; halophile |
| Enzyme activity | Catalase, oxidase, urease, nitrate reductase | Rapid diagnostic tests |
| Carbon source use | API strips, Biolog plates | Metabolic fingerprinting |
| Antibiotic susceptibility | Disk diffusion, MIC | Supplementary diagnostic data |

#### Chemotaxonomic Characterization

| Marker | Technique | Taxonomic information |
| --- | --- | --- |
| Cellular fatty acids (FAME) | GC with standardized extraction | Profiles differ among genera and species |
| Respiratory quinones | HPLC / LC-MS | Ubiquinones (for example Q-8) common in Gammaproteobacteria; menaquinones common in Gram-positive taxa |
| Polar lipids | Two-dimensional TLC | Phosphatidylethanolamine, phosphatidylglycerol, diphosphatidylglycerol, and others |
| Peptidoglycan diamino acid | Acid hydrolysis and chromatography | *meso*-DAP, LL-DAP, L-Lys, and others define peptidoglycan types |
| Mycolic acids | TLC / HPLC | Diagnostic for mycolic acid-containing Actinomycetota (for example *Mycobacterium*, *Corynebacterium*) |
| Whole-cell mass spectra | MALDI-TOF MS | Rapid fingerprinting for identification |

#### Genotypic Characterization

- Genome sequencing with assembly quality metrics (completeness, contamination, N50)
- 16S rRNA gene sequence similarity and phylogeny
- ANI, dDDH, and POCP or AAI
- Genome G+C content and genome size
- Multilocus sequence analysis (MLSA) of housekeeping genes (*gyrB*, *rpoB*, *recA*, *atpD*, and others)

### Phylogenetic Foundations

#### The 16S rRNA Gene

The 16S rRNA gene (about 1,500 bp; 1,542 nt in *E. coli*) is present in all prokaryotes, functionally constant, and contains conserved regions alternating with nine hypervariable regions (V1-V9). It remains the primary marker for amplicon-based community profiling and for first-pass identification.

The simplest corrected evolutionary distance is the Jukes-Cantor model, where $p$ is the proportion of differing aligned sites:

$$d = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

Maximum-likelihood analyses typically use richer substitution models (for example GTR+Γ). Branch support is estimated by bootstrapping or ultrafast bootstrap approximations.

**Limitations of the 16S rRNA gene:**

- Genomes may carry multiple, slightly divergent copies (commonly 1-15 or more; the count varies by lineage).
- Resolution is poor at species level and for closely related lineages.
- Single-gene trees can be distorted by recombination or HGT of rRNA operons (rare but documented).
- Primer bias and variable-region choice influence amplicon-based taxonomic assignments.

#### Multilocus Sequence Analysis (MLSA)

MLSA concatenates several (typically 4-8) conserved protein-coding housekeeping genes. It offers greater resolution than 16S for closely related taxa, and large schemes are curated in repositories such as PubMLST. Its genus- and species-level thresholds are lineage-specific.

#### Phylogenomics

Modern trees are inferred from concatenated alignments of dozens to hundreds of conserved single-copy marker proteins. Examples include the 120 bacterial and 53 archaeal markers used by GTDB, and AMPHORA- or PhyloPhlAn-style marker sets. Common inference tools include IQ-TREE, RAxML, and FastTree. Supertree and coalescent approaches can be used to accommodate gene-tree discordance.

### Genome-Based Taxonomy and the GTDB

The **Genome Taxonomy Database (GTDB)** (Parks et al., 2018, 2020, 2022) is a phylogenomically consistent taxonomy for Bacteria and Archaea. Its design principles are:

1. **Genome-derived phylogeny**: Trees are inferred from concatenated alignments of 120 bacterial or 53 archaeal markers.
2. **Monophyly**: Polyphyletic or paraphyletic groups are split or reassigned.
3. **Rank normalization by RED**: The root has RED = 0 and extant tips have RED = 1; interior nodes are placed in between according to relative branch lengths. Ranks are assigned by comparing node RED values to rank-specific medians (approximately 0.32 phylum, 0.49 class, 0.62 order, 0.77 family, 0.92 genus; values from the original publication and may shift between releases).
4. **Species clusters**: Genomes are clustered using ANI (default circumscription about 95% with a minimum alignment fraction), with a designated representative genome per species.
5. **Placeholder suffixes**: Lineages split from a polyphyletic parent receive alphabetic suffixes (for example `Firmicutes_A`) until formal names exist.

Differences between GTDB and LPSN/NCBI are routine. GTDB has progressively aligned its phylum names with validly published names across releases; verify against the release notes of the version in use.

```mermaid
flowchart TD
    A["Genome assembly (isolate, MAG, SAG)"] --> B["Quality control: completeness and contamination"]
    B --> C["Identify marker genes (120 bacterial / 53 archaeal)"]
    C --> D["Concatenated alignment"]
    D --> E["Place genome in GTDB reference tree"]
    E --> F{"ANI to nearest representative >= species radius?"}
    F -->|"Yes"| G["Assign existing GTDB species"]
    F -->|"No"| H["Classify to deepest supported rank using RED and placement"]
```

### Major Prokaryotic Lineages

#### Bacterial Phyla

Phylum names differ among LPSN, NCBI, SILVA, and GTDB. The table lists the commonly used legacy name, the validly published name (Oren and Garrity, 2021), representative genera, and a notable feature.

| Legacy name | Validly published name | Representative genera | Notable features |
| --- | --- | --- | --- |
| Proteobacteria | Pseudomonadota | *Escherichia*, *Pseudomonas*, *Rhizobium*, *Vibrio* | Gram-negative; most phenotypically diverse phylum |
| Firmicutes | Bacillota | *Bacillus*, *Clostridium*, *Staphylococcus*, *Streptococcus* | Mostly monoderm, low G+C; endospore formers in many lineages |
| Actinobacteria | Actinomycetota | *Streptomyces*, *Mycobacterium*, *Corynebacterium*, *Bifidobacterium* | High G+C; secondary metabolite producers |
| Bacteroidetes | Bacteroidota | *Bacteroides*, *Flavobacterium*, *Porphyromonas* | Gram-negative; polysaccharide degraders; abundant in the gut |
| Cyanobacteria | Cyanobacteriota | *Synechococcus*, *Prochlorococcus*, *Anabaena* | Oxygenic photosynthesis; plastid ancestors |
| Spirochaetes | Spirochaetota | *Treponema*, *Borrelia*, *Leptospira* | Helical cells with periplasmic flagella |
| Chlamydiae | Chlamydiota | *Chlamydia* | Obligate intracellular; biphasic life cycle |
| Planctomycetes | Planctomycetota | *Planctomyces*, *Gemmata*, anammox genera | Internal membrane compartmentalization; anaerobic ammonium oxidation |
| Verrucomicrobia | Verrucomicrobiota | *Akkermansia*, *Methylacidiphilum* | Environmental and gut-associated lineages |
| Deinococcus-Thermus | Deinococcota | *Deinococcus*, *Thermus* | Radiation resistance; thermophily |
| Chloroflexi | Chloroflexota | *Chloroflexus*, *Dehalococcoides* | Filamentous anoxygenic phototrophs; organohalide respirers |
| Epsilonproteobacteria | Campylobacterota | *Campylobacter*, *Helicobacter* | Host-associated and hydrothermal-vent lineages |
| Candidate Phyla Radiation (CPR) | Patescibacteria (GTDB) | Saccharibacteria and others | Small genomes; reduced metabolism; episymbiotic lifestyles; largely uncultured |

#### The Fate of "Proteobacteria" Classes

Historically, Proteobacteria comprised Alpha-, Beta-, Gamma-, Delta-, and Epsilonproteobacteria. Genomic phylogenies prompted major revisions:

- **Deltaproteobacteria** was polyphyletic and split into lineages such as Desulfobacterota (for example *Desulfovibrio*, *Geobacter*), Myxococcota (for example *Myxococcus*), and Bdellovibrionota (for example *Bdellovibrio*).
- **Epsilonproteobacteria** was reclassified as the phylum Campylobacterota.
- **Betaproteobacteria** is treated as a separate class in some systems but is placed within Gammaproteobacteria in others (including GTDB). This is a database-dependent difference.

#### Archaeal Lineages

| Lineage (current usage) | Legacy placement | Representative taxa | Notable features |
| --- | --- | --- | --- |
| Thermoproteota | Crenarchaeota | *Sulfolobus*, *Thermoproteus* | Many hyperthermophiles and acidophiles |
| Nitrososphaeria (class; Nitrososphaerota in some systems) | Thaumarchaeota | *Nitrosopumilus* | Ammonia-oxidizing archaea; abundant in oceans and soils |
| Methanobacteriota | Euryarchaeota (part) | *Methanobrevibacter*, *Methanococcus*, *Thermococcus* | Methanogens and hyperthermophilic heterotrophs |
| Halobacteriota | Euryarchaeota (part) | *Halobacterium*, *Haloferax*, *Methanosarcina* | Extreme halophiles and some methanogens |
| Thermoplasmatota | Euryarchaeota (part) | *Thermoplasma*, *Picrophilus* | Acidophiles; wall-less *Thermoplasma* |
| Asgardarchaeota | Candidate (Lokiarchaeota and relatives) | *Lokiarchaeum*, *Candidatus* Prometheoarchaeum | Encode eukaryotic signature proteins; phylogenetically related to the lineage that gave rise to eukaryotes |
| DPANN | Candidate superphylum | *Nanoarchaeum equitans* | Very small genomes; symbiotic or parasitic lifestyles |
| Korarchaeota | Candidate phylum | *Candidatus* Korarchaeum cryptofilum | Deeply branching thermophiles |

Archaeal nomenclature is particularly unsettled. The names Euryarchaeota, Crenarchaeota, and Thaumarchaeota appear in the literature alongside the newer names, so consult the database release in use.

#### Gram Stain and Phylogeny

The Gram reaction reflects cell envelope architecture, not ancestry:

- **Monoderm** (single membrane, thick peptidoglycan): typical Gram-positive cells.
- **Diderm** (inner membrane, thin peptidoglycan, outer membrane): typical Gram-negative cells.
- Exceptions exist: *Mycobacterium* has a mycolic acid-rich outer layer and is acid-fast; *Deinococcus* stains Gram-positive but has a diderm envelope; Negativicutes are Gram-negative members of Bacillota; *Mycoplasma* lacks a cell wall altogether.

### Distinguishing Bacteria from Archaea

| Feature | Bacteria | Archaea |
| --- | --- | --- |
| Membrane lipids | Ester-linked fatty acids on glycerol-3-phosphate | Ether-linked isoprenoid chains on glycerol-1-phosphate; some form tetraether monolayers |
| Cell wall | Peptidoglycan (muramic acid) in most | No muramic acid; pseudomurein in some methanogens; S-layers common |
| RNA polymerase | Single, simple core enzyme | Multi-subunit, eukaryote-like enzyme |
| Transcription initiation | Sigma factors | TBP and TFB homologues |
| Initiator tRNA | Formylmethionine | Methionine |
| Chromatin | Nucleoid-associated proteins | Histone homologues in many lineages |
| Replication origins | Typically one per chromosome | Often multiple |
| tRNA introns | Rare | Common |

### Infrasubspecific Designations

Ranks below subspecies are *not* governed by the ICNP, but they are essential in clinical and agricultural microbiology.

| Term | Basis | Example |
| --- | --- | --- |
| Serovar | Antigenic properties | *Salmonella enterica* subsp. *enterica* serovar Typhimurium (Kauffmann-White scheme; more than 2,500 serovars) |
| Biovar | Biochemical or physiological traits | *Vibrio cholerae* biovar El Tor |
| Pathovar | Host-specific pathogenicity | *Pseudomonas syringae* pv. *tomato* |
| Morphovar | Morphological variation | Used for variants differing in cell form |
| Phagovar | Phage susceptibility | Phage-typing of *Staphylococcus aureus* |
| Genomovar | Genomic grouping not separated as a species | Used within *Burkholderia cepacia* complex |

### Identification in Practice

#### Culture-Dependent and Culture-Independent Approaches

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Biochemical panels | API strips, VITEK cards | Inexpensive; established databases | Limited resolution; database-dependent |
| MALDI-TOF MS | Protein mass fingerprint matched to reference spectra | Fast, high throughput | Requires pure culture; limited discrimination in closely related species |
| 16S amplicon or full-length sequencing | PCR plus sequencing, classification by reference databases | Culture-independent; broad coverage | Genus-level resolution in many cases |
| Whole-genome sequencing (WGS) | ANI, dDDH, GTDB-Tk placement | Highest resolution | Requires high-quality assemblies and curated references |
| Metagenome-assembled genomes (MAGs) | Binning of metagenomic contigs | Access to uncultured lineages | Quality varies; chimeras and contamination possible |

For MAGs and single-amplified genomes, the MIMAG standard (Bowers et al., 2017) classifies "high-quality draft" genomes as > 90% complete and < 5% contaminated, with the 5S, 16S, and 23S rRNA genes and at least 18 tRNAs present. "Medium-quality draft" genomes are ≥ 50% complete and < 10% contaminated.

Community profiling pipelines now favor amplicon sequence variants (ASVs), which resolve single-nucleotide differences, over clustered operational taxonomic units (OTUs) at a fixed identity threshold.

#### Decision Workflow for an Unknown Isolate

```mermaid
flowchart TD
    A["Pure culture isolate"] --> B["16S rRNA gene sequencing"]
    B --> C{"Identity to closest type strain >= 98.65%?"}
    C -->|"No"| D["Likely distinct species; consider novel taxon"]
    C -->|"Yes"| E["Genome sequencing and ANI / dDDH"]
    D --> E
    E --> F{"ANI >= 95-96% and dDDH >= 70%?"}
    F -->|"Yes"| G["Assign to existing species"]
    F -->|"No"| H["Polyphasic characterization: phenotype and chemotaxonomy"]
    H --> I["Write protologue and deposit type strain in two collections"]
    I --> J["Valid publication in IJSEM or Validation List"]
```

#### Command-Line Pipeline

**Example**

```bash
# 1. Extract the 16S rRNA gene from a bacterial genome assembly
barrnap --kingdom bac --threads 8 isolate.fna > isolate_rrna.gff
bedtools getfasta -fi isolate.fna -bed isolate_rrna.gff -s -fo isolate_rrna.fa

# 2. Pairwise ANI against a type-strain genome
fastANI -q isolate.fna -r type_strain.fna -o ani_out.txt

# 3. Genome-based placement with GTDB-Tk
export GTDBTK_DATA_PATH=/path/to/gtdbtk_reference_data
gtdbtk classify_wf --genome_dir genomes/ --extension fna \
    --out_dir gtdbtk_out --cpus 8 --skip_ani_screen
```

Command-line flags, required reference databases, and output formats differ between tool versions. Consult the installed version's documentation before use.

**Output** (illustrative)

`ani_out.txt` (columns: query, reference, ANI, bidirectional fragment mappings, total query fragments):

```plaintext
isolate.fna	type_strain.fna	93.8412	1021	1480
```

GTDB-Tk summary classification string (illustrative; phylum naming depends on the GTDB release):

```plaintext
d__Bacteria;p__Pseudomonadota;c__Gammaproteobacteria;o__Enterobacterales;f__Enterobacteriaceae;g__Escherichia;s__Escherichia coli
```

#### Threshold Screening in Python

**Example**

```python
import math

def jukes_cantor(p):
    """Jukes-Cantor corrected distance for mismatch proportion p."""
    if not 0 <= p < 0.75:
        raise ValueError("p must be in [0, 0.75)")
    return -0.75 * math.log(1.0 - (4.0 / 3.0) * p)

def screen_pair(mismatches, aligned_sites, ani=None):
    p = mismatches / aligned_sites
    identity = (1.0 - p) * 100.0
    d = jukes_cantor(p)
    print(f"16S identity: {identity:.2f}%  JC distance: {d:.4f}")
    if identity < 98.65:
        print("Below 98.65%: likely a distinct species at the 16S level")
    else:
        print("At or above 98.65%: genome-level comparison required")
    if ani is not None:
        if ani >= 95.0:
            print("ANI >= 95%: same species likely")
        else:
            print("ANI < 95%: different species likely")

screen_pair(mismatches=20, aligned_sites=1450, ani=93.8)
```

**Output**

```plaintext
16S identity: 98.62%  JC distance: 0.0139
Below 98.65%: likely a distinct species at the 16S level
ANI < 95%: different species likely
```

### Worked Examples

**Example 1: 16S identity and Jukes-Cantor distance**

Two sequences are compared over 1,450 aligned positions with 20 mismatches.

$$p = \frac{20}{1450} = 0.01379, \quad \text{identity} = (1 - p) \times 100 = 98.62\%$$



$$d = -\frac{3}{4}\ln\left(1 - \frac{4}{3}(0.01379)\right) = -\frac{3}{4}\ln(0.98161) \approx 0.0139$$

Identity falls just below the 98.65% threshold, which supports (but does not prove) separate species status. Genome-level comparison is the next step.

**Example 2: POCP**

Genome 1 encodes 4,300 proteins and genome 2 encodes 3,900. The conserved protein counts are $C_1 = 2400$ and $C_2 = 2300$.

$$\text{POCP} = \frac{2400 + 2300}{4300 + 3900} \times 100\% = \frac{4700}{8200} \times 100\% \approx 57.3\%$$

The value exceeds the 50% guideline, consistent with the two genomes belonging to the same genus.

**Example 3: Genome G+C content**

A 5,000,000 bp genome contains 3,600,000 G and C bases:

$$\text{G+C mol\%} = \frac{3{,}600{,}000}{5{,}000{,}000} \times 100 = 72\%$$

A value of 72% falls in the range typical of high-G+C Actinomycetota such as *Streptomyces*.

**Example 4: Placing an isolate by polyphasic data**

| Observation | Interpretation |
| --- | --- |
| Gram-positive, aerobic, branching filaments with aerial hyphae | Actinomycete-like morphology |
| Genome G+C about 72% | High-G+C Gram-positive lineage |
| LL-diaminopimelic acid in peptidoglycan | Cell wall chemotype I |
| Major menaquinones MK-9(H₆) and MK-9(H₈) | Consistent with *Streptomyces* |
| 16S and genome phylogeny | Confirm placement in Actinomycetota; ANI against type strains resolves species |

### Contemporary Challenges and Controversies

- **Species boundaries and HGT**: Extensive gene flow blurs lineage boundaries. Genomic clusters often show an ANI gap near 95%, but exceptions occur in recombining populations.
- **Historical names retained for medical reasons**: *Shigella* is genomically nested within *Escherichia coli*, and *Bacillus anthracis*, *B. cereus*, and *B. thuringiensis* share ANI above 95%. Pathogenic phenotypes keep the separate names in clinical use.
- **Nomenclatural instability from reclassification**: Examples include *Clostridium difficile* → *Clostridioides difficile*, *Propionibacterium acnes* → *Cutibacterium acnes*, *Enterobacter aerogenes* → *Klebsiella aerogenes*, and the 2020 division of *Lactobacillus* into 25 genera (for example *Lacticaseibacillus*, *Lactiplantibacillus*, *Limosilactobacillus*).
- **Genus splitting proposals**: The proposed division of *Mycobacterium* into five genera (Gupta et al., 2018) remains debated, because clinicians favor continuity of names.
- **Culture bias**: Most prokaryotic diversity lacks cultured representatives. Some scaling-law estimates suggest an enormous global species richness [Speculation: such estimates are contested and depend on model assumptions].
- **Multiple parallel taxonomies**: LPSN, NCBI, GTDB, and SILVA differ in names, ranks, and placements. Reproducible work must cite the database and release.
- **Code coverage gaps**: Rules for uncultured taxa are handled differently under the ICNP (*Candidatus*) and SeqCode, and the community continues to debate harmonization.

### Databases and Tools

| Resource | Function |
| --- | --- |
| LPSN (List of Prokaryotic names with Standing in Nomenclature) | Authoritative record of validly published names |
| NCBI Taxonomy | Broad taxonomy used by sequence repositories |
| GTDB and GTDB-Tk | Genome-based taxonomy and classification software |
| SILVA, RDP, Greengenes2, EzBioCloud | Curated rRNA gene reference databases and classifiers |
| TYGS, GGDC | Whole-genome-based type strain comparison and dDDH |
| FastANI, pyani | ANI computation |
| CheckM / CheckM2 | Genome completeness and contamination estimation |
| PubMLST | MLST and MLSA schemes |
| BacDive | Phenotypic and strain-level data |
| DSMZ, ATCC, JCM, NCTC, CIP | Culture collections |
| *Bergey's Manual of Systematics of Archaea and Bacteria* | Reference descriptions of taxa |
| IJSEM | Journal of record for valid publication |

**Conclusion**

Prokaryotic taxonomy has evolved from morphology- and metabolism-based identification keys to a genome-centered discipline in which 16S rRNA gene phylogeny provides a first approximation and whole-genome metrics (ANI, dDDH, POCP, RED-normalized phylogenomic trees) provide the decisive evidence. A rigorous classification pairs genomic evidence with phenotypic and chemotaxonomic data, applies a clearly named nomenclatural framework, and records the database and version used. The unresolved tension between nomenclatural stability and phylogenetic accuracy is the central challenge of the field.

**Related Topics**

- 16S rRNA gene sequencing and amplicon bioinformatics (OTUs vs ASVs)
- Phylogenetic tree inference methods (distance, maximum likelihood, Bayesian)
- Horizontal gene transfer and pan-genome analysis
- Metagenomics and metagenome-assembled genome binning
- Candidate Phyla Radiation and DPANN biology
- Asgard archaea and the origin of eukaryotes
- Clinical microbiology identification workflows (MALDI-TOF, WGS)
- SeqCode and nomenclature of uncultivated taxa
- Cell envelope structure: Gram-positive, Gram-negative, and archaeal walls