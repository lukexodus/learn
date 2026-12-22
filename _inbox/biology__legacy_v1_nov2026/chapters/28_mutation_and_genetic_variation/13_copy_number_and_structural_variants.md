## Copy Number and Structural Variants


### Prerequisites

Each term below is defined briefly before the main content builds on it.

| Prerequisite | One-to-two-sentence refresher |
| --- | --- |
| **DNA structure and chromosomes** | DNA is a double helix packaged into chromosomes. Humans have 22 pairs of autosomes plus two sex chromosomes, and each chromosome is one very long DNA molecule with a centromere and two telomeres. |
| **Single nucleotide polymorphism (SNP) and point mutation** | A change of one base at one position. Larger variants, the subject here, alter segments of DNA that span many bases. |
| **DNA double-strand breaks and repair** | A double-strand break (DSB) severs both strands. It is repaired by non-homologous end joining (NHEJ), homologous recombination (HR), or alternative pathways, and errors during repair can produce deletions, duplications, and rearrangements. |
| **Homologous recombination and meiotic crossing over** | During meiosis, homologous chromosomes pair and exchange segments. If similar but non-allelic sequences misalign, the crossover produces a duplication on one product and a deletion on the other. |
| **DNA replication and replication fork stalling** | Replication forks can stall at difficult sequences or damage. Template switching or restart at the wrong location can generate rearrangements. |
| **Repetitive DNA and transposable elements** | Repeated sequences (such as Alu and LINE-1 elements, and segmental duplications) provide regions of high similarity that promote misalignment and recombination. |
| **Diploidy, zygosity, and dosage** | A diploid cell normally has two copies of each autosomal locus. Gene dosage is the number of functional copies, and many genes are sensitive to a change from two copies to one or three. |
| **Karyotype and chromosome banding** | A karyotype displays an individual's chromosomes. Classical cytogenetics detects changes larger than several megabases. |

We need these first because copy number and structural variants arise from breakage, misalignment, and faulty repair or replication of long DNA segments, and their effects depend largely on how they change gene dosage and gene structure.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| **Structural variant (SV)** | A genomic alteration usually defined as involving at least 50 base pairs (older literature used at least 1 kb). Types include deletions, duplications, insertions, inversions, translocations, and complex rearrangements. |
| **Copy number variant (CNV)** | A segment of DNA, usually at least 50 bp to 1 kb, present at a variable number of copies compared with a reference genome. Deletions and duplications are CNVs. |
| **Indel** | An insertion or deletion shorter than the SV threshold (commonly 1 to 49 bp). |
| **Balanced SV** | A rearrangement that does not change the total DNA content, such as an inversion or a reciprocal translocation. |
| **Unbalanced SV** | A rearrangement that changes DNA content, such as a deletion, duplication, or insertion. |
| **Breakpoint** | The position at which a rearrangement joins two DNA segments that are not adjacent in the reference. |
| **Breakpoint junction** | The novel sequence formed at a breakpoint. Its features (microhomology, inserted bases, repeats) help reveal the mechanism of formation. |
| **Aneuploidy** | A change in the number of whole chromosomes (for example, trisomy 21). |
| **Polyploidy** | Possession of more than two complete chromosome sets. |
| **Segmental duplication (SD)** | A segment of at least 1 kb with at least 90% sequence identity to another segment in the genome. |
| **Genomic disorder** | A disease caused by a rearrangement of the genome, often mediated by flanking repeats. |
| **Mosaicism** | The presence of cells with different genotypes in one individual. |
| **Ploidy-aware copy number** | The number of copies of a segment per cell, such as 0, 1, 2, 3, or more (the "copy state"). |

**Key Points**

- Between any two human genomes, SVs and CNVs account for a **larger number of differing base pairs** than SNPs do, though SNPs are more numerous as events.
- The 50 bp threshold is a **convention**. Methods and publications differ, and some analyses still use 1 kb for CNVs.
- CNV refers to a **quantitative** change in copy number, whereas SV is the broader term that includes balanced events with no net dosage change.

---

### Classification of Structural Variants

```mermaid
flowchart TD
    A["Genomic variation"] --> B["Small variants (below 50 bp): SNVs and indels"]
    A --> C["Structural variants (50 bp and above)"]
    C --> D["Unbalanced (change copy number)"]
    C --> E["Balanced (no net change in DNA content)"]
    D --> F["Deletion"]
    D --> G["Duplication (tandem or dispersed)"]
    D --> H["Insertion (including mobile elements)"]
    E --> I["Inversion"]
    E --> J["Reciprocal translocation"]
    C --> K["Complex rearrangements"]
    K --> L["Chromothripsis"]
    K --> M["Chromoanasynthesis"]
    K --> N["Extrachromosomal circular DNA (ecDNA)"]
    A --> O["Whole-chromosome changes: aneuploidy and polyploidy"]
```

#### Overview Table

| Type | Description | Net DNA change | Example consequence |
| --- | --- | --- | --- |
| **Deletion** | Loss of a segment | Loss | Loss of one gene copy (haploinsufficiency) |
| **Tandem duplication** | Extra copy of a segment adjacent to the original | Gain | Increased dosage (e.g., *PMP22* duplication) |
| **Dispersed (interspersed) duplication** | Extra copy inserted elsewhere in the genome | Gain | New location may alter regulation |
| **Insertion** | Addition of sequence not present at the site, including mobile element insertions | Gain | Gene disruption, new regulatory sequence |
| **Inversion** | A segment is reversed in orientation | None (balanced) | Gene disruption at breakpoints, or suppression of recombination |
| **Reciprocal translocation** | Two nonhomologous chromosomes exchange segments | None (balanced) | Fusion genes, reproductive problems |
| **Robertsonian translocation** | Fusion of two acrocentric chromosomes at their centromeres | Loss of short arms | Reduced chromosome count with usually normal phenotype in carriers |
| **Complex rearrangement** | Multiple breakpoints in a coordinated event | Variable | Cancer-driving rearrangements |

```plaintext
Structural variant types (text only; reference ABCDEFGH)

Reference:            A B C D E F G H

Deletion of D E:      A B C F G H
Tandem duplication:   A B C D E D E F G H
Inversion of D E:     A B C E D F G H   (E and D reversed and reoriented)
Insertion of X:       A B C X D E F G H
Translocation:        Segment F G H moves to another chromosome,
                      and a segment of that chromosome moves here
```

---

### Mechanisms of Formation

The pattern at the breakpoints often reveals how a rearrangement formed.

| Mechanism | Description | Breakpoint signature |
| --- | --- | --- |
| **Non-allelic homologous recombination (NAHR)** | Recombination between two similar, but non-allelic, repeat copies (such as segmental duplications, Alu elements, or LINE-1 elements). Directly oriented repeats produce deletion and reciprocal duplication, while inverted repeats produce inversions | Breakpoints fall within long stretches of high sequence identity. Recurrent events share the same breakpoints in different people |
| **Non-homologous end joining (NHEJ)** | Direct ligation of broken ends with little or no sequence homology | Blunt junctions or 1 to 4 bp of microhomology, small insertions or deletions at the junction |
| **Microhomology-mediated end joining (MMEJ, or alt-EJ)** | Uses short microhomologies (about 2 to 20 bp) to align ends | Microhomology at junctions, often with small deletions |
| **Fork stalling and template switching (FoSTeS) and microhomology-mediated break-induced replication (MMBIR)** | A stalled or collapsed replication fork switches to another template using microhomology, then resumes synthesis | Complex rearrangements with several junctions, microhomology, and sometimes copy number gains with small insertions at junctions (the model is inferred from junction sequences, and direct observation of events is limited) |
| **Break-induced replication (BIR)** | After a one-ended DSB, the broken end invades a template and copies to the end of the chromosome | Long-tract duplications, loss of heterozygosity |
| **Mobile element insertion** | Retrotransposition (L1, Alu, SVA) inserts a new copy | Target site duplications, poly(A) tail |
| **Mobile element-mediated recombination** | Recombination between copies of the same element family | Breakpoints within Alu or L1 sequences |
| **Chromothripsis** | A chromosome or region shatters into many pieces that are stitched back together, sometimes arising from a micronucleus | Dozens to hundreds of breakpoints on one or a few chromosomes, with oscillating copy number between two or three states |
| **Telomere-driven events: breakage-fusion-bridge (BFB) cycles** | A chromosome that lost its telomere fuses with its sister, forms a dicentric chromosome that breaks during anaphase, and the cycle repeats | Amplification with inverted repeat structure, terminal deletions |
| **Meiotic nondisjunction** | Failure of chromosomes to separate in meiosis | Aneuploidy |

#### NAHR in detail

```plaintext
NAHR between directly oriented repeats (text only)

Chromosome 1:   ──[ REP-A ]────── unique region U ──────[ REP-B ]──
Chromosome 2:   ──[ REP-A ]────── unique region U ──────[ REP-B ]──

Misaligned pairing (REP-B of chr 2 pairs with REP-A of chr 1):

Chromosome 1:   ──[ REP-A ]──── U ────[ REP-B ]──────────────────────
                                           ╳   crossover
Chromosome 2:   ──────────────────[ REP-A ]──── U ────[ REP-B ]──

Products:
  Product 1:   ──[ REP ]──── U ────[ REP ]──── U ────[ REP ]──   duplication of U
  Product 2:   ──[ REP ]──                                       deletion of U
```

- **Intrachromosomal NAHR** between repeats on the same chromatid can delete the intervening segment.
- NAHR is more likely when repeats are **long (at least about 10 kb)**, share **high identity (above about 95%)**, and lie **near each other (tens of kb to a few Mb)**. Recombination frequency rises with length and identity of the repeat.
- Hotspots of rearrangements in the human genome are often flanked by segmental duplications, which explains **recurrent** deletions and duplications with identical breakpoints in unrelated patients.

#### Mechanistic inference from breakpoint sequence

**Worked Example: Reading a breakpoint junction**

A deletion of 1.5 Mb is sequenced across its junction. The two ends of the deletion are in unique sequence with no repeat flanks. At the junction, the sequence shows a 3-bp microhomology (AGT) shared by the two reference segments, retained as a single copy at the junction.

**Interpretation:**

1. Absence of long flanking repeats argues **against** NAHR.
2. The 3-bp microhomology at the junction is consistent with **MMEJ or microhomology-mediated repair** (NHEJ typically leaves 0 to 4 bp, so the distinction between these pathways from a single junction is not definitive).
3. A non-recurrent breakpoint (different from those seen in other patients) is also consistent with these mechanisms.

---

### Abundance and Distribution in the Human Genome

| Feature | Approximate value | Notes |
| --- | --- | --- |
| Typical SV count per genome (long-read studies) | On the order of 20,000 or more SVs per individual genome | Short-read studies detect fewer (often around 5,000 to 10,000) because short reads miss many events |
| Base pairs affected by SVs between two genomes | Several megabases (more than the roughly 3 to 4 million bases differing because of SNPs in sheer number of bases in many analyses) | Estimates vary by method |
| Mobile element insertions | The largest class of insertion SVs | Alu insertions are the most common |
| Deletions vs. duplications | Deletions are usually more numerous than duplications among detected events | Duplications are harder to detect |
| Segmental duplication content | About 5% of the reference genome | Clustered near centromeres and telomeres, and form hotspots of instability |
| CNV regions across populations | Roughly 10% or more of the genome is estimated to be copy-number variable across human populations | Estimates depend on resolution and thresholds |

**Key Points**

- Most common SVs are **inherited**, and many are neutral. Rare, large, and de novo SVs are enriched for pathogenic effects.
- SV discovery has improved sharply with **long-read sequencing**, which reveals many events that short-read data missed, including insertions and complex events in repeats.
- **De novo SV rate:** Estimated roughly in the range of one new SV per several births for large (hundreds of kb) events and higher for smaller events (estimates differ by size class and method).

---

### Functional Consequences

#### Gene dosage effects

| Effect | Description | Example |
| --- | --- | --- |
| **Haploinsufficiency** | One functional copy does not produce enough product, and loss of one allele causes a phenotype | Deletion of *PMP22* causes hereditary neuropathy with liability to pressure palsies (HNPP) |
| **Triplosensitivity** | Three copies cause a phenotype | Duplication of *PMP22* causes Charcot–Marie–Tooth disease type 1A |
| **Gene dosage-sensitive networks** | Imbalance within a complex or pathway is deleterious | Gene balance hypothesis |
| **Beneficial dosage increase** | Extra copies give an advantage under selection | *AMY1* amplification, antimalarial or insecticide resistance gene amplification |

#### Other mechanisms

| Mechanism | Description |
| --- | --- |
| **Gene disruption** | A breakpoint falls within a gene, destroying it |
| **Gene fusion** | Breakpoints in two genes join them, forming a chimeric product (e.g., *BCR::ABL1*) |
| **Position effect** | Rearrangement moves a gene away from or toward regulatory elements, altering expression without changing the coding sequence (e.g., enhancer hijacking) |
| **Disruption of topologically associating domains (TADs)** | Deletions, duplications, or inversions can merge or split TADs and rewire enhancer–promoter contacts, shown for limb malformations at the *EPHA4* locus |
| **Unmasking of recessive alleles** | A deletion on one chromosome reveals a recessive point mutation on the other |
| **Meiotic problems** | Balanced translocations and inversions can cause unbalanced gametes, leading to miscarriage or affected offspring |
| **Suppression of recombination** | Inversions reduce recombination in heterozygotes, so they can maintain linked allele combinations |

#### Expected expression change

If expression scales with copy number, a deletion from 2 copies to 1 reduces expression to about 50%, and a duplication from 2 copies to 3 increases it to about 150%:

$$\text{Relative expression} \approx \frac{c}{2}$$

where $c$ is copy number. In practice, expression does not always scale linearly because of compensatory regulation, and many genes are dosage-insensitive.

**Worked Example: Dosage expectations**

A gene is expressed at 100 units per cell with two copies. A heterozygous deletion leaves one copy.

$$\text{Expected expression} \approx 100 \times \frac{1}{2} = 50 \text{ units}$$

A tandem duplication giving three copies:

$$\text{Expected expression} \approx 100 \times \frac{3}{2} = 150 \text{ units}$$

If measured values are, for instance, 75 and 125, then the gene may be subject to partial dosage compensation (an inference from the numbers, and it would require replication and tests of regulation).

---

### Human Genomic Disorders and Classic Examples

#### Recurrent rearrangements mediated by segmental duplications

| Region | Reciprocal rearrangements | Phenotypes (examples) |
| --- | --- | --- |
| **17p12 (*PMP22*)** | Duplication / Deletion | Charcot–Marie–Tooth disease type 1A / HNPP |
| **22q11.2** | Deletion (common) / Duplication | DiGeorge or velocardiofacial syndrome (22q11.2 deletion syndrome) / variable phenotypes |
| **7q11.23** | Deletion / Duplication | Williams–Beuren syndrome / 7q11.23 duplication syndrome (speech delay and other features) |
| **15q11-q13** | Deletion (parent-of-origin dependent) / Duplication | Prader–Willi or Angelman syndrome (imprinted region) / duplication-associated autism and other features |
| **17p11.2** | Deletion / Duplication | Smith–Magenis syndrome / Potocki–Lupski syndrome |
| **16p11.2** | Deletion / Duplication | Associated with neurodevelopmental conditions, with variable expressivity |
| **1q21.1** | Deletion / Duplication | Variable phenotypes including neurodevelopmental conditions |
| **Xq28 (*OPN1LW/OPN1MW*)** | Unequal crossing over or gene conversion | Red–green color vision defects |

#### Other classic examples

| Condition | Variant | Notes |
| --- | --- | --- |
| **Duchenne muscular dystrophy** | Large deletions (about 60 to 70% of cases) and duplications (about 5 to 10%) in *DMD* | The largest known human gene (about 2.2 Mb), a high rate of intragenic deletions |
| **Spinal muscular atrophy** | Deletion or conversion of *SMN1*, with copy number of the near-identical *SMN2* modifying severity | An example where copy number of a paralog modifies disease |
| **α-thalassemia** | Deletions in the α-globin cluster | Severity depends on the number of functional α-globin genes (four in a normal genome) |
| **Hemophilia A** | A recurrent inversion disrupting *F8* (intron 22 inversion), mediated by NAHR between inverted repeats | Accounts for roughly half of severe hemophilia A cases |
| **Down syndrome** | Trisomy 21 (an extra copy of a whole chromosome) | The most common viable autosomal aneuploidy |
| **Chronic myeloid leukemia** | t(9;22) reciprocal translocation forming the Philadelphia chromosome and *BCR::ABL1* fusion | Targeted by tyrosine kinase inhibitors |
| **Neuroblastoma** | *MYCN* amplification | A prognostic marker |
| **Breast cancer** | *ERBB2* (HER2) amplification | A therapeutic target |

#### Aneuploidy and chromosome-scale disorders

| Condition | Karyotype | Notes |
| --- | --- | --- |
| Down syndrome | 47,XX,+21 or 47,XY,+21 | Risk increases with maternal age. Meiotic nondisjunction is the most common cause, while Robertsonian translocations account for a smaller fraction |
| Edwards syndrome | Trisomy 18 | Severe, with high early mortality |
| Patau syndrome | Trisomy 13 | Severe, with high early mortality |
| Turner syndrome | 45,X | Monosomy X, found in females |
| Klinefelter syndrome | 47,XXY | Found in males |
| Triple X and XYY | 47,XXX and 47,XYY | Often mild or unrecognized |

**Key Points**

- Most autosomal aneuploidies are lethal in utero, and the few compatible with live birth involve small, gene-poor chromosomes (13, 18, 21).
- Many genomic disorders show **variable expressivity** and **incomplete penetrance**, so the same CNV can produce quite different phenotypes in different individuals.
- Reciprocal pairs (deletion and duplication of the same region) frequently produce **different phenotypes**, sometimes with opposite effects (for example, head size, with 16p11.2 deletion associated with larger and duplication with smaller head circumference, in published cohort studies).

---

### Structural Variants in Cancer

Cancer genomes carry somatic structural variation that is acquired during tumor evolution.

| Event | Consequence | Example |
| --- | --- | --- |
| **Oncogene amplification** | Overexpression of a growth-promoting gene | *MYCN* in neuroblastoma, *ERBB2* in breast cancer, *EGFR* in glioblastoma |
| **Tumor suppressor deletion** | Loss of growth restraint | Homozygous deletion of *CDKN2A* in many cancers |
| **Gene fusion** | Creates a chimeric oncoprotein or places a gene under a strong promoter | *BCR::ABL1*, *EML4::ALK* in lung cancer, *TMPRSS2::ERG* in prostate cancer |
| **Chromothripsis** | One-off catastrophic shattering and rejoining of chromosomes | Found in a subset of many cancer types |
| **Extrachromosomal circular DNA (ecDNA)** | Circular amplified DNA that lacks centromeres and segregates unevenly | Drives high oncogene copy numbers and tumor heterogeneity |
| **Whole-genome doubling** | Duplication of the entire genome | Common in advanced tumors |
| **Breakage-fusion-bridge cycles** | Repeated cycles of chromosome breakage that amplify regions | Amplicon formation |
| **Mobile element insertions** | Somatic L1 insertions can disrupt tumor suppressors | Reported in colorectal and other epithelial cancers |
| **Aneuploidy** | Gain or loss of whole chromosomes or arms | Widespread across tumor types |

**Key Points**

- **ecDNA** is an area of active research. It is reported to be present in a substantial fraction of cancers, and it is associated with oncogene amplification and treatment resistance (prevalence estimates vary by study and tumor type).
- Gene amplification is also a major route to **drug resistance** (e.g., *DHFR* amplification and methotrexate), and in microbes and insects.

---

### Copy Number Variation in Normal Biology and Evolution

| Example | Description |
| --- | --- |
| **Salivary amylase (*AMY1*)** | Copy number varies among humans, and populations with historically high-starch diets tend to have more copies on average. The relationship to fitness is discussed and not fully resolved |
| **Immune and chemosensory genes** | Families such as KIR, defensins (*DEFB4*), and olfactory receptors are copy-number variable |
| **Human-specific duplications** | *SRGAP2C* and *NOTCH2NL* arose from lineage-specific segmental duplications and are proposed to be involved in brain evolution (supported by cell and model-organism experiments, with human evolutionary roles still under study) |
| **Ribosomal DNA arrays** | Hundreds of tandem repeat units whose number varies among individuals |
| **Sex chromosome evolution** | Inversions on the Y chromosome and on proto-sex chromosomes suppress recombination |
| **Inversion polymorphisms and adaptation** | Inversions keep adaptive combinations of alleles together (for example, in *Drosophila*, sticklebacks, sunflowers, and seaweed flies) |
| **Chromosomal speciation** | Rearrangements such as fusions of chromosomes contribute to reproductive isolation (e.g., human chromosome 2 arose from the fusion of two ancestral ape chromosomes) |

#### Population frequency and selection

- Large deletions overlapping dosage-sensitive genes are rare in healthy populations, which indicates **purifying selection**.
- Gene-level **constraint metrics** (such as probability of loss-of-function intolerance) help predict which genes are dosage-sensitive.

---

### Detecting Copy Number and Structural Variants

```mermaid
flowchart TD
    A["Choose detection approach"] --> B{"Variant size and type"}
    B -->|"Whole chromosomes, above about 5-10 Mb"| C["Karyotype and G-banding"]
    B -->|"Targeted gene or locus"| D["FISH, MLPA, qPCR, ddPCR"]
    B -->|"Genome-wide CNVs, about 50 kb and above"| E["Chromosomal microarray (aCGH or SNP array)"]
    B -->|"Genome-wide, all classes"| F["Sequencing-based methods"]
    F --> G["Short-read WGS: read depth, paired-end, split-read, assembly"]
    F --> H["Long-read WGS: direct spanning of SVs"]
    F --> I["Optical genome mapping"]
    F --> J["Hi-C and linked reads for balanced events"]
```

#### Cytogenetic methods

| Method | Resolution | Detects | Limitations |
| --- | --- | --- | --- |
| **Karyotyping (G-banding)** | About 5 to 10 Mb | Aneuploidy, large deletions, duplications, translocations, inversions | Low resolution, needs dividing cells |
| **Fluorescence in situ hybridization (FISH)** | Roughly 50 to 200 kb (probe-dependent) | Targeted deletions, duplications, translocations, fusion genes | Only tests specific loci |
| **Spectral karyotyping (SKY) / multicolor FISH** | Several Mb | Complex translocations | Low resolution |

#### Array-based methods

- **Array comparative genomic hybridization (aCGH):** Test and reference DNA are labeled with different fluorophores and hybridized to probes. The log₂ ratio of signals indicates copy number.
- **SNP arrays:** Provide both signal intensity (copy number) and **B-allele frequency** (BAF, which indicates genotype). They detect copy-neutral loss of heterozygosity, uniparental disomy, and mosaicism, which aCGH cannot.

**Expected log₂ ratios (pure sample, diploid reference):**

| Copy number | Expected $\log_2(\text{ratio})$ | Calculation |
| --- | --- | --- |
| 0 (homozygous deletion) | Strongly negative (−∞ in theory, practically below −2) |  |
| 1 (heterozygous deletion) | −1.0 | $\log_2(1/2)$ |
| 2 (normal) | 0 | $\log_2(2/2)$ |
| 3 (duplication) | +0.58 | $\log_2(3/2)$ |
| 4 | +1.0 | $\log_2(4/2)$ |

**Worked Example: Mosaicism**

A sample with a proportion $f$ of cells carrying a heterozygous deletion has:

$$\log_2\text{ratio} = \log_2\left(\frac{2 - f}{2}\right)$$

For $f = 0.4$ (40% of cells deleted):

$$\log_2\left(\frac{2 - 0.4}{2}\right) = \log_2(0.8) \approx -0.32$$

This is a value between the expected 0 (normal) and −1.0 (fully heterozygous deletion), which indicates mosaicism. In tumor samples, purity and ploidy must be considered when interpreting copy number from such ratios.

#### Targeted quantitative methods

| Method | Principle | Use |
| --- | --- | --- |
| **Multiplex ligation-dependent probe amplification (MLPA)** | Probes ligate only when hybridized adjacent to each other on target, then are amplified with common primers. Peak heights are compared with controls | Exon-level deletions and duplications in single genes (e.g., *DMD*, *BRCA1*) |
| **Quantitative PCR (qPCR)** | Relative amplification compared with a reference locus | A small number of targets |
| **Digital droplet PCR (ddPCR)** | Partitions DNA into droplets and counts positive droplets | Precise absolute copy numbers, including high-copy loci |
| **Southern blotting** | Hybridization to digested DNA | Historical, and still used for some repeat loci |

#### Sequencing-based methods (short reads)

Short-read data allow four complementary signals.

| Signal | Principle | Detects | Limitation |
| --- | --- | --- | --- |
| **Read depth (RD)** | Coverage is proportional to copy number. Compare against expected depth in windows | Deletions, duplications, aneuploidy, CNV size and copy state | Not breakpoints at base resolution. Affected by GC bias and mappability. Does not detect balanced events |
| **Paired-end (read pair) mapping** | Read pairs that map with an abnormal distance or orientation indicate SVs | Deletions (pairs farther apart than expected), insertions, inversions, translocations, tandem duplications | Ambiguity in repeats |
| **Split reads** | A single read that maps in two pieces gives the breakpoint to base-pair resolution | Breakpoint junctions | Needs read to span the junction |
| **Local assembly** | Assemble reads around candidate regions | Novel insertions, complex events | Computationally intensive |

```plaintext
Read-pair and read-depth signatures (text only)

Normal:          ──────────────[ reads ]──────────────   expected insert size, depth = d

Deletion:        reads flank the lost region and pairs map FARTHER apart than expected;
                 depth in the lost region drops to d/2 (heterozygous) or 0 (homozygous)

Tandem dup:      pairs map in a reversed orientation order across the junction;
                 depth in the duplicated region rises to 1.5 d (one extra copy, heterozygous)

Inversion:       pairs map with the same strand orientation (both + or both −)
                 at the two breakpoints, depth unchanged

Translocation:   pairs have one end on each of two different chromosomes
```

**Worked Example: Copy number from read depth**

The median autosomal coverage is 30× for a diploid sample. A 200-kb region shows an average coverage of 45×.

$$\text{Estimated copy number} = 2 \times \frac{45}{30} = 3$$

The region is estimated to be present in three copies, consistent with a heterozygous duplication. A coverage of 15× over another region gives $2 \times 15/30 = 1$, consistent with a heterozygous deletion.

**Key Points**

- Estimates depend on **normalization** (for GC content, mappability, and batch effects) and on window size and thresholds, so calls are statistical and need orthogonal confirmation for clinical use.
- Combining read depth, read pairs, and split reads gives the most reliable short-read SV calls.

#### Long-read and other technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Long-read sequencing (PacBio HiFi, Oxford Nanopore)** | Reads of many kb (up to hundreds of kb or more for nanopore) span repeats and SV breakpoints directly | Detects insertions, complex events, and SVs in repeats, and can phase variants | Higher cost per base than short reads (changing over time). Error profiles differ between platforms |
| **Optical genome mapping** | Long labeled DNA molecules are imaged, and label patterns are compared with the reference | Detects large SVs, balanced events, and repeat copy number | Lower resolution, with no base-level sequence |
| **Hi-C and linked reads** | Proximity ligation or barcoding provides long-range linkage | Detects translocations and inversions, and aids assembly | Indirect evidence |
| **De novo assembly and pangenome graphs** | Assemble genomes and compare them against one another, representing variation in a graph | Capture variation poorly represented by a single linear reference | Active development, with tools evolving |

*Tool names, versions, and recommended parameters change quickly, so check current documentation. SV callers show substantial disagreement with each other, and combining several callers with orthogonal validation is common practice.*

#### Practical considerations

- **Reference bias:** A single linear reference genome can misrepresent regions that differ in other people. Reads from non-reference sequence can be misaligned.
- **Repeats and segmental duplications** cause mapping ambiguity, so copy number in these regions is often the hardest to resolve.
- **Heterozygous vs. homozygous** copy states, and **mosaicism**, require appropriate depth and statistical thresholds.
- **False positives:** All methods generate false positives, so orthogonal validation (for example, qPCR, MLPA, FISH, or long reads) is standard for clinical findings.

---

### Clinical Interpretation

#### Interpretation framework

A CNV found in a patient is classified using standards from the American College of Medical Genetics and Genomics (ACMG) and ClinGen. Categories mirror those for small variants.

| Category | Meaning |
| --- | --- |
| **Pathogenic** | Strong evidence that the CNV causes a clinical phenotype |
| **Likely pathogenic** | Evidence is strong, but not definitive |
| **Variant of uncertain significance (VUS)** | Insufficient or conflicting evidence |
| **Likely benign** | Evidence suggests it does not cause disease |
| **Benign** | Common in the population or without clinical consequence |

#### Factors considered

| Factor | Question asked |
| --- | --- |
| **Type and size** | Is it a deletion or duplication, and how large? Larger CNVs are more likely pathogenic |
| **Gene content** | Does it overlap known dosage-sensitive genes (e.g., ClinGen haploinsufficiency and triplosensitivity scores)? |
| **Overlap with established syndromes** | Does it match a recurrent genomic disorder region? |
| **Population frequency** | Is it seen in healthy control databases (e.g., gnomAD-SV, DGV)? Common CNVs are usually benign |
| **Inheritance** | De novo (more likely pathogenic) or inherited from an unaffected parent (less likely, though incomplete penetrance is possible) |
| **Genotype–phenotype fit** | Does the phenotype match what is known for the genes involved? |
| **Breakpoint effects** | Does a breakpoint disrupt a gene, even when the rest is apparently normal? |

**Key Points**

- A de novo CNV is more likely pathogenic than an inherited one, but **inherited CNVs can still be pathogenic** because of incomplete penetrance and variable expressivity (as with 16p11.2 and 22q11.2 variants).
- **Incidental findings:** Whole-genome and microarray tests can reveal CNVs unrelated to the reason for testing.
- Classifications can change as new data accumulate.

#### Applications in clinical practice

| Setting | Use of CNV and SV testing |
| --- | --- |
| **Neurodevelopmental conditions (developmental delay, intellectual disability, autism)** | Chromosomal microarray is commonly a first-tier test, with a diagnostic yield generally reported in the range of roughly 10 to 20% (varies by population and criteria) |
| **Prenatal diagnosis** | Karyotype, chromosomal microarray, noninvasive prenatal testing (NIPT) for common aneuploidies by sequencing cell-free DNA |
| **Cancer** | Detect fusions, amplifications, and deletions that guide targeted therapy and prognosis |
| **Carrier screening** | Detect deletions in genes such as *SMN1* |
| **Pharmacogenomics** | *CYP2D6* copy number (gene deletion or duplication) affects drug metabolism |
| **Reproductive medicine** | Preimplantation genetic testing for aneuploidy or structural rearrangements |

**Worked Example: NIPT principle**

In NIPT, cell-free DNA in maternal plasma is a mixture of maternal DNA and placental-derived fetal DNA. Suppose the fetal fraction is $f = 0.10$ (10%). If the fetus carries trisomy 21, chromosome 21 is overrepresented in the mix. Relative to a disomic reference:

$$\text{Expected chr21 dosage ratio} = \frac{(1 - f) \times 2 + f \times 3}{2} = \frac{0.9 \times 2 + 0.1 \times 3}{2} = \frac{2.1}{2} = 1.05$$

so chromosome 21 reads are expected to be about 5% above normal, a small increase that requires large read counts and careful statistics. NIPT is a **screening** test, and positive results need diagnostic confirmation (for example, by amniocentesis).

---

### Extrachromosomal DNA and Amplification

- **Gene amplification** produces many copies of a gene, either in tandem arrays on a chromosome (as **homogeneously staining regions**, HSRs) or as **extrachromosomal circular DNA** (ecDNA), which was historically called double minutes when seen cytogenetically.
- ecDNA lacks centromeres, so it segregates randomly during division, which produces cell-to-cell variation in copy number and lets tumors adapt rapidly to selective pressure.
- ecDNA can place oncogenes together with strong enhancers, driving high expression.
- Amplified copy numbers can reach tens to hundreds of copies per cell.

**Worked Example: Random segregation of ecDNA**

A cell has $n = 20$ copies of an ecDNA that is replicated to 40 copies before mitosis. If each copy segregates independently to daughter cell 1 with probability 0.5, then the number $k$ in daughter 1 follows a binomial distribution:

$$k \sim \text{Binomial}(40, 0.5), \quad \text{mean} = 20, \quad \text{SD} = \sqrt{40 \times 0.5 \times 0.5} = \sqrt{10} \approx 3.16$$

So daughters typically differ by several copies (about 20 ± 3), which produces heterogeneity in a clonal population, an effect that under selection can enrich cells with higher oncogene copy numbers. The binomial model is a simplification, as real segregation can be non-random in some cases.

---

### Population-Genetic and Evolutionary Aspects

#### Dating and frequency

- Because a given SV usually arises only once, an SV shared across populations is generally **identical by descent**, which allows haplotype-based dating and tracing. Recurrent events (such as NAHR-mediated CNVs) can arise independently and are an exception.
- SV allele frequencies are shaped by selection in much the same way as those of SNPs. Variants affecting essential genes are held at low frequency.

#### Linkage disequilibrium with SNPs

- Many common biallelic deletions are **in LD with nearby SNPs**, so they can be **tagged** and imputed from SNP arrays. Multiallelic and recurrent CNVs, and complex SVs, are poorly tagged, which is one reason their contribution to complex traits was underestimated in SNP-based GWAS.

#### Contribution to complex traits

- SVs and CNVs contribute to **common disease risk** in some settings (e.g., *C4* gene copy number and schizophrenia risk through complement activity, and *HP* and other loci), but each case requires careful validation. The overall share of heritability explained by SVs is still being studied with long-read data.
- Rare large CNVs are established contributors to neurodevelopmental and psychiatric conditions, with a combined burden that is significant but with each individual CNV conferring variable risk.

**Worked Example: Expected number of recurrent rearrangements**

If a recurrent NAHR-mediated deletion arises *de novo* at a rate of $\mu_{\text{del}} = 1 \times 10^{-5}$ per gamete per generation (an illustrative figure, as rates differ by locus), then among $N_b = 100{,}000$ births, the expected number of new events is:

$$E = 2 \times N_b \times \mu_{\text{del}}\ \text{(approximately, counting two gametes per birth)}$$

Strictly, each child derives from two gametes (one from each parent), so the expected number of children carrying a new event is about $N_b \times 2\mu_{\text{del}}$:

$$E \approx 100{,}000 \times 2 \times 10^{-5} = 2$$

The calculation illustrates how recurrent genomic-disorder deletions can show up at a measurable birth prevalence, even when each individual event is rare.

---

### Quantitative Concepts

#### Copy number state from fold change

For a sample with a fraction $f$ of cells carrying a heterozygous deletion, or a general average copy number $c$:

$$\log_2\text{ratio} = \log_2\left(\frac{c}{2}\right)$$

Rearranging gives the copy number from an observed ratio $r$:

$$c = 2 \times 2^{\log_2 r}$$

**Worked Example:** An observed $\log_2$ ratio of $+0.45$ gives

$$c = 2 \times 2^{0.45} = 2 \times 1.366 \approx 2.73$$

an average copy number of about 2.7, which is intermediate between 2 and 3, and might reflect mosaicism for a duplication (here, roughly $(2.73 - 2) = 0.73$, or about 73% of cells carrying one extra copy, under the simple assumption that affected cells carry exactly three copies).

#### Tumor purity and ploidy correction

In a tumor sample with purity $\rho$ (fraction of tumor cells) and tumor local copy number $c_t$, the observed average copy number is:

$$c_{\text{obs}} = \rho\, c_t + (1 - \rho) \times 2$$

**Worked Example:** A sample has purity $\rho = 0.6$ and shows an observed average copy number of 3.2 over a region. Solve for the tumor copy number:

$$3.2 = 0.6\, c_t + 0.4 \times 2 \;\Rightarrow\; 0.6\, c_t = 2.4 \;\Rightarrow\; c_t = 4$$

so the tumor cells carry about four copies in that region. Estimating purity and ploidy jointly is required in practice, and the solution is not always unique.

#### Detection power for read-depth methods

Under a simple Poisson model, depth in a window has a standard deviation of about $\sqrt{d}$, where $d$ is the mean count. A heterozygous deletion lowers the count by a factor of 2, so the relative separation between copy states grows with count:

$$\text{Signal-to-noise} \approx \frac{d/2}{\sqrt{d}} = \frac{\sqrt{d}}{2}$$

**Worked Example:** For a window with an expected mean of 400 reads, signal-to-noise is $\sqrt{400}/2 = 10$, so a heterozygous deletion is easily distinguished. For a window with only 16 reads, the ratio is $\sqrt{16}/2 = 2$, which makes calls unreliable. This is why smaller CNVs need larger windows or deeper sequencing. Real data show over-dispersion beyond Poisson (GC bias, batch effects), so the actual noise is higher.

---

### Structural Variants in Model Systems and Biotechnology

| Application | Description |
| --- | --- |
| **Chromosome engineering** | CRISPR-Cas9 and related tools can create targeted deletions, inversions, duplications, and translocations in cells and animals, used to model human genomic disorders |
| **Balancer chromosomes** | In *Drosophila*, inversion-bearing chromosomes suppress recombination and maintain lethal alleles in stocks |
| **Synthetic chromosomes** | The synthetic yeast genome project (Sc2.0) built redesigned chromosomes that include a system (SCRaMbLE) to induce rearrangements for studying genome plasticity |
| **Crop breeding** | Copy number and structural variation contribute to traits such as disease resistance, flowering time, and stress tolerance (examples exist in maize, wheat, and rice) |
| **Safety considerations in gene editing** | Double-strand breaks introduced by editing nucleases can produce unintended large deletions, translocations, and chromosome loss, so assessment of structural outcomes is part of safety evaluation |
| **Gene drives and copy number tools** | Rely on mobile or spreading genetic elements |

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "CNVs and SVs are the same thing." | CNVs are structural variants that change copy number. SVs also include balanced events (inversions, translocations) with no net change. |
| "SNPs are the main source of genetic differences between people." | SNPs are the most numerous variants, but SVs affect more total base pairs between two genomes. |
| "A deletion always causes disease." | Many deletions are benign common polymorphisms, and many affect dosage-insensitive regions. Pathogenicity depends on gene content, size, and inheritance. |
| "Balanced rearrangements are always harmless." | Breakpoints can disrupt genes or regulatory domains, and carriers may produce unbalanced gametes, leading to infertility or affected offspring. |
| "More copies of a gene always means more expression." | Expression often scales with copy number but may not, owing to feedback and dosage compensation. |
| "A de novo CNV is always pathogenic." | De novo status raises suspicion but does not prove causation, because some de novo CNVs are benign. |
| "Short-read sequencing finds all SVs." | Short reads miss a large share of SVs, particularly insertions and those in repeats, which long reads can detect. |
| "Aneuploidy and CNV are the same." | Aneuploidy is gain or loss of whole chromosomes, while CNVs usually refer to sub-chromosomal segments. |
| "A deletion and its reciprocal duplication cause the same phenotype." | Reciprocal rearrangements often have different (sometimes opposite) phenotypes. |
| "The 50 bp cutoff is a biological boundary." | It is a convention, and the boundary between indels and SVs is not biologically sharp. |

---

### Checkpoint Questions

**Check your understanding before moving on.**

1. How does non-allelic homologous recombination between directly oriented repeats produce both a deletion and a duplication?

   *Answer:* When two similar repeats at different positions misalign during meiotic pairing and a crossover occurs between them, one recombinant chromosome ends up with an extra copy of the intervening region (duplication) and the reciprocal recombinant lacks it (deletion).
2. What features at a breakpoint junction distinguish NAHR from NHEJ or MMEJ?

   *Answer:* NAHR breakpoints lie within long stretches of high-identity repeats (often segmental duplications) and tend to recur at the same positions in different individuals. NHEJ and MMEJ junctions show blunt ends or short microhomologies (about 0 to 20 bp) and non-recurrent breakpoints, without flanking long repeats.
3. A diploid sample sequenced at a median 40× shows 60× over a 300-kb region. What is the estimated copy number and likely state?

   *Answer:* $2 \times 60/40 = 3$, suggesting a heterozygous duplication (three copies).
4. In a SNP array, a region shows an intermediate log₂ ratio of about −0.32. What does this suggest?

   *Answer:* A value between 0 and −1.0 suggests mosaicism, with a deletion present in a fraction of cells. Solving $\log_2((2 - f)/2) = -0.32$ gives $f \approx 0.40$, about 40% of cells.
5. Why can a read-depth analysis not detect an inversion?

   *Answer:* An inversion is a balanced event with no change in DNA content, so read depth is unchanged. It is detected by read-pair orientation changes and split reads at the breakpoints, by long reads, or by optical mapping.
6. Why might the same 16p11.2 deletion cause severe disease in one person and mild features in another?

   *Answer:* Such CNVs show variable expressivity and incomplete penetrance, due to genetic background, other variants, and environment. Inheritance from an apparently unaffected parent does not exclude pathogenicity.
7. Why does ecDNA allow tumors to adapt quickly?

   *Answer:* ecDNA lacks centromeres and segregates randomly at division, producing daughter cells with varying copy numbers of oncogenes. Selection can then enrich cells with higher copy numbers, giving rapid adaptation.
8. A tumor sample has 50% purity and an observed average copy number of 3.0 in a region. What is the copy number in tumor cells?

   *Answer:* $3.0 = 0.5\,c_t + 0.5 \times 2 \Rightarrow 0.5\,c_t = 2.0 \Rightarrow c_t = 4$ copies.

---

**Conclusion**

Structural variants are genomic alterations of at least about 50 bp, including deletions, duplications, insertions, inversions, translocations, and complex rearrangements, while copy number variants are the subset that changes the number of copies of a segment. They arise through non-allelic homologous recombination between repeats, end-joining pathways, replication-based template switching, mobile element activity, and catastrophic events such as chromothripsis, and the junction sequence provides clues to which mechanism acted. Although SNPs outnumber SVs, SVs affect more base pairs per genome, and their consequences range from neutral polymorphism to gene dosage disorders, gene fusions, position effects, and disruption of regulatory domains. They underlie recurrent genomic disorders, many neurodevelopmental conditions, aneuploidy syndromes, and cancer (through amplification, deletion, fusion, and ecDNA). Detection spans karyotyping, FISH, microarrays, MLPA, short-read and long-read sequencing, and optical mapping, each with different resolution and blind spots, and clinical interpretation integrates size, gene content, population frequency, inheritance, and phenotype.

**Related Topics**

- Non-allelic homologous recombination and genomic disorders
- Gene duplication and divergence
- Aneuploidy, meiotic nondisjunction, and chromosome segregation
- Chromothripsis, ecDNA, and cancer genome evolution
- Long-read sequencing and pangenome graphs
- Chromosomal microarray and cytogenetics
- Gene dosage, haploinsufficiency, and dosage compensation
- Topologically associating domains and enhancer hijacking
- Transposable elements and mobile element insertions
- Clinical variant classification (ACMG/ClinGen) for CNVs
- Noninvasive prenatal testing and cell-free DNA analysis
- Genome editing and unintended structural outcomes