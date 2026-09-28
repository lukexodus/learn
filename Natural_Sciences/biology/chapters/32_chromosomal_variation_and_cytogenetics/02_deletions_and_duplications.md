## Deletions and Duplications

### Overview

Deletions and duplications are structural chromosomal abnormalities involving the loss or gain of a chromosomal segment, respectively. Collectively classified as **copy number variants (CNVs)** when referring to submicroscopic changes, these rearrangements alter gene dosage and can disrupt gene function directly (by removing or duplicating coding sequence) or indirectly (through position effects on nearby regulatory elements).

### Key Points

- A **deletion** results in the loss of genetic material from a chromosome; a **duplication** results in an extra copy of a chromosomal segment.
- Both are forms of **unbalanced structural rearrangements** — they change the total amount of genetic material, unlike balanced rearrangements (e.g., reciprocal translocations, inversions).
- Phenotypic severity generally correlates with the **size of the affected region** and the **dosage sensitivity** of genes contained within it.
- Arise through mechanisms including unequal crossing over, non-allelic homologous recombination (NAHR), and errors during DNA replication/repair.
- Detected via karyotyping (large deletions/duplications), FISH, chromosomal microarray (CMA), or sequencing-based methods (smaller/submicroscopic variants).

### Mechanisms of Formation

**Unequal Crossing Over**

When homologous chromosomes misalign during meiotic prophase I — often due to repetitive sequences (e.g., segmental duplications) at non-corresponding positions — crossing over produces one chromosome with a duplication and its reciprocal partner with a deletion.

```mermaid
flowchart TD
    A["Homologous Chromosomes Misalign<br/>(repetitive/segmental duplication sequences)"] --> B["Crossover Occurs at Misaligned Position"]
    B --> C["Chromosome 1: Duplication<br/>(gained segment)"]
    B --> D["Chromosome 2: Deletion<br/>(lost segment)"]
    C --> E["Passed to Gametes"]
    D --> E
```

**Non-Allelic Homologous Recombination (NAHR)**

A specific mechanism where recombination occurs between similar but non-allelic repeated sequences (low-copy repeats/segmental duplications) flanking a genomic region, producing recurrent deletions or duplications at characteristic genomic "hotspots." This mechanism underlies many recurrent microdeletion/microduplication syndromes.

**Other Mechanisms**

- **Replication-based mechanisms:** Fork stalling and template switching (FoSTeS) or microhomology-mediated break-induced replication (MMBIR) can generate non-recurrent CNVs.
- **DNA repair errors:** Non-homologous end joining (NHEJ) of double-strand breaks can produce deletions when broken ends are directly rejoined with loss of intervening sequence.
- **Ionizing radiation or mutagen exposure:** Can induce chromosome breakage leading to deletions.

### Deletions

**Types of Deletions**

| Type | Description |
| --- | --- |
| Terminal deletion | Loss of the end (telomeric) portion of a chromosome arm |
| Interstitial deletion | Loss of an internal segment, with the flanking regions rejoining |
| Microdeletion | Submicroscopic deletion, typically <5 Mb, requiring FISH/microarray for detection |

**Consequences of Deletions**

- **Haploinsufficiency:** When a single functional copy of a gene is insufficient to maintain normal function, deletion of one copy produces an abnormal phenotype even though the homologous chromosome retains a normal allele.
- **Unmasking of recessive alleles (pseudodominance):** If a deletion removes the wild-type allele on one homolog, a recessive allele on the other homolog is expressed phenotypically despite being present in only one copy.
- **Cri-du-chat syndrome:** Caused by a deletion of the short arm of chromosome 5 (46,XX/XY,del(5p)), producing intellectual disability, a distinctive high-pitched cat-like cry in infancy, and characteristic facial features.
- **Williams syndrome:** Microdeletion at 7q11.23, encompassing the elastin gene, producing cardiovascular abnormalities, distinctive facial features, and a characteristic cognitive/behavioral profile.

**Deletion Mapping**

Deletions can be used experimentally to map genes: if a recessive mutation's phenotype is unmasked (becomes visible) in an individual heterozygous for both the mutation and a deletion, the deleted region must contain the corresponding wild-type gene — localizing the gene without requiring recombination data.

### Duplications

**Types and Consequences**

- **Tandem duplication:** Duplicated segment lies immediately adjacent to the original, in the same orientation.
- **Non-tandem (dispersed) duplication:** Duplicated copy inserted elsewhere in the genome, potentially on a different chromosome.
- **Gene dosage effects:** An extra copy of a dosage-sensitive gene can disrupt normal stoichiometric balance among gene products (particularly relevant for genes encoding subunits of multi-protein complexes).
- **Charcot-Marie-Tooth disease type 1A:** Caused by a duplication of the *PMP22* gene region on chromosome 17, producing a peripheral neuropathy — the reciprocal deletion of this same region causes a distinct, generally milder neuropathy (hereditary neuropathy with liability to pressure palsies, HNPP), illustrating the reciprocal deletion/duplication relationship generated by NAHR at the same genomic hotspot.
- **Evolutionary significance:** Gene duplication is considered a major mechanism for the evolution of new gene functions, as one copy can retain the original function while the duplicate is free to accumulate mutations (potentially leading to neofunctionalization or subfunctionalization). [Inference — models of duplicate gene fate (neo-/subfunctionalization/pseudogenization) are well-supported theoretical frameworks in evolutionary genetics]

### Comparative Diagram: Deletion vs. Duplication (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="20" text-anchor="middle" font-size="15" font-weight="bold">Deletion vs. Duplication (svg_diagram)</text>

<text x="150" y="50" text-anchor="middle" font-size="13" font-weight="bold">Normal Chromosome</text>

<rect x="60" y="60" width="180" height="20" fill="`#88aacc`" stroke="black" />

<text x="80" y="74" font-size="10">A</text><text x="115" y="74" font-size="10">B</text><text x="150" y="74" font-size="10">C</text><text x="185" y="74" font-size="10">D</text><text x="215" y="74" font-size="10">E</text>

<text x="150" y="130" text-anchor="middle" font-size="13" font-weight="bold">Deletion (loss of C)</text>

<rect x="60" y="140" width="35" height="20" fill="`#88aacc`" stroke="black" />

<rect x="95" y="140" width="35" height="20" fill="`#88aacc`" stroke="black" />

<rect x="130" y="140" width="70" height="20" fill="`#88aacc`" stroke="black" />

<text x="78" y="154" font-size="10">A</text><text x="112" y="154" font-size="10">B</text><text x="148" y="154" font-size="10">D</text><text x="182" y="154" font-size="10">E</text>

<line x1="130" y1="165" x2="130" y2="180" stroke="`#cc2222`" stroke-dasharray="3,3" />

<text x="130" y="192" font-size="9" fill="`#cc2222`" text-anchor="middle">C removed</text>

<text x="500" y="50" text-anchor="middle" font-size="13" font-weight="bold">Duplication (extra C)</text>

<rect x="410" y="60" width="35" height="20" fill="`#88aacc`" stroke="black" />

<rect x="445" y="60" width="35" height="20" fill="`#88aacc`" stroke="black" />

<rect x="480" y="60" width="35" height="20" fill="`#ccaa44`" stroke="black" />

<rect x="515" y="60" width="35" height="20" fill="`#ccaa44`" stroke="black" />

<rect x="550" y="60" width="35" height="20" fill="`#88aacc`" stroke="black" />

<rect x="585" y="60" width="35" height="20" fill="`#88aacc`" stroke="black" />

<text x="428" y="74" font-size="10">A</text><text x="462" y="74" font-size="10">B</text><text x="497" y="74" font-size="10">C</text><text x="533" y="74" font-size="10">C</text><text x="568" y="74" font-size="10">D</text><text x="602" y="74" font-size="10">E</text>

<text x="515" y="100" font-size="9" fill="`#996600`" text-anchor="middle">tandem duplication of C</text>

</svg>

### Detection Methods

| Method | Resolution | Notes |
| --- | --- | --- |
| Karyotype/G-banding | ~5-10 Mb | First-line for large, visible rearrangements |
| FISH | Targeted, sub-Mb possible | Requires prior knowledge of suspected region |
| Chromosomal microarray (CMA) | Genome-wide, kb-scale | Standard for detecting submicroscopic CNVs; first-tier test in many developmental disability/autism evaluations [Unverified — clinical guideline specifics vary by region/institution] |
| Whole-genome/exome sequencing | Base-pair resolution | Increasingly used; can also detect breakpoint sequences precisely |
| Quantitative PCR / MLPA | Targeted | Used for confirming specific known CNVs |

### Reciprocal Relationship and Genomic Hotspots

Because NAHR occurs between the same pair of misaligned repeat sequences, many microdeletion syndromes have a **reciprocal microduplication syndrome** at the identical genomic locus:

| Locus | Deletion Syndrome | Duplication Syndrome |
| --- | --- | --- |
| 17p11.2 | Smith-Magenis syndrome | Potocki-Lupski syndrome |
| 17p12 | HNPP | Charcot-Marie-Tooth type 1A |
| 22q11.2 | DiGeorge/velocardiofacial syndrome | 22q11.2 duplication syndrome |
| 7q11.23 | Williams syndrome | 7q11.23 duplication syndrome |

### Conclusion

Deletions and duplications represent fundamental classes of unbalanced structural chromosomal variation, arising primarily through misaligned recombination between repetitive genomic sequences. Their phenotypic consequences depend on segment size and gene dosage sensitivity, ranging from benign copy-number polymorphisms to well-characterized clinical syndromes, and they are additionally significant as an important raw material for gene family evolution through duplication-divergence processes.

**Related Topics**

- Non-Allelic Homologous Recombination (NAHR) and Genomic Disorders
- Karyotypes and Chromosome Banding
- Copy Number Variants and Chromosomal Microarray Analysis
- Gene Duplication and Molecular Evolution
- Translocations and Inversions
- Haploinsufficiency and Dosage-Sensitive Genes