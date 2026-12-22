## Chromosomal Mutations


### Definition and Scope

A **chromosomal mutation** (chromosomal aberration) is a change in the structure of one or more chromosomes, or in the number of whole chromosomes or chromosome sets, that is large enough to affect many genes at once. This sets it apart from a **gene (point) mutation**, which alters a single nucleotide or a few nucleotides within one gene.

Chromosomal mutations are typically detectable at the cytogenetic level (by light microscopy of banded chromosomes) or by genome-wide copy-number and structural-variant methods. They arise spontaneously through errors in DNA repair, replication, recombination, and chromosome segregation. They can also be induced by ionizing radiation, clastogenic chemicals, and spindle poisons.

**Key Points**

- Chromosomal mutations change **gene dosage** (copy number), **gene order or position**, or **gene continuity** (fusions and disruptions).
- Two broad classes exist: **structural** (rearrangements within or between chromosomes) and **numerical** (gain or loss of whole chromosomes or complete sets).
- They are a leading cause of spontaneous pregnancy loss, congenital disorders, intellectual disability, and many cancers.
- They are also a major force in evolution, especially in plant speciation through polyploidy.

### Background Refresher: Chromosome Anatomy and Cell Division

Chromosome anatomy and segregation machinery determine how these mutations arise and behave.

- **Centromere:** the constriction where the kinetochore assembles and spindle microtubules attach. It divides the chromosome into a short arm (**p**) and a long arm (**q**). Chromosomes are classed by centromere position as metacentric, submetacentric, acrocentric, or telocentric.
- **Telomere:** the repetitive DNA-protein cap at each chromosome end (human repeat unit TTAGGG) that protects against end-to-end fusion and degradation.
- **Meiosis:** the two-division process producing haploid gametes. Homologous chromosomes pair, synapse, and recombine in prophase I, then separate in anaphase I. Sister chromatids separate in anaphase II.
- **Nondisjunction:** failure of homologous chromosomes (meiosis I) or sister chromatids (meiosis II or mitosis) to separate properly, producing daughter cells with unequal chromosome numbers.
- **Ploidy terminology:** $n$ is the haploid chromosome number and $x$ is the basic (monoploid) number of a species. Humans are diploid with $2n = 46$.

### Classification

```mermaid
flowchart TD
    A["Chromosomal Mutations"] --> B["Structural Changes"]
    A --> C["Numerical Changes"]
    B --> B1["Deletion"]
    B --> B2["Duplication"]
    B --> B3["Inversion"]
    B3 --> B3a["Paracentric"]
    B3 --> B3b["Pericentric"]
    B --> B4["Translocation"]
    B4 --> B4a["Reciprocal"]
    B4 --> B4b["Robertsonian"]
    B --> B5["Insertion, ring, isochromosome, complex rearrangements"]
    C --> C1["Euploidy: whole sets"]
    C1 --> C1a["Monoploidy"]
    C1 --> C1b["Polyploidy: 3n, 4n and higher"]
    C1b --> C1c["Autopolyploidy"]
    C1b --> C1d["Allopolyploidy"]
    C --> C2["Aneuploidy: individual chromosomes"]
    C2 --> C2a["Monosomy 2n-1"]
    C2 --> C2b["Trisomy 2n+1"]
    C2 --> C2c["Nullisomy 2n-2 and tetrasomy 2n+2"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240" width="640" height="240" role="img">
<title>Structural Chromosomal Rearrangements (svg_diagram)</title>
<rect x="0" y="0" width="640" height="240" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Structural Chromosomal Rearrangements (svg_diagram)</text>

<text x="12" y="66" font-family="sans-serif" font-size="13" fill="`#111111`">Normal</text>

<rect x="150" y="46" width="70" height="30" fill="`#f4b6b6`" stroke="`#333333`" /><text x="185" y="66" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">A</text>

<rect x="220" y="46" width="70" height="30" fill="`#f9d9a0`" stroke="`#333333`" /><text x="255" y="66" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">B</text>

<rect x="290" y="46" width="70" height="30" fill="`#bfe3b4`" stroke="`#333333`" /><text x="325" y="66" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">C</text>

<rect x="360" y="46" width="70" height="30" fill="`#b3d4f0`" stroke="`#333333`" /><text x="395" y="66" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">D</text>

<rect x="430" y="46" width="70" height="30" fill="`#d9c2f0`" stroke="`#333333`" /><text x="465" y="66" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">E</text>

<text x="12" y="108" font-family="sans-serif" font-size="13" fill="`#111111`">Deletion (C lost)</text>

<rect x="150" y="88" width="70" height="30" fill="`#f4b6b6`" stroke="`#333333`" /><text x="185" y="108" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">A</text>

<rect x="220" y="88" width="70" height="30" fill="`#f9d9a0`" stroke="`#333333`" /><text x="255" y="108" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">B</text>

<rect x="290" y="88" width="70" height="30" fill="`#b3d4f0`" stroke="`#333333`" /><text x="325" y="108" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">D</text>

<rect x="360" y="88" width="70" height="30" fill="`#d9c2f0`" stroke="`#333333`" /><text x="395" y="108" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">E</text>

<text x="12" y="150" font-family="sans-serif" font-size="13" fill="`#111111`">Duplication (C twice)</text>

<rect x="150" y="130" width="70" height="30" fill="`#f4b6b6`" stroke="`#333333`" /><text x="185" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">A</text>

<rect x="220" y="130" width="70" height="30" fill="`#f9d9a0`" stroke="`#333333`" /><text x="255" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">B</text>

<rect x="290" y="130" width="70" height="30" fill="`#bfe3b4`" stroke="`#333333`" /><text x="325" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">C</text>

<rect x="360" y="130" width="70" height="30" fill="`#bfe3b4`" stroke="`#333333`" /><text x="395" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">C</text>

<rect x="430" y="130" width="70" height="30" fill="`#b3d4f0`" stroke="`#333333`" /><text x="465" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">D</text>

<rect x="500" y="130" width="70" height="30" fill="`#d9c2f0`" stroke="`#333333`" /><text x="535" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">E</text>

<text x="12" y="192" font-family="sans-serif" font-size="13" fill="`#111111`">Inversion (B-D reversed)</text>

<rect x="150" y="172" width="70" height="30" fill="`#f4b6b6`" stroke="`#333333`" /><text x="185" y="192" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">A</text>

<rect x="220" y="172" width="70" height="30" fill="`#b3d4f0`" stroke="`#333333`" /><text x="255" y="192" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">D′</text>

<rect x="290" y="172" width="70" height="30" fill="`#bfe3b4`" stroke="`#333333`" /><text x="325" y="192" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">C′</text>

<rect x="360" y="172" width="70" height="30" fill="`#f9d9a0`" stroke="`#333333`" /><text x="395" y="192" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">B′</text>

<rect x="430" y="172" width="70" height="30" fill="`#d9c2f0`" stroke="`#333333`" /><text x="465" y="192" text-anchor="middle" font-family="sans-serif" font-size="14" fill="`#111111`">E</text>

<text x="320" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#444444`">Letters A-E denote chromosome segments; a prime (′) marks a segment in reversed orientation.</text>

</svg>

### Structural Chromosomal Mutations

#### Deletions (Deficiencies)

A **deletion** is the loss of a chromosome segment.

- **Terminal deletion:** loss of a chromosome end. A new telomere must be added (for example by telomerase) or the end becomes unstable.
- **Interstitial deletion:** loss of an internal segment, leaving the ends intact.
- **Microdeletion:** a deletion too small to see by routine karyotyping (typically under about 5 Mb) that removes a contiguous set of genes.
- **Genetic consequences:** a heterozygous deletion produces **hemizygosity** for the deleted region.
  - Recessive alleles on the intact homolog are unmasked (**pseudodominance**).
  - Genes sensitive to dosage show **haploinsufficiency**, where one functional copy is not enough for normal function.
  - Large homozygous deletions are usually lethal.
- **Meiotic behavior:** in a deletion heterozygote, the normal homolog forms a **deletion (compensation) loop** during synapsis so the remaining homologous regions can pair.

#### Duplications

A **duplication** is the presence of an extra copy of a chromosome segment.

- **Tandem duplication:** the copy sits adjacent to the original, in the same orientation (direct) or reversed (inverted).
- **Displaced duplication:** the copy is located elsewhere on the same chromosome or on another chromosome.
- **Reverse-tandem and insertional duplications** also occur.
- **Consequences:** duplications generally cause milder effects than deletions of equal size but still alter dosage. Duplications are also a raw material for evolution, because the extra copy can diverge (neofunctionalization or subfunctionalization) while the original keeps its function.
- **Classic examples:**
  - The *Bar* eye phenotype in *Drosophila melanogaster* results from a tandem duplication of the 16A region of the X chromosome.
  - Duplication of 17p12 (encompassing *PMP22*) causes Charcot-Marie-Tooth disease type 1A.

#### Inversions

An **inversion** is a 180° reversal of a chromosome segment after two breaks and re-ligation. Gene content is unchanged, so inversion carriers are often phenotypically normal, but fertility may be reduced.

| Feature | Paracentric inversion | Pericentric inversion |
| --- | --- | --- |
| Centromere location | Outside the inverted segment | Inside the inverted segment |
| Effect on arm ratio | None | May change arm ratio and chromosome shape |
| Crossover in the inversion loop | Produces a **dicentric bridge** and an **acentric fragment** | Produces chromatids with **duplication and deletion**, each with one centromere |
| Resulting gametes | Dicentric and acentric products are generally inviable or lost | Unbalanced gametes can lead to nonviable or abnormal offspring |

- **Inversion loop:** in a heterozygote, homologous segments can only pair by forming a loop.
- **Recombination suppression:** viable recombinant offspring are rare, so inversions behave as crossover suppressors. Geneticists exploit this with **balancer chromosomes** (such as *CyO* and *TM3* in *Drosophila*) to maintain lethal or sterile alleles in stock.
- **Evolutionary role:** inversions can lock together co-adapted allele combinations as **supergenes**, as in Heliconius butterfly wing patterns. They also contribute to reproductive isolation between species.
- **Common human variant:** inv(9)(p12q13) is a frequent heteromorphic variant usually considered clinically benign.

#### Translocations

A **translocation** moves a chromosome segment to a nonhomologous chromosome (or a different location).

**Reciprocal translocation**

- Two nonhomologous chromosomes exchange segments.
- If no genetic material is gained or lost, the translocation is **balanced** and the carrier is usually phenotypically normal.
- Carriers have reduced fertility. During meiosis the four involved chromosomes pair in a cross-shaped **quadrivalent**.
- Three segregation modes exist:

| Mode | Description | Gamete outcome |
| --- | --- | --- |
| Alternate | Alternate centromeres go to the same pole | Balanced (normal or balanced translocation) |
| Adjacent-1 | Nonhomologous centromeres go to the same pole (homologous centromeres separate) | Unbalanced (partial trisomy and monosomy) |
| Adjacent-2 | Homologous centromeres go to the same pole | Unbalanced (less frequent) |

- In the idealized case with equal modes, alternate segregation yields roughly half balanced gametes. Real proportions depend on the chromosomes and breakpoints involved and vary widely.

**Robertsonian translocation (centric fusion)**

- Two **acrocentric** chromosomes (in humans: 13, 14, 15, 21, 22) fuse at or near their centromeres, with loss of the short arms.
- Short arms of acrocentrics carry mainly repetitive and ribosomal DNA sequences that are redundant, so the carrier typically has **45 chromosomes** with a normal phenotype.
- Idealized meiosis I segregation of a carrier gives six gamete types: one normal, one balanced carrier, and four unbalanced (trisomic or monosomic zygotes after fertilization). Observed risks are lower because many unbalanced conceptuses are lost.
- A carrier of a 21q;21q rearrangement can produce only trisomic or monosomic 21 zygotes. All viable offspring would therefore have Down syndrome.

**Gene fusions through translocation**

- Translocation breakpoints inside two genes can join them into a **chimeric fusion gene**, or place a gene next to a foreign regulatory element (**position effect**).
- These events are central to leukemias and lymphomas (see the cancer section).

```mermaid
flowchart TD
    Q["Reciprocal translocation heterozygote: quadrivalent at meiosis I"] --> ALT["Alternate segregation"]
    Q --> ADJ1["Adjacent-1 segregation"]
    Q --> ADJ2["Adjacent-2 segregation"]
    ALT --> BAL["Balanced gametes: normal or balanced translocation"]
    ADJ1 --> UNB1["Unbalanced gametes: partial trisomy and partial monosomy"]
    ADJ2 --> UNB2["Unbalanced gametes: partial trisomy and partial monosomy"]
    BAL --> VIAB["Viable, normal phenotype"]
    UNB1 --> LOSS["Often miscarriage or congenital anomalies"]
    UNB2 --> LOSS
```

#### Other Structural Forms

- **Insertion:** a segment is excised and inserted elsewhere, within the same chromosome or on another.
- **Ring chromosome:** both ends are lost and the remaining ends fuse into a ring. Rings are mitotically unstable.
- **Isochromosome:** the centromere divides transversely rather than longitudinally, producing a chromosome with two identical arms. i(17q) occurs in some cancers and i(Xq) in some cases of Turner syndrome.
- **Dicentric chromosome:** a chromosome with two centromeres, often from end-to-end fusion or translocation. It is unstable when the centromeres are pulled to opposite poles.
- **Double minutes and homogeneously staining regions:** extrachromosomal or intrachromosomal amplified segments, common in tumors.
- **Complex rearrangements:** multiple breakpoints in one event, including **chromothripsis**, in which one or a few chromosomes appear shattered and reassembled in a single catastrophic event. Micronucleus-based mechanisms have been proposed [Inference].

### Mechanisms of Structural Variant Formation

| Mechanism | Description | Typical outcome |
| --- | --- | --- |
| **Nonallelic homologous recombination (NAHR)** | Recombination between highly similar **low-copy repeats** at different locations | Recurrent deletions, duplications, inversions with common breakpoints (for example 22q11.2 deletion, 17p12 duplication and deletion) |
| **Non-homologous end joining (NHEJ)** | Direct ligation of broken DNA ends, often with small insertions or deletions at the junction | Nonrecurrent rearrangements, translocations |
| **Microhomology-mediated end joining (MMEJ)** | Repair using short stretches (about 2-20 bp) of homology flanking a break | Deletions and complex rearrangements |
| **FoSTeS / MMBIR** | Replication fork stalling and template switching, or microhomology-mediated break-induced replication | Complex rearrangements with duplications and triplications |
| **Breakage-fusion-bridge (BFB) cycle** | A broken end fuses with its sister chromatid, forming a dicentric that breaks again at anaphase | Gene amplification, repeated deletions and duplications (described by McClintock in maize) |
| **Replication stress at fragile sites** | Under-replicated regions produce breaks at common fragile sites | Deletions, translocations in cancer cells |

NAHR between **repeats in direct orientation** on the same chromatid produces a reciprocal pair of products: a deletion in one chromatid and a duplication in its partner. This reciprocal relationship underlies 17p12 duplication (Charcot-Marie-Tooth type 1A) and 17p12 deletion (hereditary neuropathy with liability to pressure palsies, HNPP).

### Numerical Chromosomal Mutations

#### Euploidy

**Euploidy** is a change in whole chromosome sets, so every chromosome is present in the same number.

- **Monoploidy/haploidy** ($x$ or $n$): one set. Occurs normally in male bees (drones) and is lethal in most diploid animals.
- **Polyploidy** ($3x$, $4x$, and more): three or more sets. For a polyploid, the chromosome number is:

$$2n = kx$$

where $k$ is the ploidy level and $x$ is the basic chromosome number. For bread wheat (*Triticum aestivum*), $k = 6$ and $x = 7$, giving $2n = 6x = 42$.

**Autopolyploidy** arises from multiplication of a single species' genome, through unreduced gametes or somatic doubling. Examples include autotetraploid alfalfa and potato. Autopolyploids can form multivalents at meiosis, leading to irregular segregation.

**Allopolyploidy** arises from hybridization of two different species followed by genome doubling. It restores fertility because each chromosome then has a homologous partner.

| Example | Parental genomes | Result |
| --- | --- | --- |
| Bread wheat | AA × BB hybrid, then × DD | $2n = 6x = 42$, genomes AABBDD |
| *Brassica napus* (canola) | *B. rapa* (AA, 20) × *B. oleracea* (CC, 18) | $2n = 38$, genomes AACC |
| *Raphanobrassica* (Karpechenko) | Radish (RR, 18) × cabbage (BB, 18) | Diploid hybrid sterile ($2n = 18$); doubled form fertile ($2n = 36$) |
| *Spartina anglica* | *S. alterniflora* × *S. maritima* | Natural allopolyploid salt-marsh grass |

**Practical uses and notes:**

- **Seedless triploid watermelon** comes from crossing a tetraploid with a diploid. The resulting triploid ($3x$) has unbalanced meiosis and produces few viable seeds.
- **Colchicine** inhibits spindle microtubule polymerization and is used experimentally to double chromosome number.
- **Polyploid cells in normal tissue:** many animal tissues (for example liver and megakaryocytes) contain polyploid cells produced by endoreduplication or failed cytokinesis.
- **Humans:** triploidy (69 chromosomes) and tetraploidy (92 chromosomes) are almost always lethal in the embryonic or fetal period. Triploidy arises from dispermy or from fertilization involving a diploid gamete.
- **Prevalence:** a substantial fraction of flowering plant species has polyploid ancestry (estimates vary widely, often cited as 30-70%).

#### Aneuploidy

**Aneuploidy** is the gain or loss of individual chromosomes, so the chromosome number is not an exact multiple of the haploid number.

| Term | Notation | Chromosome status |
| --- | --- | --- |
| Nullisomy | $2n-2$ | A pair is absent |
| Monosomy | $2n-1$ | One chromosome missing |
| Trisomy | $2n+1$ | One extra chromosome |
| Tetrasomy | $2n+2$ | Two extra copies of one chromosome |

**Why aneuploidy is damaging: gene dosage imbalance.** Relative to a diploid dosage of 1.0, a trisomy raises genes on the affected chromosome to $\frac{3}{2} = 1.5$-fold and a monosomy lowers them to $\frac{1}{2} = 0.5$-fold. Aneuploidy disrupts balanced stoichiometry among interacting gene products (the **gene balance hypothesis**). Autosomal monosomies are generally embryonic lethal, and most autosomal trisomies are too. Trisomies involving chromosomes 13, 18, 21, and the sex chromosomes can reach birth, and chromosomes 13, 18, and 21 are comparatively gene-poor.

#### Mechanisms Generating Aneuploidy

- **Meiotic nondisjunction (meiosis I):** homologs fail to separate, so all four gametes are aneuploid (two $n+1$ and two $n-1$).
- **Meiotic nondisjunction (meiosis II):** sister chromatids fail to separate. This yields two normal gametes, one $n+1$, and one $n-1$.
- **Anaphase lag:** a chromosome lags and is not incorporated into a daughter nucleus.
- **Mitotic nondisjunction:** post-zygotic, producing **mosaicism**.
- **Premature separation of sister chromatids** and loss of cohesion contribute to errors, especially in aging oocytes.

```mermaid
flowchart TD
    P["Primary germ cell, 2n"] --> MI{"Meiosis I"}
    MI -->|"Normal"| N1["Two secondary cells, each n"]
    MI -->|"Nondisjunction"| X1["One cell n+1 and one cell n-1"]
    N1 --> MII{"Meiosis II"}
    MII -->|"Normal"| G1["Four normal gametes, n"]
    MII -->|"Nondisjunction in one cell"| G2["Two normal gametes, one n+1, one n-1"]
    X1 --> G3["Four aneuploid gametes: two n+1 and two n-1"]
    G3 --> Z["Fertilization with normal gamete gives trisomy or monosomy"]
    G2 --> Z
```

**Maternal age effect.** The risk of trisomy increases steeply with maternal age. Proposed contributing factors include deterioration of cohesin over the long arrest of oocytes in prophase I, and altered numbers or positions of crossovers. For Down syndrome, roughly 90% of cases of maternal origin involve meiosis I errors (figures approximate and vary among studies).

**Mosaicism and uniparental disomy**

- **Mosaicism:** an individual has two or more cell lines with different chromosome constitutions, derived from one zygote. Phenotype depends on proportion and tissue distribution.
- **Confined placental mosaicism:** the abnormal line is restricted to the placenta.
- **Trisomy rescue:** a trisomic zygote loses one chromosome, which can leave a disomic cell line with both copies from one parent, called **uniparental disomy (UPD)**.
- UPD can cause disease when the chromosome carries imprinted genes (for example chromosome 15).

### Human Syndromes Caused by Chromosomal Mutations

Frequencies are approximate and vary by population and ascertainment method.

| Disorder | Karyotype / lesion | Approximate incidence | Key features |
| --- | --- | --- | --- |
| Down syndrome | Trisomy 21 (about 95% free trisomy; about 4% Robertsonian translocation; 1-2% mosaic) | About 1 in 700 live births | Intellectual disability, hypotonia, characteristic facies, congenital heart defects |
| Edwards syndrome | Trisomy 18 | About 1 in 5,000 live births | Severe anomalies, most die in infancy |
| Patau syndrome | Trisomy 13 | About 1 in 10,000-16,000 live births | Holoprosencephaly, polydactyly, severe anomalies |
| Turner syndrome | 45,X (or mosaics, isochromosome Xq) | About 1 in 2,500 female births | Short stature, gonadal dysgenesis, heart and renal anomalies; most 45,X conceptuses are lost prenatally |
| Klinefelter syndrome | 47,XXY | About 1 in 500-1,000 male births | Tall stature, hypogonadism, reduced fertility |
| 47,XYY | XYY | About 1 in 1,000 male births | Often mild or no obvious phenotype, increased height |
| Triple X | 47,XXX | About 1 in 1,000 female births | Often mild |
| Cri du chat | Terminal deletion 5p | About 1 in 15,000-50,000 | High-pitched cry in infancy, intellectual disability |
| Wolf-Hirschhorn | Deletion 4p | Rare | Growth delay, seizures, distinctive facies |
| 22q11.2 deletion (DiGeorge/velocardiofacial) | Typical 3 Mb deletion by NAHR | About 1 in 3,000-4,000 | Cardiac defects, immune deficiency, hypocalcemia, psychiatric risk |
| Williams syndrome | Deletion 7q11.23 (includes *ELN*) | About 1 in 7,500-10,000 | Supravalvular aortic stenosis, distinct cognitive profile |
| Prader-Willi syndrome | Paternal 15q11-q13 loss (deletion, maternal UPD) | About 1 in 10,000-30,000 | Hypotonia, hyperphagia, obesity |
| Angelman syndrome | Maternal 15q11-q13 loss (including *UBE3A*) | About 1 in 12,000-20,000 | Severe developmental delay, ataxia, happy demeanor |
| Charcot-Marie-Tooth 1A | Duplication 17p12 (*PMP22*) | About 1 in 5,000 | Peripheral neuropathy |

**Sex chromosome aneuploidy** is tolerated better than autosomal aneuploidy because of **X-chromosome inactivation**, which silences all X chromosomes in excess of one (forming Barr bodies) and because the Y chromosome carries few genes. Some X-linked genes escape inactivation, which helps explain the phenotypes that remain.

### Chromosomal Mutations in Cancer

Cancer cells commonly show acquired (somatic) chromosomal mutations that drive proliferation or disable tumor suppression.

| Alteration | Example | Consequence |
| --- | --- | --- |
| Reciprocal translocation forming a fusion gene | t(9;22)(q34;q11.2), the **Philadelphia chromosome** | *BCR-ABL1* encodes a constitutively active tyrosine kinase in chronic myeloid leukemia |
| Translocation placing an oncogene under a strong promoter or enhancer | t(8;14) | *MYC* placed near immunoglobulin heavy chain locus in Burkitt lymphoma |
| Translocation causing overexpression of an anti-apoptotic gene | t(14;18) | *BCL2* overexpression in follicular lymphoma |
| Translocation forming a differentiation-blocking fusion | t(15;17) | *PML-RARA* in acute promyelocytic leukemia (responsive to all-trans retinoic acid) |
| Gene amplification | *ERBB2* (HER2) amplification; *MYCN* in neuroblastoma | Oncogene overexpression via double minutes or homogeneously staining regions |
| Deletions and loss of heterozygosity | Loss of a tumor suppressor allele | Complete inactivation after the second allele is lost |
| Aneuploidy and chromosomal instability | Widespread in solid tumors | Altered dosage across many genes, tumor evolution |

### Phenotypic Consequences: Summary of Mechanisms

- **Dosage effects:** deletion, duplication, and aneuploidy alter gene copy number.
- **Position effects:** a gene moved near heterochromatin can be silenced (for example variegated expression in *Drosophila*), or near an enhancer can be misregulated.
- **Gene disruption and fusion:** breakpoints within genes can inactivate them or create chimeric proteins.
- **Unmasking of recessive alleles:** deletion exposes recessive mutations on the homolog.
- **Meiotic consequences:** structural heterozygotes (inversions, translocations) often have reduced fertility due to unbalanced gametes.

### Detection and Nomenclature

#### Laboratory Methods

| Method | What it detects | Notes |
| --- | --- | --- |
| **Karyotyping (G-banding)** | Aneuploidy, large structural changes, balanced rearrangements | Typical resolution about 5-10 Mb (about 400-550 bands); requires dividing cells |
| **FISH** (fluorescence in situ hybridization) | Specific deletions, duplications, translocations, aneuploidy (including interphase cells) | Targeted; requires prior knowledge of the region |
| **Chromosomal microarray (array CGH, SNP array)** | Copy-number variants at higher resolution than karyotype | Cannot detect balanced rearrangements; SNP arrays can also detect regions of homozygosity and some UPD |
| **MLPA** | Copy number of selected exons or regions | Targeted, quantitative |
| **QF-PCR** | Rapid aneuploidy detection (13, 18, 21, X, Y) | Prenatal diagnostics |
| **Next-generation sequencing (short-read, long-read)** | Copy-number changes, translocation breakpoints, complex rearrangements | Resolution depends on coverage and method |
| **Optical genome mapping** | Large structural variants, balanced rearrangements | Complements sequencing |
| **Non-invasive prenatal testing (cfDNA)** | Screening for common aneuploidies | A **screening**, not diagnostic, test; positive results are confirmed by amniocentesis or chorionic villus sampling |

#### Karyotype Notation (ISCN)

An International System for Human Cytogenomic Nomenclature (ISCN) description lists total chromosome number, sex chromosomes, then abnormalities.

```text
47,XX,+21                        Female with trisomy 21
45,X                             Turner syndrome (monosomy X)
47,XXY                           Klinefelter syndrome
46,XY,del(5)(p15.2)              Terminal deletion of 5p (cri du chat region)
46,XX,t(9;22)(q34;q11.2)         Reciprocal translocation, Philadelphia chromosome
45,XX,der(14;21)(q10;q10)        Robertsonian translocation involving 14 and 21
46,XY,inv(9)(p12q13)             Pericentric inversion of chromosome 9
mos 45,X[20]/46,XX[10]           Mosaic: 20 cells 45,X and 10 cells 46,XX
```

Symbols: `p` short arm, `q` long arm, `del` deletion, `dup` duplication, `inv` inversion, `t` translocation, `der` derivative chromosome, `i` isochromosome, `r` ring, `mos` mosaic, `+` gain, `-` loss.

### Worked Examples

#### Example: Gamete Ratios in an Autotetraploid

An autotetraploid has genotype *AAaa*. Assume **random chromosome segregation** (no double reduction), where each gamete receives two of the four homologs. Choosing 2 of 4 gives $\binom{4}{2} = 6$ equally likely combinations:

$$\text{AA} : \text{Aa} : \text{aa} = 1 : 4 : 1$$

If two *AAaa* plants are crossed, the fraction of *aaaa* offspring is:

$$\left(\tfrac{1}{6}\right)^2 = \tfrac{1}{36}$$

```python
from itertools import combinations
from collections import Counter
from fractions import Fraction

alleles = ["A", "A", "a", "a"]
gametes = Counter("".join(sorted(alleles[i] for i in c)) for c in combinations(range(4), 2))
total = sum(gametes.values())
freq = {g: Fraction(n, total) for g, n in gametes.items()}
print(freq)
print("aaaa offspring:", freq["aa"] ** 2)
```

**Output**

```text
{'AA': Fraction(1, 6), 'Aa': Fraction(2, 3), 'aa': Fraction(1, 6)}
aaaa offspring: 1/36
```

Real autotetraploids can deviate from these ratios because of chromatid segregation, double reduction, or preferential pairing.

#### Example: Chromosome Number of an Allopolyploid

Two species have $2n = 14$ and $2n = 22$. Their sterile F1 hybrid has $7 + 11 = 18$ chromosomes with no homologous partners for most chromosomes. Doubling the genome gives a fertile allotetraploid:

$$2n = 2(7 + 11) = 36$$

Each chromosome now has a homologous partner, so meiosis can proceed normally.

#### Example: Interpreting a Karyotype

Given `46,XX,t(9;22)(q34;q11.2)`:

- 46 chromosomes and two X chromosomes, so a female with a normal chromosome count.
- A reciprocal translocation exchanging material between the long arms of chromosomes 9 (band q34) and 22 (band q11.2).
- This is the Philadelphia chromosome, which creates the *BCR-ABL1* fusion in chronic myeloid leukemia. It is an acquired (somatic) change in leukemic cells, not an inherited one.

#### Example: Down Syndrome Risk with a Robertsonian Carrier

A parent carries `45,XX,der(14;21)(q10;q10)`. The idealized meiosis segregation gives six gamete types. After fertilization with a normal gamete:

- 1 of 6 is chromosomally normal (46).
- 1 of 6 is a balanced carrier (45).
- The remaining 4 of 6 are unbalanced (trisomy or monosomy of 14 or 21); most are lost early, while the trisomy 21 form is viable and causes Down syndrome.

Empirical risks of an affected live-born child are lower than the idealized fraction and depend on the sex of the carrier parent (generally higher for maternal carriers). Individual counseling should use published empirical figures.

### Evolutionary and Experimental Significance

- **Speciation:** structural rearrangements can reduce hybrid fertility and suppress recombination, promoting divergence of populations.
- **Human chromosome 2:** formed by fusion of two ancestral chromosomes that remain separate in other great apes (which have $2n = 48$), consistent with the human $2n = 46$.
- **Gene family expansion:** duplications supply raw material for new gene functions. Whole-genome duplications are evident in the ancestry of vertebrates and many plant lineages.
- **Crop breeding:** polyploidy contributes to many crop genomes (wheat, canola, cotton, strawberry), and chromosome engineering transfers useful segments between species.
- **Model organisms:** *Drosophila* polytene chromosomes revealed inversions and deletions through banding patterns. Balancer chromosomes maintain deleterious alleles. Yeast aneuploidy and mouse Robertsonian lines are used to study dosage effects.

### Clinical and Practical Considerations

- **Genetic counseling:** recurrence risk depends on mechanism. Free trisomy has a low recurrence risk (slightly elevated above age-related baseline), whereas a parental balanced translocation can carry a substantially higher risk.
- **Prenatal and preimplantation testing:** options include screening (cfDNA), diagnostic testing (chorionic villus sampling or amniocentesis with karyotype or microarray), and preimplantation genetic testing for translocation carriers.
- **Recurrent pregnancy loss:** parental karyotyping can identify balanced rearrangements.
- **Disclaimer on variability:** incidence figures, risk estimates, and segregation ratios given here are approximate, and observed values can vary with population, ascertainment, age of parents, and the specific breakpoints involved.

**Key Points**

- Structural mutations (deletion, duplication, inversion, translocation) change gene dosage, order, or continuity. Numerical mutations change the number of whole chromosomes or sets.
- Balanced rearrangements usually cause no phenotype in the carrier but often produce unbalanced gametes.
- Euploid changes (polyploidy) are tolerated in many plants but not in most animals. Aneuploidy is usually deleterious because of dosage imbalance.
- NAHR between low-copy repeats produces recurrent deletions and duplications, while end-joining pathways generate nonrecurrent rearrangements.
- Modern detection combines karyotyping, FISH, microarrays, and sequencing, each with different resolution and limitations.

**Conclusion**

Chromosomal mutations span a continuum from submicroscopic copy-number changes to whole-genome duplications. They arise through predictable mechanisms (misaligned recombination, faulty repair, and segregation errors) and act through gene dosage, position effects, and gene fusions. Their consequences range from clinically silent balanced rearrangements, through well-characterized developmental syndromes and cancer-driving translocations, to major evolutionary innovations such as polyploid speciation.

**Related Topics**

- Meiosis, crossing over, and chromosome segregation errors
- Gene (point) mutations: substitutions, insertions, deletions, and frameshifts
- Copy-number variation and structural variation in the human genome
- Genomic imprinting and uniparental disomy
- X-chromosome inactivation and dosage compensation
- Cytogenetic and molecular diagnostic techniques (G-banding, FISH, microarrays, sequencing)
- Cancer cytogenetics and oncogenic fusion genes
- Polyploidy in plant breeding and speciation
- DNA repair pathways (NHEJ, homologous recombination, MMEJ)
- Genetic counseling and prenatal screening