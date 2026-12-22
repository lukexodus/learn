## Gene Families and Pseudogenes


### Definition and Overview

A **gene family** is a set of genes that descend from a common ancestral gene by duplication and have diverged in sequence, and often in function, while retaining recognizable similarity. Members are called **paralogs**. A **gene superfamily** groups families whose relationship is more ancient and sequence similarity is weaker, often detectable only through conserved domains or structure (e.g., the immunoglobulin superfamily, the protein kinase superfamily).

A **pseudogene** is a genomic sequence that resembles a functional gene (its **parent** or **ancestral gene**) but has lost its protein-coding capacity or normal expression through accumulated disabling mutations. Pseudogenes are the "dead" end of gene duplication, and they are a diagnostic record of gene family history.

Gene families and pseudogenes are two outcomes of one process. Duplication creates redundancy, and redundancy relaxes selection on one copy. The relaxed copy can acquire a new function, split the ancestral function with its partner, remain as an extra dosage copy, or be disabled and become a pseudogene.

**Key Points**

- Gene duplication is the principal source of new genes in eukaryotes. Gene families record the duplications that have been retained, and pseudogenes record those that have decayed.
- Duplicates arise by unequal crossing over, retrotransposition of mRNA, segmental duplication, and whole-genome duplication (WGD).
- After duplication, copies follow one of several fates: nonfunctionalization, neofunctionalization, subfunctionalization, dosage retention, or concerted homogenization.
- Pseudogenes are classified as **processed**, **unprocessed (duplicated)**, or **unitary**. A substantial minority are transcribed, and a few have well-supported regulatory roles.
- Genome-wide identification relies on homology search, domain models (profile HMMs), phylogenetic reconciliation, and synteny. Pseudogene calling relies on detecting disruptions such as premature stop codons and frameshifts relative to a parent gene.

### Terminology: Homology Relationships

| Term | Definition | Example |
| --- | --- | --- |
| **Homologs** | Genes sharing common ancestry (inferred from statistically significant similarity) | Human *HBB* and mouse *Hbb-b1* |
| **Orthologs** | Homologs separated by a **speciation** event | Human *HBB* and chimpanzee *HBB* |
| **Paralogs** | Homologs separated by a **duplication** event | Human *HBB* and *HBD* |
| **In-paralogs** | Paralogs arising by duplication after a given speciation event (lineage-specific) | Primate-specific expansions |
| **Out-paralogs** | Paralogs arising by duplication before a given speciation event | Alpha and beta globin genes in any mammal |
| **Ohnologs** | Paralogs derived from a whole-genome duplication (named for Susumu Ohno) | Hox clusters A, B, C, D in vertebrates |
| **Xenologs** | Homologs related by horizontal gene transfer | Bacterial genes acquired by eukaryotic hosts |
| **Pseudogene (ψ)** | Homologous sequence lacking function | *HBBP1* (β-globin pseudogene) |

Homology is a binary evolutionary statement (genes either share ancestry or do not). Percent identity is a measure of similarity, not of homology itself.

**Gene family versus superfamily versus clan**: in curated databases such as Pfam, a *family* is a group of related sequences described by a profile hidden Markov model, and a *clan* groups families with evidence of a common origin based on structure, function, or profile comparisons.

### Origins of Gene Families

```mermaid
flowchart TD
    A["Gene duplication mechanisms"] --> B["Small-scale duplication - SSD"]
    A --> C["Large-scale duplication"]
    B --> B1["Unequal crossing over - tandem copies"]
    B --> B2["Retroduplication - RNA intermediate, dispersed copies"]
    B --> B3["Segmental duplication - blocks of kb to Mb"]
    B --> B4["Replication slippage and break-induced replication"]
    C --> C1["Whole-genome duplication - autopolyploidy"]
    C --> C2["Allopolyploidy - hybridization plus genome doubling"]
    C --> C3["Chromosome duplication - aneuploidy fixation"]
    A --> D["Other sources of family members"]
    D --> D1["Horizontal gene transfer"]
    D --> D2["De novo gene birth from non-coding sequence"]
    D --> D3["Exon shuffling and domain recombination"]
```

#### Unequal Crossing Over

When homologous repeats (such as existing paralogs) misalign during meiosis, crossing over between non-corresponding copies yields one chromosome with an additional copy and one with a deletion. This produces **tandem arrays** and is the source of many clustered families (olfactory receptors, histones, globins). It is also the mechanism of many recurrent genomic disorders (see the disease section).

#### Retroduplication

mRNA is reverse-transcribed and inserted elsewhere in the genome. In mammals this is driven by the machinery of LINE-1 (L1), an autonomous retrotransposon whose ORF2 protein has reverse transcriptase and endonuclease activity. The resulting copy usually lacks introns and the original promoter, so it is typically a processed pseudogene. Occasionally the new copy lands near a suitable regulatory element and becomes a functional **retrogene** (e.g., *PGK2*, a testis-specific retrogene derived from the X-linked *PGK1*).

#### Segmental Duplication

Large (typically over 1 kb) duplicated blocks sharing greater than 90% identity are called segmental duplications or low-copy repeats. They are enriched in pericentromeric and subtelomeric regions and are a source of both new gene family members and genomic instability. The human lineage shows many recent segmental duplications containing genes (e.g., *NOTCH2NL*, *SRGAP2*, *ARHGAP11B*).

#### Whole-Genome Duplication

WGD duplicates every gene simultaneously. Documented or proposed events include:

- Two rounds early in the vertebrate lineage (the "2R" hypothesis), with ongoing debate about timing and details.
- A teleost-specific genome duplication (roughly 300 or more million years ago) and later salmonid duplications.
- A whole-genome duplication in the yeast lineage leading to *Saccharomyces cerevisiae* (roughly 100 million years ago; estimates vary).
- Repeated polyploidy in plants (e.g., multiple events in the *Arabidopsis* lineage, allohexaploid bread wheat).

After WGD, most duplicates are lost (**fractionation**). Retained ohnologs are biased toward dosage-sensitive genes, such as transcription factors, signaling components, and members of multiprotein complexes. This is explained by the **gene dosage balance hypothesis**: duplicating one member of a stoichiometric complex alone is deleterious, but duplicating all members together preserves balance.

#### De Novo Origination and Domain Shuffling

New family members can also arise from **exon shuffling** (recombination of domain-encoding exons into new multidomain proteins), from horizontal gene transfer, and by *de novo* origination from non-coding DNA. Domain-level evolution means that a gene may belong to one family by one domain and to another by a second domain.

### Fates of Duplicate Genes

```mermaid
flowchart TD
    A["Duplication produces two identical copies"] --> B["Functional redundancy - relaxed purifying selection on one copy"]
    B --> C["Nonfunctionalization - disabling mutation fixes"]
    C --> C1["Pseudogene"]
    C --> C2["Deletion - gene lost"]
    B --> D["Neofunctionalization - one copy gains a new function"]
    B --> E["Subfunctionalization - complementary loss of ancestral subfunctions"]
    A --> F["Dosage retention - extra product advantageous"]
    A --> G["Concerted evolution - gene conversion keeps copies identical"]
    D --> H["Retained paralogs with distinct roles"]
    E --> H
    F --> H
    G --> H
```

- **Nonfunctionalization (pseudogenization)**: the most common fate. One copy accumulates null mutations because the other copy maintains function.
- **Neofunctionalization**: one copy acquires a beneficial new function while the other retains the ancestral one. Example: duplication of an X-linked opsin gene in Old World primates produced separate long-wavelength (L, red-sensitive) and medium-wavelength (M, green-sensitive) opsin genes, supporting trichromatic color vision.
- **Subfunctionalization**: the **duplication–degeneration–complementation (DDC)** model proposes that each copy loses a different subset of the ancestral gene's regulatory or functional modules, so that both are required to supply the full ancestral repertoire. Example: many duplicated developmental regulators in teleost fishes show partitioned expression domains (e.g., zebrafish *engrailed* paralogs).
- **Dosage retention**: extra copies increase product supply, as in rRNA, histone, and tRNA genes, and salivary amylase (*AMY1*) copy number variation.
- **Concerted evolution**: unequal crossing over and gene conversion homogenize the sequences of repeated copies within a species, so paralogs within a species are often more similar to each other than to their orthologs in related species.

#### Quantitative Perspective on Loss

Under neutrality, null alleles accumulate at the null mutation rate. If $u$ is the per-gene per-generation rate of mutations that abolish function, the mean waiting time until a null allele fixes in one redundant copy is approximately:

$$E[T_{\text{null}}] \approx \frac{1}{u}\ \text{generations}$$

For an illustrative $u = 10^{-6}$ per generation, this is on the order of $10^{6}$ generations. This is a simplification, as it ignores the time needed for fixation, partial redundancy, and weak selection. Empirical analyses of duplicate gene age distributions have estimated a median duplicate half-life on the order of a few million years in several eukaryotes, with estimates depending on method and taxon.

**Key Points**

- Most duplicates are lost or pseudogenized, and only a minority are preserved.
- Selection can preserve both copies through dosage, neofunctionalization, or subfunctionalization.
- Whole-genome duplicates and tandem duplicates differ in functional bias. WGD duplicates are enriched for dosage-sensitive regulators, while tandem duplicates are enriched for stress response, immunity, and environmental interaction genes.

### Modes of Gene Family Evolution

| Feature | Concerted Evolution | Birth-and-Death Evolution |
| --- | --- | --- |
| Main force | Unequal crossing over, gene conversion | Duplication, divergence, selection, and loss |
| Within-species paralog similarity | High (homogenized) | Low to variable |
| Phylogeny | Paralogs cluster by species | Orthologs may cluster across species |
| Pseudogenes | Few, often eliminated by homogenization | Common |
| Typical families | rRNA genes, histone genes (partly), some satellite-like arrays | MHC, olfactory receptors, immunoglobulin V genes, NLR resistance genes |
| Selection | Maintains dosage and uniform product | Often diversifying or balancing |

The two modes are not mutually exclusive. Many families show intermediate patterns, with local gene conversion between adjacent copies embedded in a long-term birth-and-death process.

Gene conversion between a functional gene and an adjacent pseudogene can also transfer disabling mutations into the functional copy, which is a mechanism of disease (see the disease section).

### Major Gene Families and Superfamilies

Counts are approximate for the human genome and vary with annotation release and criteria.

| Family or Superfamily | Approx. Size (Human) | Organization | Notes |
| --- | --- | --- | --- |
| Olfactory receptors (GPCR class A subfamily) | ~400 intact, several hundred pseudogenes | Clusters on many chromosomes | Largest mammalian family. Birth-and-death evolution, with a high pseudogene fraction in humans relative to mouse |
| Protein kinases | ~518 | Dispersed | Eukaryotic protein kinase superfamily, subdivided into groups (e.g., TK, CMGC) |
| C2H2 zinc fingers | ~700 | Large clusters, especially on chr 19 | KRAB-containing subset rapidly expanded in tetrapods |
| Cytochrome P450 (CYP) | 57 functional, ~58 pseudogenes | Clusters and dispersed | Xenobiotic and sterol metabolism |
| Homeobox genes | ~250 (including Hox) | Hox in four clusters, others dispersed | Developmental patterning |
| Hox genes | 39 | Four clusters (HOXA, B, C, D) | Colinearity of order and expression |
| Nuclear receptors | 48 | Dispersed | Ligand-activated transcription factors |
| Globins | Alpha-like and beta-like clusters, plus myoglobin and others | Two clusters | Classic model of duplication and switching |
| Histones (replication-dependent) | ~70 | Clusters (major on chr 6p22) | Concerted and birth-and-death features |
| rRNA genes (45S) | Hundreds per diploid genome (variable) | Tandem arrays on acrocentric chromosomes | Concerted evolution |
| Immunoglobulin superfamily | Hundreds | Dispersed | Immune, adhesion, and signaling roles |
| MHC (HLA) genes | Region of ~3.6 Mb with ~200 genes | Single locus cluster, 6p21 | Extreme polymorphism, balancing selection |
| Solute carriers (SLC) | >400 | Dispersed | Transporters in 60+ families |

### Case Study: The Globin Gene Families

The vertebrate globins illustrate duplication, divergence, developmental regulation, and pseudogene formation in one system. An early duplication separated the lineage of myoglobin (a monomeric oxygen store) from the hemoglobin subunits. A later duplication, estimated at roughly 450–500 million years ago (estimates vary), separated alpha-like and beta-like genes, which are now on different chromosomes in mammals. Subsequent tandem duplications expanded each cluster.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="100%" role="img" aria-label="Human globin gene clusters">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Human Globin Gene Clusters (svg_diagram)</text>
<text x="60" y="56" font-family="sans-serif" font-size="13" fill="currentColor">Alpha-like cluster (chromosome 16, selected genes)</text>
<rect x="60" y="66" width="80" height="44" rx="4" fill="#cfe2f3" stroke="currentColor" />
<text x="100" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBZ</text>
<text x="100" y="101" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">zeta</text>
<rect x="150" y="66" width="80" height="44" rx="4" fill="#eeeeee" stroke="currentColor" stroke-dasharray="5,3" />
<text x="190" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBZP1</text>
<text x="190" y="101" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">psi-zeta</text>
<rect x="240" y="66" width="80" height="44" rx="4" fill="#eeeeee" stroke="currentColor" stroke-dasharray="5,3" />
<text x="280" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBAP1</text>
<text x="280" y="101" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">psi-alpha1</text>
<rect x="330" y="66" width="80" height="44" rx="4" fill="#cfe2f3" stroke="currentColor" />
<text x="370" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBA2</text>
<text x="370" y="101" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">alpha-2</text>
<rect x="420" y="66" width="80" height="44" rx="4" fill="#cfe2f3" stroke="currentColor" />
<text x="460" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBA1</text>
<text x="460" y="101" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">alpha-1</text>
<rect x="510" y="66" width="80" height="44" rx="4" fill="#cfe2f3" stroke="currentColor" />
<text x="550" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBQ1</text>
<text x="550" y="101" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">theta-1</text>
<text x="100" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">embryonic</text>
<text x="415" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">fetal and adult (alpha-2, alpha-1)</text>
<text x="60" y="166" font-family="sans-serif" font-size="13" fill="currentColor">Beta-like cluster (chromosome 11)</text>
<rect x="60" y="176" width="80" height="44" rx="4" fill="#fce5cd" stroke="currentColor" />
<text x="100" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">LCR</text>
<text x="100" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">enhancers</text>
<rect x="150" y="176" width="80" height="44" rx="4" fill="#d9ead3" stroke="currentColor" />
<text x="190" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBE1</text>
<text x="190" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">epsilon</text>
<rect x="240" y="176" width="80" height="44" rx="4" fill="#d9ead3" stroke="currentColor" />
<text x="280" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBG2</text>
<text x="280" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">G-gamma</text>
<rect x="330" y="176" width="80" height="44" rx="4" fill="#d9ead3" stroke="currentColor" />
<text x="370" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBG1</text>
<text x="370" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">A-gamma</text>
<rect x="420" y="176" width="80" height="44" rx="4" fill="#eeeeee" stroke="currentColor" stroke-dasharray="5,3" />
<text x="460" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBBP1</text>
<text x="460" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">psi-beta</text>
<rect x="510" y="176" width="80" height="44" rx="4" fill="#d9ead3" stroke="currentColor" />
<text x="550" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBD</text>
<text x="550" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">delta</text>
<rect x="600" y="176" width="80" height="44" rx="4" fill="#d9ead3" stroke="currentColor" />
<text x="640" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HBB</text>
<text x="640" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">beta</text>
<text x="190" y="236" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">embryonic</text>
<text x="325" y="236" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">fetal</text>
<text x="595" y="236" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">adult</text>
<line x1="60" y1="256" x2="700" y2="256" stroke="currentColor" stroke-width="2" marker-end="url(#gfArrow)" />
<text x="380" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">5' to 3' gene order (genes in each cluster share one orientation)</text>
<rect x="60" y="292" width="22" height="14" rx="2" fill="#cfe2f3" stroke="currentColor" />
<text x="90" y="303" font-family="sans-serif" font-size="11" fill="currentColor">functional gene</text>
<rect x="210" y="292" width="22" height="14" rx="2" fill="#eeeeee" stroke="currentColor" stroke-dasharray="4,2" />
<text x="240" y="303" font-family="sans-serif" font-size="11" fill="currentColor">pseudogene</text>
<rect x="340" y="292" width="22" height="14" rx="2" fill="#fce5cd" stroke="currentColor" />
<text x="370" y="303" font-family="sans-serif" font-size="11" fill="currentColor">locus control region</text>
</svg>

The diagram omits some alpha-cluster members (e.g., *HBM*) for clarity, and the box sizes do not represent physical distances (the clusters span tens of kilobases).

Features illustrated:

- **Developmental switching**: the order of genes along the cluster broadly parallels their order of expression during development (embryonic ε and ζ, fetal γ, adult β and δ). Fetal hemoglobin (HbF) is α₂γ₂, adult hemoglobin A (HbA) is α₂β₂, and the minor adult hemoglobin A₂ is α₂δ₂.
- **Locus control region (LCR)**: a set of DNase I hypersensitive enhancer elements upstream of the beta-like genes that coordinates high-level erythroid expression.
- **Pseudogenes within the cluster**: *HBBP1*, *HBZP1*, and *HBAP1* are non-functional duplicates retained in the clusters.
- **Near-identical paralogs**: *HBA1* and *HBA2* encode identical α-globin proteins, and their sequences are kept similar by gene conversion and unequal crossing over.
- **Disease from recombination**: misalignment between *HBA2* and *HBA1* during meiosis produces the common deletions that cause α-thalassemia (e.g., the −α³·⁷ and −α⁴·² deletions). Crossing over between *HBD* and *HBB* produces **hemoglobin Lepore** (a δβ fusion gene), and the reciprocal product is called anti-Lepore.

### Case Study: Hox Clusters

Hox genes encode homeodomain transcription factors that specify positional identity along the anterior–posterior axis. Mammals have 39 Hox genes arranged in four clusters (HOXA on chromosome 7, HOXB on 17, HOXC on 12, HOXD on 2) belonging to 13 paralog groups. Features:

- **Spatial and temporal colinearity**: gene order along the chromosome corresponds to the order of expression domains along the body axis and, in many cases, to the timing of activation.
- **Duplication history**: the amphioxus, a close invertebrate chordate relative of vertebrates, has a single cluster, consistent with expansion to four clusters through vertebrate genome duplications. Teleost fishes have additional clusters from their own genome duplication, with subsequent gene loss.
- **Retention**: Hox clusters were retained in intact form after WGD, consistent with constraints from shared long-range regulatory landscapes and dosage sensitivity.

### Case Study: Olfactory Receptor Family

Olfactory receptors (ORs) form the largest gene family in mammalian genomes and arose by repeated tandem duplication and dispersal.

- Humans have roughly 400 intact OR genes, and the human genome carries several hundred OR pseudogenes (estimates vary by criteria). Mice have more than 1,000 intact OR genes, with a lower proportion of pseudogenes.
- Species differ in OR repertoire in ways that track ecology and sensory reliance, which is consistent with a birth-and-death mode of evolution under changing selective pressures.
- Each olfactory sensory neuron typically expresses a single OR allele, which is a regulatory feature shared across the family.

### Case Study: Immune Gene Families

- **MHC (HLA in humans)**: class I and class II genes arose by duplication and are among the most polymorphic genes known. Balancing selection maintains allelic diversity, and **trans-species polymorphism** (alleles older than species splits) is observed. The region contains many pseudogenes alongside functional genes.
- **Immunoglobulin and T-cell receptor loci**: arrays of V, D, and J gene segments, including many pseudogenes, are somatically recombined to generate receptor diversity.
- **Chicken immunoglobulin genes**: a single functional V segment is rearranged, and upstream **V pseudogenes** act as donors of sequence through templated gene conversion to diversify the rearranged gene. This is a well-documented case of pseudogenes serving a function as sequence donors.
- **Plant NLR (NBS-LRR) resistance genes**: large, rapidly evolving families expanded by tandem duplication, with extensive presence/absence variation among individuals.

### Copy Number Variation and Disease

Duplicated sequences promote **non-allelic homologous recombination (NAHR)**, producing deletions, duplications, and gene conversion events. Examples:

| Locus | Mechanism | Outcome |
| --- | --- | --- |
| *OPN1LW* and *OPN1MW* (X-linked opsin array) | Unequal crossing over, intergenic recombination | Red–green color vision deficiency |
| *PMP22* (chromosome 17p12) | NAHR between flanking repeats | Duplication gives Charcot–Marie–Tooth type 1A, and reciprocal deletion gives hereditary neuropathy with pressure palsies |
| *SMN1* and *SMN2* | Recent segmental duplication, near-identical paralogs differing by a splicing-relevant nucleotide in exon 7 | Loss of *SMN1* causes spinal muscular atrophy, and *SMN2* copy number modifies severity |
| *CYP21A2* and *CYP21A1P* | Gene conversion or deletion between functional gene and adjacent pseudogene | Congenital adrenal hyperplasia (21-hydroxylase deficiency) |
| *GBA* and *GBAP1* | Recombination or conversion between gene and pseudogene | Gaucher disease alleles |
| 7q11.23 low-copy repeats | NAHR | Williams–Beuren syndrome deletion |
| *CYP2D6* | Deletions, duplications, and hybrids with pseudogene *CYP2D7* | Variable drug metabolism (pharmacogenetics) |
| *NOTCH2NL* (chromosome 1q) | Human-specific duplication and recombination | Implicated in cortical neurogenesis. 1q21.1 copy number variants are associated with variable neurodevelopmental phenotypes |
| *AMY1* | Tandem copy number variation | Copy number reported to correlate with salivary amylase level and, in some studies, with starch intake [Inference: a causal adaptive link remains debated] |

Copy number variation in families is also relevant in oncology (gene amplification as an oncogenic mechanism) and in pharmacology (dosage of drug-metabolizing enzymes).

### Pseudogenes

#### Classification

```mermaid
flowchart TD
    A["Functional parent gene"] --> B["mRNA reverse-transcribed and inserted - retrotransposition"]
    B --> C["Processed pseudogene - intronless, poly-A, target site duplications"]
    A --> D["DNA-level duplication - segmental or tandem"]
    D --> E["Duplicate accumulates disabling mutations"]
    E --> F["Unprocessed pseudogene - introns and flanks retained"]
    A --> G["Sole copy loses function while paralogs are absent"]
    G --> H["Unitary pseudogene"]
    C --> I["Possible secondary roles"]
    F --> I
    H --> I
    I --> I1["Competing endogenous RNA"]
    I --> I2["Small RNA precursor"]
    I --> I3["Gene conversion donor"]
    I --> I4["Regulatory element"]
```

| Feature | Processed | Unprocessed (Duplicated) | Unitary |
| --- | --- | --- | --- |
| Origin | Retrotransposition of mRNA | DNA duplication | Loss of function in a single-copy gene |
| Introns | Absent | Present (may be mutated) | Present |
| Original promoter | Usually absent | Present, but may degrade | Present |
| Poly(A) tail | Present (often degraded) | Absent | Absent |
| Target site duplications | Present (flanking direct repeats) | Absent | Absent |
| Genomic location | Often dispersed, far from parent | Usually near parent (tandem) or in segmental duplicate | Same locus as the ancestral gene |
| Functional paralog in same genome | Parent gene | Parent gene | None (ortholog is functional in other species) |
| Typical number in human | Majority of annotated pseudogenes | Minority | Few (dozens to hundreds, depending on definition) |

Recent GENCODE releases annotate roughly 14,000–15,000 pseudogene loci in the human genome, with processed pseudogenes forming the majority. Counts differ across releases and annotation pipelines.

Additional categories used in annotation include **polymorphic pseudogenes** (functional in some individuals and disrupted in others), **transcribed pseudogenes** (with evidence of RNA production), and **translated** or **readthrough** cases.

#### Hallmarks of Pseudogenization

Pseudogenes are recognized by relative comparison to an intact parent or ortholog:

- Premature stop codons (nonsense mutations)
- Frameshifts from insertions or deletions not divisible by three
- Loss of the start codon or splice site mutations
- Truncation, partial deletion, or loss of essential exons
- Loss of promoter or regulatory function
- **Relaxed selection**: the ratio of nonsynonymous to synonymous substitution rates approaches 1 (see the quantitative section)

#### Unitary Pseudogenes: Examples of Lineage-Specific Loss

- ***GULO*** (L-gulonolactone oxidase): the last enzyme of vitamin C biosynthesis, inactivated in the ancestor of haplorhine primates (including humans), which therefore require dietary vitamin C. Guinea pigs and some bats lost it independently.
- ***UOX*** (urate oxidase, uricase): inactivated in the hominoid (ape) lineage, which contributes to higher serum urate levels in humans than in most other mammals.
- ***CMAH***: inactivation in the human lineage eliminated production of the sialic acid N-glycolylneuraminic acid (Neu5Gc).
- ***MYH16***: a myosin heavy chain gene expressed in jaw muscle in other primates, disrupted in the human lineage. A proposed link to reduced masticatory muscle and changes in skull form is debated, as is the date of inactivation [Inference].
- ***CASP12***: in most humans the allele is truncated, but a full-length allele is present at appreciable frequency in some African populations, so it is a **polymorphic pseudogene**.
- **Olfactory and vomeronasal receptors**: many OR and VR genes are pseudogenized in humans and in other primates with reduced reliance on smell, and vomeronasal signaling genes are disrupted in humans.
- **Bacterial reductive evolution**: *Mycobacterium leprae* has approximately 1,600 protein-coding genes alongside more than 1,100 pseudogenes, reflecting extensive genome decay in an obligate intracellular pathogen with a highly specialized niche.

#### Functional Roles of Pseudogenes

Although most pseudogenes are evolutionarily neutral relics, a minority have documented functions. A substantial minority show evidence of transcription (estimates vary with tissue and method), but transcription alone does not demonstrate function.

- **Competing endogenous RNA (ceRNA)**: the *PTENP1* pseudogene transcript has been proposed to sequester microRNAs that otherwise repress its parent gene *PTEN*, thereby raising PTEN levels. The generality of the ceRNA model is debated [Unverified for most pseudogenes].
- **Small RNA precursors**: in mouse oocytes, some pseudogene transcripts form double-stranded RNA with the parent mRNA and give rise to endogenous siRNAs that regulate the parent gene.
- **Gene conversion donors**: chicken immunoglobulin V pseudogenes (see above) and some surface antigen gene families in parasites (e.g., trypanosome VSG pseudogenes recombining into the active expression site) use pseudogenes as donor sequences for diversification.
- **Origins of new functional elements**: the long non-coding RNA *Xist*, which mediates X-chromosome inactivation in eutherian mammals, evolved from the pseudogenization of a protein-coding gene (*Lnx3*) combined with insertion of mobile element sequences.
- **Regulatory sequences**: pseudogene regions can contribute enhancer or insulator activity or serve as binding sites for regulators.
- **Reactivation and retrogenes**: a processed copy may acquire a promoter and become an expressed **retrogene**, sometimes with tissue-specific roles (e.g., testis expression of retrogenes derived from X-linked genes).

**Key Points**

- Not every pseudogene is non-functional, and not every functional element in a pseudogene region is a pseudogene function. Evidence of transcription should be distinguished from evidence of biological role.
- Pseudogenes are useful as markers of neutral evolution, because their substitution patterns approximate the neutral mutation process in a local genomic context.

### Quantitative Analysis

#### Selection Tests: $d_N/d_S$

The ratio of nonsynonymous substitutions per nonsynonymous site ($d_N$) to synonymous substitutions per synonymous site ($d_S$) is:

$$\omega = \frac{d_N}{d_S}$$

| $\omega$ | Interpretation |
| --- | --- |
| $\omega < 1$ | Purifying (negative) selection, typical of conserved functional genes |
| $\omega \approx 1$ | Neutral evolution, expected after loss of function (e.g., pseudogenes) |
| $\omega > 1$ | Positive (diversifying) selection, seen in some immune genes and host-pathogen interfaces |

After duplication, an asymmetric rise of $\omega$ on one branch of a gene tree suggests relaxed constraint or neofunctionalization on that branch. Tools such as the codeml program in the PAML package implement branch and site models, and their results depend on alignment quality, saturation of synonymous sites, and model assumptions.

For a pseudogene, the $\omega$ calculation applies only to the portion of its history after the disabling mutation. Before that mutation the copy was under selection, so a whole-sequence estimate is an average of the two regimes.

#### Dating a Duplication or Pseudogene

Using divergence at synonymous sites ($K_s$) between two paralogs or between a pseudogene and its parent as an approximation of neutral divergence, and a neutral substitution rate $r$ per site per year per lineage:

$$T = \frac{K_s}{2r}$$

**Example**

For $K_s = 0.10$ substitutions per synonymous site and an illustrative rate $r = 1.0\times10^{-9}$ per site per year:

$$T = \frac{0.10}{2\,(1.0\times10^{-9})} = 5.0\times10^{7}\ \text{years}$$

This estimate is about 50 million years. It assumes a constant clock, correction for multiple substitutions, no gene conversion, and a reliable rate for the lineage. Gene conversion between paralogs lowers the apparent divergence and biases ages downward, and rates differ between lineages.

#### Birth–Death Models of Family Size

Gene family size change across a species tree is commonly modeled as a **birth–death process** with duplication rate $\lambda$ and loss rate $\mu$ per gene per unit time. For a family starting with $n_0$ copies, the expected size at time $t$ in the linear birth–death model is:

$$E[n(t)] = n_0\, e^{(\lambda-\mu)t}$$

The probability that a lineage starting with a single gene has no surviving descendants at time $t$ (for $\lambda \neq \mu$) is:

$$p_0(t) = \frac{\mu\left(e^{(\lambda-\mu)t}-1\right)}{\lambda\, e^{(\lambda-\mu)t}-\mu}$$

For $\lambda=\mu$ this reduces to $p_0(t)=\lambda t/(1+\lambda t)$. Software such as CAFE fits $\lambda$ and $\mu$ (sometimes with rate categories) to gene counts across a phylogeny and tests for families with unusually rapid expansion or contraction.

```python
import math

def birth_death_summary(lam: float, mu: float, t: float, n0: int = 1):
    """Expected family size and extinction probability under a linear birth-death model.

    lam, mu : duplication and loss rates per gene per unit time
    t       : elapsed time (same unit as the rates)
    n0      : initial number of gene copies
    """
    x = (lam - mu) * t
    expected = n0 * math.exp(x)
    if math.isclose(lam, mu):
        p_single = lam * t / (1 + lam * t)
    else:
        p_single = mu * (math.exp(x) - 1) / (lam * math.exp(x) - mu)
    return expected, p_single ** n0   # independent lineages go extinct independently

# Illustrative rates per gene per million years, t = 100 million years
e, p0 = birth_death_summary(lam=0.010, mu=0.012, t=100)
print(f"E[n(t)] = {e:.4f}, P(extinct) = {p0:.4f}")
```

**Output**

```text
E[n(t)] = 0.8187, P(extinct) = 0.5705
```

The rates are illustrative and are not estimates for any real family. Real rates differ among families, lineages, and genomic contexts.

#### Detecting Disabling Mutations in a Candidate Pseudogene

```python
STOPS = {"TAA", "TAG", "TGA"}

def disabling_mutations(cds: str) -> dict:
    """Scan a candidate coding sequence for simple disabling features.

    Reports start codon status, length modulo 3 (a nonzero value implies a net
    frameshift), and positions of in-frame premature stop codons.
    """
    cds = cds.upper().replace("\n", "")
    codons = [cds[i:i + 3] for i in range(0, len(cds) - len(cds) % 3, 3)]
    premature = [i + 1 for i, c in enumerate(codons)
                 if c in STOPS and i < len(codons) - 1]
    return {
        "start_ok": cds.startswith("ATG"),
        "length_mod3": len(cds) % 3,
        "premature_stops": premature,
    }

tests = {
    "premature_stop": "ATGGCTTGAAAACCCGGGTAA",
    "frameshift":     "ATGGCTAAAACCCGTAA",
}
for name, seq in tests.items():
    print(name, disabling_mutations(seq))
```

**Output**

```text
premature_stop {'start_ok': True, 'length_mod3': 0, 'premature_stops': [3]}
frameshift {'start_ok': True, 'length_mod3': 2, 'premature_stops': []}
```

This simplified scan does not align the candidate to its parent, so it cannot recognize compensating indels, splice site disruptions, or truncations. Real pseudogene calling compares an alignment of the candidate to a functional parent or ortholog.

### Identification and Annotation

#### Identifying Gene Families

1. **Homology search**: BLAST or DIAMOND against known proteins, with an e-value threshold.
2. **Profile HMMs**: HMMER searches with curated models from Pfam (now maintained within InterPro), PANTHER, or TIGRFAMs. Pfam provides gathering thresholds (GA) that standardize inclusion.
3. **Orthology and orthogroup inference**: OrthoFinder, OrthoMCL, eggNOG, Ensembl Compara, and TreeFam cluster genes into orthogroups, and some provide gene trees and duplication events.
4. **Phylogenetic reconciliation**: comparing a gene tree with the species tree to infer duplications and losses (e.g., NOTUNG, GeneRax).
5. **Synteny analysis**: conserved gene order, using tools such as MCScanX or SynMap, distinguishes WGD-derived and tandem duplicates from dispersed copies.
6. **Family size evolution**: CAFE fits birth–death models to counts across a species tree.

```bash
# 1. Domain-based identification of a family (cytochrome P450 domain, Pfam PF00067)
hmmsearch --cpu 8 --cut_ga --domtblout p450.domtbl PF00067.hmm proteome.fa > /dev/null

# 2. Orthogroup inference across several proteomes (one FASTA per species in proteomes/)
orthofinder -f proteomes/ -t 16 -a 8 -M msa

# 3. Gene family size evolution (counts table plus ultrametric species tree)
cafe5 -i gene_families.tsv -t species_tree_ultrametric.nwk -o cafe_out -k 3
```

Options, defaults, and input requirements differ among software versions, so consult the documentation of the installed release.

#### Identifying Pseudogenes

```mermaid
flowchart LR
    A["Parent protein set"] --> B["tblastn against genome, masking known genes"]
    B --> C["Cluster and chain hits into candidate loci"]
    C --> D["Realign candidate to parent with frameshift-aware aligner"]
    D --> E["Detect stops, frameshifts, truncations"]
    E --> F{"Introns present?"}
    F -->|"No, poly-A and TSDs"| G["Processed pseudogene"]
    F -->|"Yes, near parent or in duplicate"| H["Unprocessed pseudogene"]
    F -->|"Yes, no functional paralog"| I["Candidate unitary pseudogene"]
    G --> J["Check transcription and conservation"]
    H --> J
    I --> J
```

```bash
# Candidate discovery by translated search of parent proteins against the genome
makeblastdb -in genome.fa -dbtype nucl
tblastn -query parent_proteins.fa -db genome.fa -evalue 1e-5 \
        -outfmt 6 -out candidate_hits.tsv
```

Dedicated pipelines include **PseudoPipe**, **RetroFinder**, and the manual annotation process of the GENCODE consortium (HAVANA), which classifies loci into biotypes such as `processed_pseudogene`, `unprocessed_pseudogene`, `transcribed_processed_pseudogene`, `unitary_pseudogene`, and `polymorphic_pseudogene`. Automated calls have error rates in both directions. Genes with real frameshifts due to sequencing or assembly errors can be misclassified as pseudogenes, and recently pseudogenized or tissue-restricted genes can be missed.

**Key Points**

- Genome assembly quality matters: collapsed or fragmented repeats can hide family members or create artifactual pseudogenes.
- Long-read assemblies resolve tandem arrays and segmental duplications much better than short-read assemblies.
- Because paralogs are similar, short reads often map ambiguously. Expression analyses of families therefore need careful handling of multi-mapping reads.

### Experimental Approaches

- **Southern blotting, qPCR, and digital PCR**: estimate gene copy number.
- **Array CGH and read-depth analysis**: detect copy number variation in families.
- **Paralog-specific PCR and long-read sequencing**: distinguish near-identical copies such as *SMN1* and *SMN2*.
- **RNA-seq and RT-PCR**: test whether a pseudogene is transcribed. Reads that map equally well to parent and pseudogene require allele- or paralog-specific analysis.
- **Functional tests**: knockdown (RNAi, CRISPR interference), knockout, and rescue experiments test claimed regulatory functions of pseudogene transcripts, with appropriate controls for off-target effects on the highly similar parent gene.
- **Ancestral sequence reconstruction**: infers ancestral proteins for biochemical comparison with extant paralogs to detect neofunctionalization.
- **Comparative genomics**: orthologous loci across species can reveal when a gene was lost or became a pseudogene, and whether loss tracks an ecological change.

### Common Misconceptions

- Pseudogenes are not all "junk" and not all functional. Most are neutrally evolving relics, but some have well-supported regulatory roles.
- Paralogs are not necessarily functionally redundant over long periods. Retained paralogs typically show divergence in expression, interaction partners, or biochemical properties.
- High sequence identity between genes does not by itself prove recent duplication, because concerted evolution by gene conversion can keep ancient paralogs similar.
- Ortholog does not mean identical function. Orthologs frequently diverge, and paralogs can substitute in function.
- A processed pseudogene does not necessarily retain the full parent sequence. Many are 5′ truncated, and a retrogene insertion can become expressed under a nearby promoter.
- Gene loss is not necessarily maladaptive. Some losses are neutral and some may be adaptive, as in cases of specialization or changed diet.

**Conclusion**

Gene families arise through repeated duplication of ancestral genes by unequal crossing over, retroduplication, segmental duplication, and whole-genome duplication. Duplicate genes then diverge, with most copies decaying into pseudogenes or being lost, while a minority are preserved by dosage effects, neofunctionalization, or subfunctionalization. Concerted evolution and birth-and-death evolution describe two contrasting modes of family dynamics. Pseudogenes (processed, unprocessed, and unitary) record gene loss and relaxed selection, and a subset participates in regulation or sequence diversification. Gene families and pseudogenes are important in human disease through recurrent rearrangements and gene conversion, and they are studied using homology search, profile models, phylogenetic reconciliation, synteny, selection tests, and birth–death models.

**Related Topics**

- Whole-genome duplication, polyploidy, and fractionation
- Gene dosage balance hypothesis and dosage sensitivity
- Non-allelic homologous recombination and genomic disorders
- Concerted evolution, gene conversion, and unequal crossing over
- Birth-and-death evolution and balancing selection in immune genes
- Hox genes and developmental gene regulation
- Olfactory receptor evolution and sensory ecology
- Segmental duplications and human-specific genes
- Retroduplication, retrogenes, and LINE-1 activity
- Competing endogenous RNA and pseudogene-derived non-coding RNAs
- Selection tests ($d_N/d_S$) and codeml branch-site models
- Gene tree–species tree reconciliation
- Orthology inference and synteny-based analysis
- Copy number variation in population genomics and pharmacogenetics
- Reductive genome evolution and pseudogenes in bacterial pathogens