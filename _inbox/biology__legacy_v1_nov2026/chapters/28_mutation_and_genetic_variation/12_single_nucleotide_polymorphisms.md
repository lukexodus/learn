## Single Nucleotide Polymorphisms


### Prerequisites

Each term below is defined briefly before the main content builds on it.

| Prerequisite | One-to-two-sentence refresher |
| --- | --- |
| **DNA structure and base pairing** | DNA is a double helix built from four nucleotides: adenine (A), thymine (T), guanine (G), and cytosine (C). A pairs with T and G pairs with C, so a change at one position changes the pair at that position on both strands. |
| **Point mutation** | A change of a single nucleotide. A transition swaps a purine for a purine (A↔G) or a pyrimidine for a pyrimidine (C↔T). A transversion swaps a purine for a pyrimidine or the reverse. |
| **Alleles, loci, and genotypes** | A locus is a position in the genome, and an allele is a version of the sequence at that locus. A diploid individual has two alleles per autosomal locus. If they match the person is homozygous, and if they differ the person is heterozygous. |
| **Allele frequency** | The proportion of all copies of a locus in a population that carry a given allele. For a two-allele site, the frequencies are written $p$ and $q$ with $p + q = 1$. |
| **Hardy–Weinberg equilibrium** | In a large, randomly mating population without selection, mutation, migration, or drift, genotype frequencies are $p^2$, $2pq$, and $q^2$. Departures from these proportions can indicate real biology or genotyping error. |
| **Genetic code and codon structure** | Three nucleotides (a codon) specify one amino acid, and the code is redundant. A change in the third codon position often leaves the amino acid unchanged. |
| **Meiosis and recombination** | Crossing over shuffles alleles between homologous chromosomes. Nearby variants are less likely to be separated, so they tend to be inherited together. |
| **Germline vs. somatic mutation** | Germline mutations arise in gametes or their precursors and can be inherited. Somatic mutations arise in body cells and are not passed to offspring. Only germline-derived variants become population polymorphisms. |

We need these first because an SNP is defined by a population-level allele frequency at a single nucleotide position, and its inheritance, effects, and detection all depend on alleles, genotypes, recombination, and the genetic code.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| **Single nucleotide polymorphism (SNP)** | A single-base-pair position in the genome at which two or more alleles are present in a population, conventionally with the less common allele at a frequency of at least 1%. |
| **Single nucleotide variant (SNV)** | A single-base difference from a reference sequence, without any frequency requirement. A rare variant is an SNV but is not conventionally called an SNP. |
| **Minor allele frequency (MAF)** | The frequency of the less common allele at a site in a given population. |
| **Common, low-frequency, and rare variants** | A common convention is: common (MAF of at least 5%), low-frequency (MAF 1% to 5%), rare (MAF below 1%). Thresholds vary between studies. |
| **Biallelic and multiallelic site** | A site with two alleles in the sample, or with more than two. Most SNPs are biallelic. |
| **Reference allele and alternate allele** | The reference allele matches the reference genome sequence. The alternate allele differs from it. The reference allele is not necessarily the major allele. |
| **rsID** | A reference SNP identifier of the form rs followed by digits (for example, rs334), assigned by the dbSNP database. |
| **Haplotype** | A set of alleles at nearby loci that are inherited together on a single chromosome. |
| **Linkage disequilibrium (LD)** | A non-random association between alleles at different loci. |
| **Tag SNP** | An SNP chosen because it is in strong LD with other variants and can stand in for them. |
| **Genotyping** | Determining which alleles an individual carries at known variant sites. |
| **Imputation** | Statistical inference of unmeasured genotypes using haplotype reference panels. |

**Key Points**

- The 1% threshold is a **convention**, not a biological boundary. Sources differ in how strictly they apply it.
- An SNP is a property of a **population**, whereas a variant seen in one individual is simply a variant.
- SNPs are the most abundant form of genetic variation in humans.
- The term "SNP" is sometimes used loosely to cover any single-base variant, but SNV is the more accurate term when no frequency criterion is applied.

---

### Types of Single-Base Changes

#### Substitution classes

There are 12 possible directed substitutions, which collapse to six classes when strand is ignored.

| Class (strand-collapsed) | Type | Notes |
| --- | --- | --- |
| A↔G (equivalent T↔C) | Transition | Purine↔purine or pyrimidine↔pyrimidine |
| C↔T (equivalent G↔A) | Transition | Includes CpG deamination changes |
| A↔C (equivalent T↔G) | Transversion |  |
| A↔T | Transversion |  |
| C↔G | Transversion |  |
| G↔T (equivalent C↔A) | Transversion |  |

Transitions are about **twice as frequent** as transversions in human polymorphism data, giving a transition-to-transversion ratio (Ts/Tv) of about 2.0 to 2.1 for genome-wide common variants. Random substitution would give a ratio of 0.5, because there are 4 transversion types and 2 transition types among the 6 strand-collapsed changes in the simplified counting.

```plaintext
Substitution classes (text only)

   Purines:       A  ◄────── transition ──────►  G
                  │ ╲                         ╱ │
                  │  ╲   transversions (4)   ╱  │
                  │   ╲                     ╱   │
   Pyrimidines:   T  ◄────── transition ──────►  C
```

#### Functional classification by location

| Location | Category | Possible effect |
| --- | --- | --- |
| **Coding, synonymous** | Silent | No amino acid change, although it can affect splicing, mRNA stability, or translation speed |
| **Coding, nonsynonymous (missense)** | Amino acid substitution | Can change protein function, from negligible to severe |
| **Coding, nonsense** | Stop-gained | Premature stop codon, usually causing loss of function |
| **Coding, stop-lost** | Extension | Protein with an extra C-terminal tail |
| **Splice site** | Splice-disrupting | Exon skipping or intron retention |
| **5' UTR or 3' UTR** | Regulatory | Changes in translation efficiency, mRNA stability, or microRNA binding |
| **Promoter, enhancer, or other cis-regulatory element** | Regulatory | Changes in transcription factor binding and expression |
| **Intronic or intergenic** | Often neutral | Some affect regulation, and many serve only as markers |

**Worked Example: Effect of a substitution on a codon**

The codon GAG encodes glutamic acid (Glu). Consider three single-base changes:

| Change | New codon | Amino acid | Class |
| --- | --- | --- | --- |
| GAG → GAA | GAA | Glu | Synonymous (no change) |
| GAG → GTG | GTG | Valine (Val) | Missense |
| GAG → TAG | TAG | Stop | Nonsense |

The GAG → GTG change is the one at the sixth codon of the β-globin gene (*HBB*) that causes sickle cell disease (Glu6Val, SNP rs334). It illustrates that a single-nucleotide change can alter protein behavior, as the valine allows hemoglobin molecules to polymerize under low oxygen.

---

### Origin of SNPs

SNPs begin as **new germline mutations** and then spread or disappear through drift and selection.

#### Mutational sources

- **Replication errors** that escape proofreading and mismatch repair.
- **Spontaneous deamination of methylated cytosine** at CpG dinucleotides. 5-methylcytosine deaminates to thymine, giving a C→T transition. CpG sites mutate roughly **10 to 15 times faster** than other sites, so CpG-associated SNPs are over-represented among transitions.
- **Oxidative damage and other endogenous damage** that is misrepaired.
- **Exogenous mutagens** acting on germ cells (a small contribution in humans).

#### Rate

The human germline point-mutation rate is approximately $1.2 \times 10^{-8}$ per base pair per generation, so each newborn carries on the order of 50 to 80 new single-nucleotide mutations (values depend on parental age and method).

#### Biallelic nature

Because a given site mutates rarely, a second mutation at the same site is unlikely over short evolutionary times. Most SNPs therefore have **two alleles**, which follows from the **infinite-sites** model (each new mutation occurs at a previously unmutated site). The model is an approximation. CpG sites and other hypermutable positions violate it, and multiallelic sites do occur.

**Worked Example: Expected number of new mutations per generation**

For a diploid genome of about $6.2 \times 10^{9}$ base pairs and $\mu = 1.2 \times 10^{-8}$:

$$U = \mu \times G = (1.2 \times 10^{-8}) \times (6.2 \times 10^{9}) \approx 74$$

so roughly 74 new single-nucleotide mutations per child are expected on average.

#### Fate of a new variant

- A new neutral variant in a diploid population of effective size $N_e$ starts at frequency $1/(2N)$ and fixes with probability about $1/(2N)$. Most are lost.
- A neutral variant that does reach high frequency takes on the order of $4N_e$ generations to fix (the standard neutral result), and variants at intermediate frequency tend to be older than rare ones.
- **Deleterious** variants are kept at low frequency by purifying selection, which is why rare variants are enriched for functional damage.
- **Beneficial** variants can rise rapidly (a selective sweep), reducing nearby variation.

```mermaid
flowchart TD
    A["New germline point mutation"] --> B{"Fitness effect"}
    B -->|"Strongly deleterious"| C["Removed quickly by purifying selection"]
    B -->|"Neutral or nearly neutral"| D["Drift: most are lost, a few reach polymorphic frequencies"]
    B -->|"Beneficial"| E["Positive selection: rise in frequency, possible sweep"]
    D --> F["Polymorphism (SNP) segregating in the population"]
    E --> F
    E --> G["Fixation: becomes a species difference"]
    D --> G
    F --> H["Shared on haplotypes; detectable by LD with neighbors"]
```

---

### Abundance and Distribution in the Human Genome

| Quantity | Approximate value | Notes |
| --- | --- | --- |
| Heterozygous sites between two unrelated people | About 1 per 1,000 base pairs (roughly 3 to 4 million differences from the reference per genome) | Often cited as 0.1% difference |
| Nucleotide diversity ($\pi$) in humans | About $1 \times 10^{-3}$ | Higher in African populations, lower in populations outside Africa |
| Known variant sites in public databases | Hundreds of millions of sites catalogued | The catalog keeps growing as more genomes are sequenced |
| Proportion of variants that are rare | The large majority of catalogued variants are rare | Reflects recent human population expansion and purifying selection |
| Coding-region variation | Around 1 to 2% of the genome is coding, but a typical genome carries roughly 10,000 to 12,000 nonsynonymous variants | Counts depend on reference and annotation |

**Key Points**

- Humans have **low genetic diversity** compared with many other species, which is consistent with a modest long-term effective population size (on the order of $10^4$).
- African populations carry more genetic diversity and have shorter LD blocks. Populations outside Africa carry, to a large extent, a subset of that variation because of founder effects in out-of-Africa migrations.
- Between-population differences exist mainly in **allele frequencies** and not in the presence of population-specific alleles. Most common variants are shared among continental groups.

#### Relationship between diversity and effective population size

Under neutrality at equilibrium:

$$\theta = 4 N_e \mu$$

where $\theta$ approximates nucleotide diversity per site. If $\pi \approx 1.0 \times 10^{-3}$ and $\mu = 1.2 \times 10^{-8}$:

$$N_e = \frac{\theta}{4\mu} = \frac{1.0 \times 10^{-3}}{4 \times 1.2 \times 10^{-8}} \approx 2.1 \times 10^{4}$$

This estimate is sensitive to the value of $\mu$ used, and it reflects long-term history, including bottlenecks, and not present-day census size.

---

### Allele Frequencies and Population Genetics

#### Calculating allele frequency from genotypes

For a biallelic SNP with alleles A and a, and genotype counts $n_{AA}$, $n_{Aa}$, $n_{aa}$ in $N$ diploid individuals:

$$p = \frac{2n_{AA} + n_{Aa}}{2N}, \qquad q = 1 - p$$

**Worked Example: Allele frequency**

In a sample of 500 people, the genotype counts at an SNP are $n_{AA} = 320$, $n_{Aa} = 150$, $n_{aa} = 30$.

$$p = \frac{2(320) + 150}{2(500)} = \frac{790}{1000} = 0.79, \qquad q = 0.21$$

The minor allele is *a*, with MAF = 0.21, so this variant is common.

#### Testing Hardy–Weinberg equilibrium

Expected genotype counts under HWE:

| Genotype | Expected frequency | Expected count (N = 500) |
| --- | --- | --- |
| AA | $p^2 = 0.6241$ | 312.05 |
| Aa | $2pq = 0.3318$ | 165.90 |
| aa | $q^2 = 0.0441$ | 22.05 |

Chi-square statistic:

$$\chi^2 = \sum \frac{(O - E)^2}{E} = \frac{(320 - 312.05)^2}{312.05} + \frac{(150 - 165.90)^2}{165.90} + \frac{(30 - 22.05)^2}{22.05}$$



$$\chi^2 \approx 0.203 + 1.524 + 2.866 = 4.59$$

With 1 degree of freedom (3 genotype classes minus 1 minus 1 estimated parameter), the critical value at $\alpha = 0.05$ is 3.84, so $4.59$ indicates a **significant deviation** from HWE ($p \approx 0.03$). Here the heterozygotes are in deficit. Possible causes include population structure, inbreeding, genotyping error (for instance, heterozygotes called as homozygotes), or selection. In genotyping quality control, sites with extreme HWE deviation are often removed, and the choice of threshold is a matter of judgment that depends on the study design.

#### Expected heterozygosity

$$H = 2pq$$

is the probability that a randomly drawn person is heterozygous. It reaches a maximum of 0.5 when $p = q = 0.5$. SNPs with high MAF are more informative for mapping and ancestry applications.

#### Population differentiation

The fixation index $F_{ST}$ measures the proportion of genetic variance due to differences between populations:

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

where $H_T$ is the expected heterozygosity in the total population and $H_S$ is the average expected heterozygosity within subpopulations.

**Worked Example: $F_{ST}$ at one SNP**

Two equal-sized populations have allele frequencies $p_1 = 0.80$ and $p_2 = 0.40$.

- Within each population, $H_1 = 2(0.8)(0.2) = 0.32$ and $H_2 = 2(0.4)(0.6) = 0.48$, so $H_S = 0.40$.
- The pooled frequency is $\bar{p} = 0.60$, so $H_T = 2(0.6)(0.4) = 0.48$.

$$F_{ST} = \frac{0.48 - 0.40}{0.48} \approx 0.167$$

This is a high value for a single SNP in humans, where genome-wide average $F_{ST}$ among continental groups is typically on the order of 0.1 or lower (reported values depend on populations and markers). Loci under local selection, such as the lactase persistence region and skin pigmentation genes, tend to be high outliers.

---

### Linkage Disequilibrium and Haplotypes

#### Concept

Alleles at nearby SNPs are inherited together because recombination rarely separates them. This non-random association is LD.

#### Measures

For two biallelic loci with alleles A/a and B/b, let $p_{AB}$ be the frequency of the haplotype carrying A and B. The raw disequilibrium coefficient is:

$$D = p_{AB} - p_A p_B$$

The commonly used normalized measures are $D'$ (scaled by its maximum possible value) and $r^2$:

$$r^2 = \frac{D^2}{p_A (1-p_A)\, p_B (1-p_B)}$$

$r^2$ is the squared correlation between the alleles at the two loci. A value of 1 means one SNP perfectly predicts the other.

**Worked Example: Computing $D$ and $r^2$**

Suppose $p_A = 0.6$, $p_B = 0.5$, and the haplotype frequency is $p_{AB} = 0.45$.

$$D = 0.45 - (0.6)(0.5) = 0.45 - 0.30 = 0.15$$



$$r^2 = \frac{(0.15)^2}{(0.6)(0.4)(0.5)(0.5)} = \frac{0.0225}{0.06} = 0.375$$

Thus the two SNPs are in moderate LD. One SNP explains about 37.5% of the variance in the other.

#### Decay of LD

Without selection or other forces, LD between two loci declines each generation by a factor of $(1 - c)$, where $c$ is the recombination fraction between them:

$$D_t = D_0 (1 - c)^t$$

**Worked Example: LD decay**

Two loci with $c = 0.01$ (about 1 cM apart) begin with $D_0 = 0.15$. After $t = 50$ generations:

$$D_{50} = 0.15 \times (0.99)^{50} \approx 0.15 \times 0.605 \approx 0.091$$

LD declines slowly for tightly linked sites, so it provides information about population history over many generations.

#### Haplotype blocks

- In human data, the genome shows regions of high LD ("blocks") separated by narrower regions with elevated recombination (**recombination hotspots**, often directed by the PRDM9 protein in humans).
- Block structure varies by population. Blocks are shorter in African populations (older population, more historical recombination) than in non-African populations.
- Block definitions depend on the algorithm and threshold used, and the idea of sharp blocks is an approximation of a more continuous pattern.

#### Tag SNPs and imputation

- Because of LD, genotyping a subset of SNPs (tag SNPs) can capture much of the information about the rest. This principle underlies genotyping arrays.
- **Imputation** uses haplotype reference panels (such as large sequenced cohorts) to predict untyped variants in study samples. Accuracy is higher for common variants and for populations well represented in the reference panel, and lower for rare variants and underrepresented populations.

```plaintext
Tag SNP concept (text only)

Haplotypes observed in a region (alleles at five SNPs):

          SNP1  SNP2  SNP3  SNP4  SNP5
  Hap 1:   A     G     C     T     A
  Hap 2:   A     G     C     T     G
  Hap 3:   T     C     G     T     A
  Hap 4:   T     C     G     A     A

SNP1, SNP2, SNP3 co-vary perfectly (r^2 = 1): genotyping SNP1 alone
predicts SNP2 and SNP3 → SNP1 is a tag SNP for the group.
SNP4 and SNP5 each add independent information.
```

---

### Detecting and Genotyping SNPs

#### Discovery

| Method | Principle | Notes |
| --- | --- | --- |
| **Whole-genome sequencing (WGS)** | Sequence the entire genome, align reads to a reference, and call differences | Comprehensive, including rare and novel variants |
| **Whole-exome sequencing (WES)** | Capture and sequence the coding regions (about 1 to 2% of the genome) | Cost-efficient for coding variants, misses most regulatory variants |
| **Targeted panels** | Sequence selected genes or regions at high depth | Used in clinical testing |
| **Array-based discovery** | Hybridize DNA to probes representing known variants | Only detects pre-specified sites |

#### Variant calling from sequencing

1. **Align** reads to a reference genome.
2. **Mark duplicates and recalibrate** base qualities (in many pipelines).
3. **Call variants** by comparing the pileup of reads at each position with the reference, using probabilistic genotype models.
4. **Filter** by quality, depth, strand bias, mapping quality, and other metrics.
5. **Annotate** the effect on genes and proteins.

At a heterozygous site in a diploid genome with sufficient depth, about half of the reads should carry each allele.

**Worked Example: Interpreting read counts**

At a position, 60 reads cover the site: 31 show the reference base G and 29 show A.

$$\text{VAF} = \frac{29}{60} \approx 0.48$$

The variant allele fraction is near 0.5, consistent with a heterozygous germline SNP (G/A). If instead 60 of 60 reads showed A, the genotype would be A/A (homozygous alternate). If only 4 of 60 reads showed A (VAF ≈ 0.07), the variant would more likely be an error, a somatic variant, or mosaicism, and would need further evidence.

Calling accuracy depends on read depth, base and mapping quality, and genome context. Repetitive regions and regions with paralogous copies are error-prone, and tools and recommended thresholds change over time, so check current documentation.

#### Genotyping technologies

| Technology | Principle | Typical use |
| --- | --- | --- |
| **SNP arrays (microarrays)** | Allele-specific probes on beads or chips distinguish alleles by hybridization and single-base extension | Genome-wide association studies, ancestry testing, large cohorts. Roughly hundreds of thousands to millions of markers per array |
| **TaqMan allele-specific qPCR** | Two fluorescent probes, each specific for one allele, are used in a real-time PCR | Genotyping one or a few SNPs in many samples |
| **PCR-RFLP** | A SNP that creates or destroys a restriction site produces different fragment patterns after enzyme digestion | Low-throughput, historically important |
| **Allele-specific PCR (ARMS)** | Primers whose 3' end matches one allele amplify only that allele | Simple, targeted assays |
| **Sanger sequencing** | Chain-termination sequencing of a PCR product | Confirmation of variants |
| **Mass-spectrometry-based genotyping** | Measures the mass of extension products | Multiplexed assays |
| **High-resolution melting analysis** | Differences in DNA melting curve due to sequence | Low-cost screening |

**Worked Example: PCR-RFLP**

The sickle cell mutation (GAG → GTG) in *HBB* destroys a restriction site recognized by the enzyme MstII (CCTNAGG). Genotyping a PCR amplicon spanning the site:

| Genotype | Fragment pattern after MstII digestion |
| --- | --- |
| Normal (AA) | Two smaller fragments (site present, amplicon cut) |
| Carrier (AS) | Three bands: uncut and cut fragments |
| Sickle cell disease (SS) | One larger fragment (site lost, amplicon uncut) |

The heterozygote shows all three bands because it carries one allele with the site and one without.

---

### Databases and Nomenclature

| Resource | Content |
| --- | --- |
| **dbSNP** | Archive of short variants, with rsIDs, allele frequencies, and annotations |
| **1000 Genomes Project** | Sequenced genomes from many populations, used as a reference panel for LD and imputation |
| **gnomAD** | Aggregated exome and genome data from large cohorts, with population-specific allele frequencies, widely used to assess variant rarity |
| **ClinVar** | Public archive of reports on the clinical significance of variants |
| **GWAS Catalog** | Curated list of published genome-wide association results |
| **Ensembl VEP and similar annotation tools** | Predict the consequence of variants on genes and transcripts |

*Database contents and versions change over time, so check the current release.*

#### HGVS nomenclature

The Human Genome Variation Society (HGVS) provides standard names for variants.

| Example | Meaning |
| --- | --- |
| `c.20A>T` | At coding DNA position 20 of the reference transcript, A is replaced by T |
| `p.Glu6Val` | At protein position 6, glutamic acid is replaced by valine |
| `g.5227002T>A` | Substitution at a genomic position on a stated reference sequence |

Coordinates depend on the **reference genome build** (for example, GRCh37 vs. GRCh38) and the **transcript version**, so both must be stated to avoid ambiguity. The same SNP can have different positions in different builds.

---

### SNPs and Disease

#### Monogenic (Mendelian) disease

Some single nucleotide changes cause disease with high penetrance.

| Disease | Gene | Change | Notes |
| --- | --- | --- | --- |
| Sickle cell disease | *HBB* | Glu6Val (GAG→GTG) | Autosomal recessive. The carrier state confers partial protection against severe malaria, an example of balancing selection (heterozygote advantage) |
| Cystic fibrosis | *CFTR* | Many variants, including point mutations | The most common variant, ΔF508, is a 3-bp deletion and not a single nucleotide change |
| Phenylketonuria | *PAH* | Many missense and splice variants | Autosomal recessive |
| Familial hypercholesterolemia | *LDLR*, *APOB*, *PCSK9* | Missense, nonsense, and other variants | Autosomal dominant forms |
| Marfan syndrome | *FBN1* | Many missense and nonsense variants | Autosomal dominant |

#### Complex traits and genome-wide association studies (GWAS)

Most common diseases and quantitative traits (height, type 2 diabetes, coronary artery disease, schizophrenia) are **polygenic**, influenced by many variants of small effect plus environment.

**GWAS design:**

1. Genotype hundreds of thousands to millions of SNPs (typically on an array, then imputed) in many cases and controls (or in a quantitative-trait cohort).
2. For each SNP, test for association between genotype and phenotype, adjusting for covariates such as age, sex, and ancestry.
3. Declare significance at a stringent threshold. The conventional **genome-wide significance** threshold is $p < 5 \times 10^{-8}$, which corrects for roughly one million independent common-variant tests.
4. Replicate in independent cohorts.

$$\frac{0.05}{10^{6}} = 5 \times 10^{-8}$$

**Effect size measures:**

- For case-control studies, the **odds ratio (OR)** for carrying an allele. Most common-variant effects have ORs of about 1.05 to 1.3.
- For quantitative traits, the **regression coefficient** ($\beta$), in trait units per allele.

**Worked Example: Odds ratio from a 2×2 table**

|  | Risk allele carriers | Non-carriers |
| --- | --- | --- |
| Cases | 600 | 400 |
| Controls | 500 | 500 |

$$\text{OR} = \frac{600 \times 500}{400 \times 500} = \frac{300{,}000}{200{,}000} = 1.5$$

Carriers have 1.5 times the odds of being a case. An OR of 1.5 is larger than typical for GWAS common variants. A confidence interval and a significance test are needed before interpreting any single result.

**Key Points**

- **Association is not causation.** The associated SNP is often a **tag** for a nearby causal variant through LD, so fine-mapping and functional experiments are needed to find the causal variant.
- Most GWAS signals lie in **non-coding** regions and are thought to affect gene regulation. Linking them to target genes is an active area of work.
- **Population stratification** (differences in ancestry between cases and controls) can create false associations. It is addressed by principal-component adjustment, mixed models, or family-based designs.
- GWAS samples have historically been dominated by individuals of European ancestry, so effect estimates and predictive scores often transfer less well to other ancestries. This is a recognized limitation.

#### Heritability and polygenic scores

- **SNP heritability** is the proportion of phenotypic variance explained by the additive effect of common SNPs. For many traits it is lower than the heritability estimated from twin studies, a gap sometimes called **missing heritability**. Proposed contributors include rare variants, structural variants, gene–gene and gene–environment interactions, and many small-effect variants not yet detected. The relative contribution of each is still under study.
- A **polygenic score (PGS or PRS)** sums the effects of many SNPs:

$$\text{PGS}_i = \sum_{j=1}^{m} \hat{\beta}_j \, x_{ij}$$

where $x_{ij} \in \{0, 1, 2\}$ is the number of effect alleles at SNP $j$ carried by person $i$, and $\hat{\beta}_j$ is the estimated effect size. Predictive power is typically modest for most complex traits and varies by ancestry, so clinical use is under evaluation.

**Worked Example: Computing a toy polygenic score**

Three SNPs with effect sizes $\hat{\beta} = 0.10, 0.05, 0.20$ and a person's allele counts $x = 2, 1, 0$:

$$\text{PGS} = (0.10)(2) + (0.05)(1) + (0.20)(0) = 0.25$$

Real scores combine thousands to millions of variants, and the numbers here are illustrative only.

---

### SNPs in Pharmacogenomics

SNPs affect how people respond to drugs, either through drug metabolism, transport, or targets.

| Gene | Variant (example) | Effect | Clinical relevance |
| --- | --- | --- | --- |
| *CYP2C19* | *2 and *3 loss-of-function alleles | Reduced activation of clopidogrel | Poor metabolizers may have reduced antiplatelet effect, and testing is considered in some settings |
| *CYP2D6* | Alleles with loss of function, and gene duplications | Variable metabolism of codeine, tamoxifen, and many antidepressants | Ranges from poor to ultrarapid metabolizers (copy number also matters here, not just SNPs) |
| *TPMT* and *NUDT15* | Loss-of-function alleles | Reduced inactivation of thiopurines (azathioprine, mercaptopurine) | Dose reduction guidance to avoid severe myelosuppression |
| *HLA-B*57:01* | Risk allele | Hypersensitivity to abacavir | Screening before treatment is standard practice |
| *HLA-B*15:02* | Risk allele | Carbamazepine-induced severe skin reactions in some Asian populations | Screening recommended in relevant populations |
| *VKORC1* and *CYP2C9* | Variants | Warfarin dose requirement | Included in some dosing algorithms |
| *SLCO1B1* | Reduced-function variant | Increased risk of statin-associated muscle symptoms | Considered in statin selection |

**Key Points**

- Many pharmacogenomic variants are defined by **star (*) alleles**, which are named haplotypes combining several variants. They are not single SNPs in all cases.
- Clinical guidelines from consortia such as CPIC and DPWG describe how to act on pharmacogenetic results. Recommendations are updated, so check current versions.

---

### SNPs in Evolution and Population History

| Application | Principle |
| --- | --- |
| **Ancestry inference** | Differences in allele frequency between populations allow estimation of the ancestry proportions of an individual using ancestry-informative markers. Estimates depend on the reference panel |
| **Population structure** | Principal component analysis of genome-wide SNP data often recovers geographic patterns among populations |
| **Demographic history** | The distribution of allele frequencies and LD patterns (the site frequency spectrum) is used to infer past population sizes, bottlenecks, and expansions |
| **Detecting natural selection** | Selective sweeps reduce diversity and increase LD around a favored variant. Tests include $F_{ST}$ outliers, extended haplotype homozygosity (EHH), and Tajima's D |
| **Archaic introgression** | Segments of Neanderthal and Denisovan origin in non-African genomes are identified by shared SNP haplotypes |
| **Molecular clock** | Neutral substitutions accumulate at a rate related to the mutation rate, allowing divergence dating |
| **Forensics and kinship** | SNP panels are used for individual identification and relationship testing, complementing short tandem repeats |

**Example: Lactase persistence**

- Most mammals, and many human populations, lose the ability to digest lactose after weaning. In some populations with a history of dairy farming, lactase expression persists into adulthood.
- Several SNPs upstream of the *LCT* gene (in an enhancer region within the neighboring *MCM6* gene) are associated with persistence. A well-known variant in Europeans is -13910 C>T (rs4988235). Different variants occur in some African and Middle Eastern populations, which is consistent with **convergent evolution**.
- Strong signals of recent positive selection are detected around this region, which is consistent with a selective advantage in dairy-consuming populations (the strength and timing of selection are still discussed).

**Tajima's D (summary):**

$$D_T = \frac{\pi - \theta_W}{\sqrt{\text{Var}(\pi - \theta_W)}}$$

compares two estimators of diversity: $\pi$ (average pairwise differences) and $\theta_W$ (based on the number of segregating sites). Negative values suggest an excess of rare variants (consistent with a sweep or population expansion), and positive values suggest an excess of intermediate-frequency variants (consistent with balancing selection or a bottleneck). Demographic history confounds the interpretation, so the statistic is not a stand-alone proof of selection.

---

### Functional Interpretation of SNPs

#### Predicting effects

| Approach | Description | Limitation |
| --- | --- | --- |
| **Conservation-based scores** | Variants at highly conserved positions are more likely to be harmful (e.g., GERP, phyloP) | Conservation does not always imply function |
| **Protein-effect predictors** | Tools such as SIFT and PolyPhen-2 and newer machine-learning predictors estimate whether a missense change is damaging | Predictions are imperfect and tools disagree for some variants |
| **Integrative scores** | Combine many annotations (e.g., CADD) | Scores are relative and not a diagnosis |
| **Splicing predictors** | Predict effects on splice sites and exons | Need experimental validation |
| **Regulatory annotation** | Overlap with chromatin accessibility, histone marks, and transcription factor binding data | Cell-type specificity matters |

#### Experimental evidence

- **Expression quantitative trait loci (eQTLs):** SNPs whose genotype correlates with the expression level of a gene. They link non-coding variants to target genes.
- **Massively parallel reporter assays (MPRAs):** test thousands of variants for effects on regulatory activity.
- **Genome editing (CRISPR base editing or prime editing):** introduces a specific SNP into cells or animal models to test its effect directly.
- **Deep mutational scanning:** measures the effect of many possible amino acid substitutions in a protein.

**Worked Example: Evaluating a candidate variant**

A GWAS signal for a trait identifies an intronic SNP of unknown function.

1. **LD check:** list all variants in strong LD ($r^2 > 0.8$) with the lead SNP, since any of them could be causal.
2. **Annotation:** see which of them overlap a regulatory element active in a trait-relevant cell type.
3. **eQTL colocalization:** test whether the same variant explains both the GWAS signal and the change in expression of a nearby gene.
4. **Functional assay:** test candidate variants in a reporter assay or edit them in cells.
5. **Interpretation:** a candidate is supported when the pieces of evidence agree, but the conclusion remains probabilistic, not certain.

---

### Clinical Interpretation Framework

Variants found in clinical sequencing are classified using standardized criteria.

| Category | Meaning |
| --- | --- |
| **Pathogenic** | Evidence is strong that the variant causes disease |
| **Likely pathogenic** | Evidence is strong, but short of definitive |
| **Variant of uncertain significance (VUS)** | Evidence is insufficient or conflicting |
| **Likely benign** | Evidence suggests it does not cause disease |
| **Benign** | Evidence is strong that it does not cause disease |

These five tiers follow the framework of the American College of Medical Genetics and Genomics (ACMG) and the Association for Molecular Pathology (AMP). The criteria combine population frequency (a variant too common in the general population to cause a rare disease is likely benign), segregation in families, computational predictions, functional data, and case observations.

**Key Points**

- Classifications **can change** as evidence accumulates, and VUS are common, particularly in people from groups underrepresented in reference databases.
- A variant being rare is not by itself evidence that it is pathogenic. Every person carries many rare variants.
- Allele frequency data from large reference databases are a strong tool for **ruling out** pathogenicity for a rare dominant or recessive disease.

---

### Special Topics

#### Synonymous SNPs are not always silent

- Synonymous changes can alter splicing signals (exonic splicing enhancers), mRNA secondary structure, microRNA binding, or the rate of translation, which can affect protein folding. Documented examples of functionally relevant synonymous variants exist, but they are a small subset of all synonymous SNPs.

#### CpG-driven variation

- Because methylated CpG sites mutate quickly, SNPs are enriched at CpG dinucleotides. Regions rich in CpG (and many disease-associated *de novo* mutations in dominant disorders) show this pattern. This is also why CpG variants may be **recurrent**, appearing independently in different lineages.

#### Mitochondrial DNA SNPs and haplogroups

- Mitochondrial DNA is inherited maternally and does not recombine. Its SNPs define **haplogroups** (for example, L, M, N, and their descendants) that are used to trace maternal lineage and population history.
- Y-chromosome SNPs likewise define paternal haplogroups, because most of the Y chromosome does not recombine.

#### Rare variants and burden tests

- Rare variants have too low a frequency for single-variant GWAS to reach power. **Gene-based burden tests** aggregate rare, putatively damaging variants within a gene and test for association with the phenotype. This approach is widely used in exome sequencing studies.

#### SNPs versus other variation

| Variant type | Typical size | Relative number per genome | Notes |
| --- | --- | --- | --- |
| **SNPs/SNVs** | 1 bp | Millions | Most numerous |
| **Small indels** | 1 to 50 bp | Hundreds of thousands | Second most numerous by count |
| **Structural variants** | At least 50 bp, up to megabases | Thousands to tens of thousands | Affect more total bases than SNPs in some analyses |
| **Short tandem repeats** | Repeat units of 1 to 6 bp | Hundreds of thousands of loci | Highly mutable |

Although SNPs are the most numerous, **structural variants** can account for a comparable or larger number of differing base pairs between two genomes, according to long-read sequencing studies, and often have larger per-variant effects.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "An SNP is any mutation." | An SNP is a single-base variant that is present at appreciable frequency in a population, and it is conventionally defined as at least 1%. A single-base change seen in a patient or at lower frequency is better called an SNV. |
| "The associated SNP in a GWAS is the causal variant." | It is often a marker in LD with the causal variant. Fine-mapping and functional tests are required. |
| "An SNP in a coding region always changes the protein." | Synonymous SNPs leave the amino acid unchanged, though they can still have regulatory effects in some cases. |
| "The reference allele is the normal or healthy allele." | The reference is simply the base in the reference assembly, which is itself derived from a limited number of individuals. In some positions, the reference allele is the minor allele. |
| "A high polygenic score determines a person's outcome." | Polygenic scores shift probabilities modestly for most traits, they are less accurate across ancestries, and environment plays a large role. |
| "People from different continental groups have completely different SNPs." | Most common variation is shared across populations, with differences mainly in allele frequencies. |
| "A rare variant is necessarily harmful." | Everyone carries many rare variants, and most have little or no effect. |
| "Genotyping arrays read the whole genome." | Arrays test pre-selected sites. Sequencing is needed to discover new variants. |
| "Position numbers are universal." | Coordinates depend on the reference build and transcript, so the same SNP has different numbers in GRCh37 and GRCh38. |

---

### Checkpoint Questions

**Check your understanding before moving on.**

1. What distinguishes an SNP from a rare single-nucleotide variant?

   *Answer:* By convention, an SNP is a single-base variant in which the less common allele has a population frequency of at least 1%, whereas an SNV is any single-base difference regardless of frequency, including rare and private variants.
2. In a sample of 400 people, the genotype counts are 256 AA, 128 Aa, and 16 aa. What are the allele frequencies, and does the sample agree with Hardy–Weinberg expectations?

   *Answer:* $p = (2 \times 256 + 128)/800 = 640/800 = 0.80$ and $q = 0.20$. Expected counts are $400 \times 0.64 = 256$ AA, $400 \times 0.32 = 128$ Aa, and $400 \times 0.04 = 16$ aa, which exactly match the observed counts, so the sample is consistent with HWE ($\chi^2 = 0$).
3. Why are CpG sites enriched for C→T transitions?

   *Answer:* Methylated cytosine at CpG sites deaminates spontaneously to thymine. Because thymine is a normal DNA base, the resulting T:G mismatch is less efficiently recognized as damage than uracil, so the change is often fixed as a C→T transition.
4. Two SNPs have $p_A = 0.5$, $p_B = 0.5$, and $p_{AB} = 0.40$. Compute $D$ and $r^2$.

   *Answer:* $D = 0.40 - 0.25 = 0.15$. $r^2 = (0.15)^2 / (0.5 \times 0.5 \times 0.5 \times 0.5) = 0.0225/0.0625 = 0.36$.
5. Why is the genome-wide significance threshold in GWAS set at $5 \times 10^{-8}$?

   *Answer:* It is a Bonferroni-style correction for approximately one million independent common-variant tests across the genome ($0.05 / 10^{6}$), which controls the family-wise false-positive rate given the large number of SNPs tested.
6. A GWAS finds a strongly associated intronic SNP. Give two reasons why it may not be the causal variant.

   *Answer:* It may be a tag SNP in LD with a different causal variant nearby, and non-coding associations may act through regulatory variants whose effects are not detectable from the association alone. Population stratification could also contribute to a false association.
7. At a position with 80 aligned reads, 41 carry the reference base and 39 carry an alternate base. What is the likely genotype?

   *Answer:* The variant allele fraction is $39/80 \approx 0.49$, close to 0.5, which is consistent with a heterozygous germline SNP.
8. Why do African populations typically show shorter LD blocks than non-African populations?

   *Answer:* African populations are older and have maintained larger effective sizes, so more generations of recombination have broken down associations, while populations outside Africa descend from a subset that passed through bottlenecks, which created longer-range LD.

---

**Conclusion**

Single nucleotide polymorphisms are single-base positions at which alleles segregate in a population at a frequency conventionally above 1%. They arise as germline point mutations, with CpG transitions as a prominent source, and their frequencies are shaped by drift, selection, and demographic history. SNPs are the most abundant form of human genetic variation, and they are organized into haplotypes through linkage disequilibrium, which makes tag SNPs, genotyping arrays, and imputation possible. They are detected by sequencing and genotyped by arrays and targeted assays, catalogued with rsIDs and standardized HGVS names, and interpreted through population-frequency data, functional prediction, and experiment. SNPs underlie both rare Mendelian disorders and complex trait variation (through GWAS and polygenic scores), influence drug response in pharmacogenomics, and provide the data used to infer ancestry, population history, and natural selection. Careful interpretation requires attention to LD, ancestry representation in reference data, reference genome build, and the distinction between association and causation.

**Related Topics**

- Linkage disequilibrium and haplotype structure
- Genome-wide association studies and fine-mapping
- Polygenic risk scores and their limitations
- Hardy–Weinberg equilibrium and population genetics
- Copy number variation and structural variation
- Variant calling pipelines and next-generation sequencing
- Pharmacogenomics and star-allele nomenclature
- Expression quantitative trait loci (eQTLs) and regulatory variation
- Variant classification in clinical genetics (ACMG/AMP)
- Natural selection and selective sweeps
- Ancestry inference and population structure
- Genome editing for functional validation of variants