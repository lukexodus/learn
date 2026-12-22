## Human Genetic Variation


**Human genetic variation** is the set of DNA sequence and structural differences among individual human genomes and among human populations. Any two unrelated people share about 99.5–99.9% of their DNA sequence, depending on how variation is counted (single-nucleotide differences alone give roughly 99.9% identity, while including structural variants lowers the figure to about 99.5%). The remaining differences are the raw material for phenotypic diversity, disease susceptibility, drug response, population history, and evolution. Their origin lies in mutation and recombination, and their frequencies are shaped by drift, selection, migration, and demographic history.

**Key Points**

- Variation spans single-nucleotide variants (SNVs), small insertions and deletions (indels), short tandem repeats (STRs), copy number variants (CNVs), and larger structural variants (SVs) such as inversions, translocations, and mobile-element insertions.
- A typical human genome carries about 4–5 million differences from the reference genome, mostly common SNVs and small indels. It also carries tens of thousands of structural-variant-related differences by sequence content, roughly 20,000 or more SVs in long-read studies, and a few hundred loss-of-function variants.
- Mutation rates are low (about $1.2 \times 10^{-8}$ per base pair per generation, giving roughly 40–80 de novo single-nucleotide mutations per child), but they act across a genome of about 3.1 billion base pairs. Paternal age raises the de novo count.
- Most common variation is shared across continents. Roughly 85–90% of total human genetic diversity is found within populations, and about 10–15% is found between continental-scale groups (figures vary by marker class and method).
- Diversity is highest in African populations and decreases with distance from Africa, consistent with serial founder effects during the out-of-Africa dispersal.
- Allele frequency strongly predicts functional impact. Rare variants are enriched for deleterious effects, because purifying selection keeps harmful alleles at low frequency.
- Linkage disequilibrium (LD), the correlation among nearby variants, structures variation into haplotype blocks that differ by population and enable genotype imputation and association mapping.
- Reference genomes, pangenomes, and large sequencing resources (1000 Genomes Project, gnomAD, TOPMed, UK Biobank, the Human Pangenome Reference) are the main tools for cataloguing variation. Representation of non-European ancestries remains incomplete.
- Human populations are genetically continuous and structured by geography and history. "Race" as a social category does not correspond to discrete biological subdivisions.

---

### Definitions and Core Concepts

| Term | Definition |
| --- | --- |
| Allele | One of the alternative sequences at a genomic locus |
| Genotype | The combination of alleles carried by an individual at a locus |
| Haplotype | A set of alleles on a single chromosome that are inherited together |
| Polymorphism | A variant present at appreciable frequency in a population (conventionally minor allele frequency above 1%) |
| Rare variant | Minor allele frequency below about 1%; "ultra-rare" often means below 0.01% or singleton |
| Minor allele frequency (MAF) | Frequency of the less common allele at a variant |
| Reference allele | The allele present in the reference genome sequence, which is not necessarily the ancestral or most common allele |
| Ancestral / derived allele | The allele present in the common ancestor of humans and related primates / the newly arisen allele |
| Germline variant | Present in the egg or sperm and in all cells of the offspring |
| Somatic variant | Arises in body cells after fertilization and is not transmitted to offspring |
| De novo variant | Present in a child but absent from both parents' somatic DNA |
| Heterozygosity ($\pi$ or nucleotide diversity) | Average proportion of differing sites between two randomly chosen chromosomes. In humans, about 0.001 (1 in 1,000 bp) |
| Linkage disequilibrium (LD) | Non-random association between alleles at different loci |
| Effective population size ($N_e$) | Size of an idealized population with the same genetic drift as the real one. For humans, about 10,000 in long-term estimates |

**Refresher on Hardy-Weinberg equilibrium:** For a biallelic locus with allele frequencies $p$ and $q = 1-p$, random mating in a large population without selection, mutation, or migration yields genotype frequencies:

$$p^2 + 2pq + q^2 = 1$$

Departures from these proportions (tested with a $\chi^2$ test) can indicate genotyping error, inbreeding, population structure, or selection.

---

### Classes of Genetic Variation

#### Overview Table

| Class | Size | Typical genome count (per individual vs. reference) | Notes |
| --- | --- | --- | --- |
| Single-nucleotide variant (SNV; SNP when common) | 1 bp | About 4–5 million sites | Most numerous variant type. Transitions (A↔G, C↔T) outnumber transversions at a ratio (Ts/Tv) of about 2.0–2.1 genome-wide and about 3 in exons |
| Small insertion/deletion (indel) | 1–50 bp | About 500,000–1,000,000 | Frameshift if in coding sequence and not a multiple of 3 |
| Multinucleotide variant (MNV) | 2+ adjacent bp | Thousands | Can alter amino acids differently from the individual SNVs |
| Short tandem repeat (STR, microsatellite) | 1–6 bp unit repeated | Hundreds of thousands of loci polymorphic in length | High mutation rate (about $10^{-4}$–$10^{-3}$ per locus per generation) due to replication slippage. Used in forensics and some disease loci |
| Variable number tandem repeat (VNTR, minisatellite) | 10–100 bp unit | Thousands of loci | Highly polymorphic |
| Copy number variant (CNV) | Above 50 bp, often kb–Mb | Dozens to hundreds of regions | Deletions and duplications changing gene dosage |
| Inversion | kb–Mb | Dozens | Balanced, so no net sequence loss, but can disrupt genes or suppress recombination |
| Translocation | Variable | Rare in healthy individuals | Balanced translocations can cause infertility or unbalanced offspring |
| Mobile-element insertion | Alu (about 300 bp), L1 (up to 6 kb), SVA | Hundreds to thousands polymorphic | Alu elements account for about 10% of the genome |
| Mitochondrial DNA variant | 16.6 kb genome | Dozens relative to the reference | Maternally inherited, high copy number, heteroplasmy |
| Epigenetic variation (methylation, chromatin state) | Not a sequence change | Genome-wide | Partly under genetic control (mQTLs), partly environmental |

#### Single-Nucleotide Variants

SNVs are classified by genomic context and functional consequence:

| Consequence | Description | Expected selective constraint |
| --- | --- | --- |
| Synonymous | Codon change without amino-acid change | Weak, usually near neutral (exceptions include splicing and codon-usage effects) |
| Missense | Changes one amino acid | Variable. Depends on conservation and domain |
| Nonsense (stop-gain) | Premature stop codon | Strong when in genes sensitive to loss of function. Often causes nonsense-mediated decay |
| Splice-site / splice-region | Alters canonical or cryptic splicing | Often strong |
| Start-loss / stop-loss | Alters translation initiation or termination | Often strong |
| Regulatory (promoter, enhancer, UTR) | Alters expression or mRNA stability | Variable, often modest |
| Intronic and intergenic | Non-coding, majority of variants | Mostly neutral, with functional subsets |

The **transition/transversion ratio** (Ts/Tv) is a quality control metric. Transitions are favored because methylated CpG cytosines deaminate spontaneously to thymine, so CpG sites mutate roughly 10–15 times faster than other sites. Random errors would give Ts/Tv of about 0.5, so a ratio well below 2 in a call set indicates false positives.

#### Insertions and Deletions

Indels in coding regions that are not multiples of 3 shift the reading frame (frameshift). In-frame indels add or remove amino acids. Indels cluster in repetitive sequences, and their detection from short reads is less reliable than for SNVs. Left-alignment and normalization of variant representation is needed to compare call sets.

#### Structural Variation

Structural variants (SVs) are rearrangements of 50 bp or more. Although far fewer in number than SNVs, SVs affect more total base pairs per genome than SNVs do (several megabases per genome), and they are a major source of gene-dosage changes.

| SV type | Mechanism examples | Examples of consequences |
| --- | --- | --- |
| Deletion | Non-allelic homologous recombination (NAHR), non-homologous end joining | *GSTM1* and *GSTT1* null alleles; 17q21.31 deletion |
| Duplication / CNV gain | NAHR, replication-based mechanisms (FoSTeS/MMBIR) | *AMY1* copy number (salivary amylase, varies with dietary history), *PMP22* duplication |
| Inversion | NAHR between inverted repeats | 17q21.31 inversion polymorphism (H1/H2 haplotypes); *F8* intron 22 inversion in hemophilia A |
| Mobile-element insertion | Retrotransposition | Polymorphic Alu insertions used as ancestry markers |
| Complex rearrangement | Chromothripsis, chromoanasynthesis | Rare constitutional and somatic events |

Short-read sequencing misses or mischaracterizes many SVs, especially in repetitive regions and segmental duplications. Long-read sequencing (PacBio HiFi, Oxford Nanopore) and optical mapping have greatly improved their detection.

#### Mitochondrial Genome Variation

Human mitochondrial DNA (mtDNA) is a 16,569 bp circular genome inherited maternally, with no recombination. Its mutation rate per base is higher than that of the nuclear genome, and it accumulates variation in lineages called **haplogroups** (for example L0–L6 in Africa, and M and N outside Africa with derived subgroups). Individuals can carry a mixture of variant and wild-type mtDNA (**heteroplasmy**). mtDNA phylogenies place the most recent common matrilineal ancestor ("mitochondrial Eve") in Africa, roughly 150,000–200,000 years ago. [Inference] Estimates of this date vary with mutation-rate calibration and should be treated as approximate.

#### Y-Chromosome Variation

The male-specific region of the Y chromosome is inherited paternally and mostly does not recombine. Y haplogroups (A–T) track paternal lineages, with the deepest branches (A and B) found in Africa. Y-STR haplotypes are used in forensics and genealogy. Y-chromosome and mtDNA histories give partial, sex-specific views of population history and are not representative of the whole genome.

---

### Sources of Variation

#### Mutation

| Mechanism | Description | Contribution |
| --- | --- | --- |
| Replication errors | DNA polymerase misincorporation not corrected by proofreading and mismatch repair | Major source of point mutations in germline |
| Spontaneous chemical damage | Deamination of methylated cytosine at CpG sites, depurination, oxidative damage (8-oxoguanine) | Drives the high CpG mutation rate and age-related mutational signatures |
| Exogenous mutagens | UV light, ionizing radiation, chemical carcinogens | Mostly somatic, with limited germline relevance |
| Recombination-associated mutation | Gene conversion and crossover-linked errors | Elevated mutation near recombination hotspots |
| Repeat instability | Slippage at tandem repeats | Source of STR variation and repeat expansion disorders |
| Transposition | Insertions by active retrotransposons (L1, Alu, SVA) | Roughly 1 new insertion per 20–200 births, depending on element |

**Germline mutation rate.** Direct sequencing of parent–offspring trios gives about $1.2\times10^{-8}$ per base per generation, or roughly 60–70 new single-nucleotide mutations per diploid child genome on average. The number increases with the age of the father by about 1–2 new mutations per year of paternal age, since spermatogonial stem cells divide continually, whereas oocytes are formed prenatally and show a smaller maternal age effect (about 0.3–0.4 mutations per year). Mutation counts depend on sequencing method and callable genome fraction, so reported values vary slightly between studies.

The expected number of de novo mutations is:

$$E[\text{DNMs}] = \mu \times 2 G_{callable}$$

where $\mu$ is the per-base, per-generation rate and $G_{callable}$ is the haploid callable genome size.

**Example**

```python
mu = 1.2e-8                 # per base per generation
haploid_callable = 2.9e9    # approximate callable haploid genome (bp)
expected_dnms = mu * 2 * haploid_callable
print(f"Expected de novo SNVs per child: {expected_dnms:.0f}")

# Illustrative age model: ~ 15 + 1.5*paternal_age (hypothetical linear fit)
for age in (20, 30, 40):
    paternal = 15 + 1.5 * age
    maternal = 8 + 0.35 * 30
    print(f"Father age {age}: ~{paternal + maternal:.0f} DNMs")
```

**Output**

```text
Expected de novo SNVs per child: 70
Father age 20: ~54 DNMs
Father age 30: ~69 DNMs
Father age 40: ~83 DNMs
```

The age model is a simplified illustration. Published regression slopes differ between datasets.

#### Recombination

Recombination does not create new nucleotide variants, but it reshuffles existing ones into new haplotypes. In humans, there are about 1–2 crossovers per chromosome per meiosis, concentrated in **recombination hotspots** (1–2 kb wide) that are positioned largely by the histone methyltransferase **PRDM9** and its zinc-finger DNA-binding specificity. PRDM9 alleles differ across populations. Recombination rates are higher in females than in males on average. Gene conversion tracts (tens to hundreds of bp) also move alleles between homologous chromosomes. Recombination breaks down LD over generations, and the distribution of crossovers explains the block-like structure of haplotypes.

#### Mosaicism and Somatic Variation

Mutations occurring after fertilization create **mosaicism**. Early embryonic mutations can be present in both somatic and germline tissue, and they cause recurrence in siblings of unaffected parents (germline mosaicism). Clonal hematopoiesis (age-related expansion of blood cell clones with somatic mutations in genes such as *DNMT3A*, *TET2*, *ASXL1*) occurs in a substantial fraction of older adults. Somatic variation is a source of cancer and ageing-related change but is separate from inherited variation studied in population genetics.

---

### Evolutionary Forces Shaping Variation

#### Neutral Theory and Genetic Drift

Under the neutral theory, most variation within species is selectively neutral or nearly neutral and is shaped by mutation and drift. For a diploid population of effective size $N_e$ and per-site mutation rate $\mu$, the expected nucleotide diversity at equilibrium is:

$$\theta = 4 N_e \mu, \qquad \pi \approx \theta$$

With $\pi \approx 0.001$ and $\mu \approx 1.2\times10^{-8}$, this gives $N_e \approx 20{,}000$ under the simple equilibrium assumption. Using a higher historical mutation estimate of about $2.5 \times 10^{-8}$ yields roughly 10,000. The difference highlights how demographic history and mutation-rate calibration affect estimates. The long-term human $N_e$ of about 10,000 is much smaller than the current census size, reflecting a long history of small population size and bottlenecks.

The probability that a new neutral mutation eventually fixes in the population is $1/(2N)$, and the expected time to fixation is about $4N_e$ generations for those that do fix.

#### Natural Selection

| Mode | Effect on variation | Human examples |
| --- | --- | --- |
| Purifying (negative) selection | Removes deleterious alleles, keeps them rare, reduces diversity at linked sites (background selection) | Loss-of-function variants in highly constrained genes |
| Positive (directional) selection | Raises beneficial alleles in frequency, producing selective sweeps | *LCT* lactase persistence in pastoralist populations; *EDAR* variant in East Asian populations; skin pigmentation loci (*SLC24A5*, *SLC45A2*) |
| Balancing selection | Maintains multiple alleles | HLA diversity (pathogen-driven); ABO blood group (hypothesized) |
| Heterozygote advantage | Heterozygotes fitter than either homozygote | Sickle cell trait (*HBB* HbS) and malaria resistance |
| Polygenic adaptation | Small coordinated frequency shifts at many loci | Height differences across European populations (subject to debate because of confounding by stratification) |
| Archaic introgression and adaptive introgression | Beneficial alleles from archaic humans | *EPAS1* high-altitude allele from Denisovan-related ancestry in Tibetans |

The **efficacy of selection** depends on the product $N_e s$, where $s$ is the selection coefficient. Variants with $|N_e s| \ll 1$ behave as neutral, and those with $|N_e s| \gg 1$ are controlled by selection. Because human $N_e$ is small, slightly deleterious variants can reach moderate frequency.

**Signatures of selection** include:

- Reduced local diversity and a skewed site frequency spectrum (Tajima's $D$).
- Extended haplotype homozygosity (iHS, EHH, XP-EHH).
- High population differentiation ($F_{ST}$, PBS) at a locus relative to the genome-wide background.
- Elevated ratio of nonsynonymous to synonymous divergence ($d_N/d_S$) in cross-species comparison.

Tajima's $D$ compares two estimates of $\theta$, the average pairwise difference $\pi$ and Watterson's estimator $\theta_W = S/a_n$ (where $S$ is the number of segregating sites and $a_n = \sum_{i=1}^{n-1} 1/i$):

$$D = \frac{\pi - \theta_W}{\sqrt{\widehat{\text{Var}}(\pi-\theta_W)}}$$

Negative values indicate an excess of rare variants (population expansion or selective sweep), and positive values indicate an excess of intermediate-frequency variants (bottleneck or balancing selection). Demography and selection can produce similar patterns, so interpretation needs the genome-wide background as a control.

#### Migration, Admixture, and Gene Flow

Gene flow homogenizes populations, and admixture creates mosaics of ancestry segments. Admixed populations (for example African Americans, Latin American populations, many South Asian groups) carry ancestry segments from multiple sources, and the segment lengths indicate time since admixture because recombination breaks them down.

**Archaic introgression.** Modern non-African populations carry about 1–2% Neanderthal-derived DNA on average. Some populations, such as Melanesians, carry an additional few percent of Denisovan-related DNA. African populations also carry archaic ancestry from lineages that diverged from the ancestors of modern humans, with estimates differing by method. Introgressed alleles have contributed both risk and adaptive variants (for example, immune genes, a risk haplotype at 3p21.31 for severe COVID-19, and altitude adaptation at *EPAS1*). [Inference] Estimated percentages and timings of introgression depend on the reference panel and modeling assumptions, and they will continue to be refined.

---

### Population Structure and Human Diversity

#### Out-of-Africa Model and Demographic History

```mermaid
flowchart TD
    A["Ancestral African population: highest diversity"] --> B["Divergence of deep African lineages (roughly 200-300 kya)"]
    A --> C["Out-of-Africa dispersal: small founding population (roughly 50-70 kya)"]
    C --> D["Neanderthal admixture (roughly 50-60 kya)"]
    D --> E["Split of Western Eurasian and East Asian lineages"]
    D --> F["Denisovan-related admixture in Oceanian and some Asian lineages"]
    E --> G["Neolithic expansion and Bronze Age migrations in Europe"]
    E --> H["Peopling of the Americas via Beringia (roughly 15-25 kya)"]
    F --> I["Colonization of Sahul (roughly 50 kya)"]
    G --> J["Recent admixture and global migration"]
    H --> J
```

Dates are approximate and revised as ancient DNA and improved mutation-rate models accumulate.

Key observations that support this history:

1. **Diversity decreases with distance from Africa.** Expected heterozygosity declines roughly linearly with geographic distance from East Africa along migration routes, consistent with serial founder effects.
2. **LD increases with distance from Africa.** Haplotype blocks are longer in populations that passed through more bottlenecks.
3. **Most non-African variation is a subset of African variation.** Many alleles found outside Africa are also found within it, whereas many African alleles are absent elsewhere.
4. **Ancient DNA** has shown repeated population turnovers and admixture, for example in Europe (Mesolithic hunter-gatherers, early Neolithic farmers from Anatolia, and Bronze Age steppe pastoralists).

#### Apportionment of Diversity

Richard Lewontin (1972) found that about 85% of human genetic variation (measured with protein polymorphisms) lies within local populations, and about 15% distributes between populations and major groups. Later genome-scale studies broadly support this pattern, with within-population variation accounting for roughly 85–95% depending on marker type and comparison.

This does not imply that populations are genetically indistinguishable. Because many loci contribute, ancestry can be inferred with high accuracy from genome-wide data (the point stressed by Edwards in his critique of Lewontin's argument). Genetic variation in humans is nevertheless largely **clinal**, with allele frequencies changing gradually across geography, and clusters identified by algorithms depend on sampling and on the number of clusters specified.

#### Measuring Differentiation: $F_{ST}$

**Wright's fixation index** $F_{ST}$ measures the proportion of total genetic variance attributable to differences among subpopulations:

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

where $H_T$ is the expected heterozygosity in the total population and $H_S$ is the average expected heterozygosity within subpopulations. Values range from 0 (no differentiation) to 1 (fixed differences). Genome-wide $F_{ST}$ among continental groups is about 0.1–0.15, and among populations within a continent it is lower (about 0.01–0.05 within Europe). Estimators such as Weir and Cockerham's correct for finite sample sizes. $F_{ST}$ values are not directly comparable between loci with very different diversity levels, and for highly polymorphic markers its maximum is below 1.

**Example**

```python
import numpy as np

def expected_het(p):
    return 2 * p * (1 - p)

# Allele frequencies of one SNP in three subpopulations (equal sizes)
freqs = np.array([0.10, 0.20, 0.60])

p_bar = freqs.mean()
H_T = expected_het(p_bar)
H_S = np.mean([expected_het(p) for p in freqs])
Fst = (H_T - H_S) / H_T

print(f"Mean allele frequency (p_bar): {p_bar:.3f}")
print(f"H_T = {H_T:.4f}, H_S = {H_S:.4f}")
print(f"F_ST = {Fst:.3f}")
```

**Output**

```text
Mean allele frequency (p_bar): 0.300
H_T = 0.4200, H_S = 0.3333
F_ST = 0.206
```

This single-locus value is much higher than the genome-wide average because the SNP was chosen to be strongly differentiated. Loci with large $F_{ST}$ often reflect selection or strong drift.

#### Methods for Inferring Structure and Ancestry

| Method | Purpose | Notes |
| --- | --- | --- |
| Principal component analysis (PCA) | Summarize genome-wide variation in a few axes. Resolves continental and sometimes fine-scale structure | Axes are mathematical summaries, and their appearance depends on sampling. PCs are used as covariates to control stratification in association studies |
| Model-based clustering (STRUCTURE, ADMIXTURE) | Assign individuals to $K$ ancestral components with proportions | Results depend on $K$. Clusters are not necessarily real populations |
| Local ancestry inference (RFMix, FLARE) | Assigns ancestry to chromosome segments in admixed individuals | Needs appropriate reference panels |
| Identity-by-descent (IBD) and haplotype-sharing methods | Estimates recent shared ancestry and population history | Powerful for recent demographic events |
| $f$-statistics ($f_2$, $f_3$, $f_4$, D-statistics) | Test admixture and population relationships | Standard in ancient DNA studies |
| Coalescent-based methods (PSMC, MSMC, SMC++) | Infer past population size and split times from genome sequences | Depend on assumed mutation rate and generation time |

Genetic ancestry is a statistical description of genetic similarity to reference groups. It is distinct from self-identified race, ethnicity, or nationality, which are social constructs.

---

### Linkage Disequilibrium and Haplotype Structure

LD describes correlated inheritance of alleles at nearby sites. Two commonly used measures are $D$ and $r^2$. For alleles A (frequency $p_A$) and B (frequency $p_B$) at two loci, with haplotype frequency $p_{AB}$:

$$D = p_{AB} - p_A p_B$$



$$r^2 = \frac{D^2}{p_A(1-p_A)\,p_B(1-p_B)}$$



$$D' = \frac{D}{D_{max}}$$

where $D_{max}$ is the largest value of $|D|$ possible for the given allele frequencies. $r^2$ reflects how well one variant predicts the other and is what matters for tagging and association power. $D'$ is sensitive to small samples and rare alleles.

**Determinants of LD**

- **Recombination rate:** Less recombination, stronger LD. LD decays with distance.
- **Population history:** Bottlenecks, founder effects, admixture, and population structure create or extend LD.
- **Selection:** Selective sweeps generate long haplotypes.
- **Genetic drift:** Small $N_e$ creates more LD.
- **Mutation age:** Young alleles sit on long haplotypes, as recombination has had little time to break them down.

In humans, LD is organized into **haplotype blocks** of tens of kb separated by recombination hotspots (a pattern characterized by the HapMap Project), although the "block" description is an approximation. African populations have shorter LD and more haplotype diversity than non-African populations.

**Applications of LD**

1. **Tagging SNPs:** Genotyping arrays measure a subset of variants that capture others through LD.
2. **Imputation:** Reference haplotype panels infer untyped variants in study samples.
3. **GWAS and fine-mapping:** Associations at a tag variant point to a region, and LD structure limits resolution.
4. **Estimating recombination and historical $N_e$.**

**Example**

```python
def ld_stats(pAB, pA, pB):
    D = pAB - pA * pB
    r2 = D ** 2 / (pA * (1 - pA) * pB * (1 - pB))
    Dmax = min(pA * (1 - pB), (1 - pA) * pB) if D > 0 else min(pA * pB, (1 - pA) * (1 - pB))
    return D, r2, D / Dmax

D, r2, Dprime = ld_stats(pAB=0.35, pA=0.40, pB=0.45)
print(f"D = {D:.3f}, r^2 = {r2:.3f}, D' = {Dprime:.3f}")
```

**Output**

```text
D = 0.170, r^2 = 0.584, D' = 0.756
```

---

### Allele Frequency Spectrum and Functional Impact

The **site frequency spectrum (SFS)** is the distribution of allele frequencies across variant sites. In large human samples, most variants are rare. In the gnomAD exome and genome datasets, a majority of variant sites are singletons or very low-frequency, a consequence of recent explosive population growth and a large mutational target. The frequency distribution carries information about demographic history and selection.

| Frequency class | Typical share of variant sites | Typical share of heterozygous sites in one genome | Functional character |
| --- | --- | --- | --- |
| Common (MAF above 5%) | Small share of all sites (a few percent, depending on sample size) | Majority of an individual's variants | Mostly neutral. GWAS signals, mostly regulatory |
| Low-frequency (1–5%) | Small share | Moderate | Mixed |
| Rare (0.01–1%) | Large share | Smaller share per individual | Enriched for deleterious effects |
| Ultra-rare / singleton | Largest share of sites | Small share per individual | Strongly enriched for deleterious and de novo variants |

These fractions depend on sample size, ancestry composition, and filtering.

#### Gene Constraint and Loss-of-Function Variation

Each human genome carries roughly 100 or more predicted loss-of-function (pLoF) variants, of which about 20 are in the homozygous state, and the majority of these are in genes tolerant of LoF. Gene-level **constraint metrics** identify genes depleted of functional variation relative to expectation:

| Metric | Meaning |
| --- | --- |
| pLI | Probability that a gene is intolerant to LoF (haploinsufficient) |
| LOEUF (loss-of-function observed/expected upper bound fraction) | Observed-to-expected pLoF ratio with confidence bound. Lower values indicate stronger constraint |
| Missense Z-score / o/e | Depletion of missense variation |
| Regional constraint, CCR, and non-coding constraint scores | Constraint within gene regions or non-coding elements |

In gnomAD v2, roughly 3,000 genes are highly LoF-intolerant. These genes are enriched for dominant developmental disorders and known haploinsufficiency diseases, and they provide a prior for interpreting variants. "Human knockouts" (individuals homozygous for pLoF variants), especially in populations with high consanguinity, help reveal gene function and safety of drug targets (for example *PCSK9*).

---

### Variation and Disease

#### Spectrum From Mendelian to Complex

| Category | Variant frequency | Effect size | Example |
| --- | --- | --- | --- |
| Mendelian disease variants | Very rare | Large | *CFTR* p.Phe508del, *HBB* p.Glu6Val (sickle; common in malaria regions through heterozygote advantage) |
| Rare variants in complex disease | Rare | Moderate to large | *PCSK9* LoF (lowers LDL), *SLC30A8* LoF (protects against type 2 diabetes) |
| Low-frequency variants | 1–5% | Modest | *APOE* ε4, *TREM2* R47H |
| Common variants in complex disease | Above 5% | Small | 9p21 locus in coronary disease, *TCF7L2* in type 2 diabetes |

Because natural selection constrains the frequency of strongly harmful alleles, variants with large effects tend to be rare, while common variants tend to have small effects. Late-onset disease alleles are exceptions because selection acts weakly after reproduction.

#### Population-Specific Disease Variants and Founder Effects

Small founding populations and subsequent isolation can raise the frequency of rare alleles.

| Population | Examples |
| --- | --- |
| Ashkenazi Jewish | Tay-Sachs disease (*HEXA*), Gaucher disease (*GBA1*), *BRCA1/BRCA2* founder variants |
| Finnish | Finnish disease heritage (for example congenital nephrosis from *NPHS1*), enrichment of some otherwise rare LoF variants |
| French Canadian (Quebec) | Tyrosinemia type 1, some forms of Charlevoix-Saguenay ataxia |
| Amish and Mennonite | Ellis-van Creveld syndrome, maple syrup urine disease |
| Populations in malaria-endemic regions | HbS, HbC, thalassemia alleles, G6PD deficiency, Duffy-null |
| Japanese, East Asian | *ALDH2* rs671 (alcohol flush), *HLA-B*15:02* and carbamazepine hypersensitivity |
| African-ancestry populations | *APOL1* G1/G2 variants (protection from trypanosomiasis, risk of kidney disease in the homozygous or compound heterozygous state) |

**Consanguinity** increases homozygosity by descent. For an inbreeding coefficient $F$, the autosomal-recessive genotype probability becomes $q^2 + Fpq$. Offspring of first cousins have $F = 1/16$. Runs of homozygosity (ROH) in genomes indicate parental relatedness and population history.

#### Pharmacogenomic Variation

| Gene | Variant (example) | Clinical relevance |
| --- | --- | --- |
| *CYP2D6* | Multiple alleles, copy-number variation (gene deletions and duplications) | Poor to ultrarapid metabolizers of codeine, tamoxifen, many antidepressants |
| *CYP2C19* | *2, *3 loss-of-function, *17 gain-of-function | Clopidogrel activation, proton-pump inhibitor metabolism |
| *CYP2C9* / *VKORC1* | Variant alleles | Warfarin dose |
| *TPMT* / *NUDT15* | Reduced-function alleles | Thiopurine toxicity |
| *DPYD* | Loss-of-function alleles | Fluoropyrimidine toxicity |
| *HLA-B* | *57:01, *15:02, *58:01 | Hypersensitivity to abacavir, carbamazepine, allopurinol |
| *SLCO1B1* | rs4149056 | Statin-associated myopathy |
| *G6PD* | Many deficiency alleles (X-linked) | Hemolysis with oxidant drugs, primaquine, rasburicase |

Allele frequencies of pharmacogenomic variants differ between populations, so guideline implementation (for example from CPIC and DPWG) must consider local frequencies. Gene-drug effects can vary by variant, and clinical recommendations are updated as evidence accumulates.

#### Blood Groups, HLA, and Immune Variation

The human leukocyte antigen (HLA) region on chromosome 6p21 is the most polymorphic region of the genome. Thousands of alleles at the classical class I (*HLA-A*, *-B*, *-C*) and class II (*HLA-DR*, *-DQ*, *-DP*) genes have been catalogued, maintained by balancing selection driven by pathogens. HLA variation underlies transplant matching, autoimmune disease risk, and drug hypersensitivity. Blood group systems (ABO, Rh) show population-dependent allele frequency patterns, and variants such as *ACKR1* (Duffy-null) influence susceptibility to *Plasmodium vivax*.

---

### Technologies for Detecting Variation

| Technology | Detects | Strengths | Limitations |
| --- | --- | --- | --- |
| SNP genotyping arrays | Hundreds of thousands to millions of predefined SNPs | Low cost, high throughput, good for GWAS with imputation | Ascertainment bias, limited rare variant coverage |
| Short-read whole-genome sequencing (WGS) | SNVs, indels, some CNVs and SVs | Comprehensive for most single-nucleotide and small indel variation | Poor in repeats, segmental duplications, and for many SVs |
| Whole-exome sequencing (WES) | Coding regions and splice sites | Cost-effective for Mendelian disease | Misses non-coding and structural variation, uneven coverage |
| Long-read sequencing (PacBio HiFi, Nanopore) | SVs, repeat expansions, phasing, methylation | Resolves complex regions, produces near-complete assemblies | Higher cost per sample, evolving error profiles |
| Optical genome mapping | Large SVs and CNVs | Detects large rearrangements | Low resolution for small variants |
| Chromosomal microarray | CNVs | Standard clinical test for copy-number changes | No balanced rearrangements |
| Karyotype and FISH | Aneuploidy, large rearrangements | Whole-genome overview | Low resolution |
| Single-cell and bulk RNA-seq | Expression, splicing, allele-specific expression | Links variants to function | Tissue and cell-type specific |
| Methylation arrays and bisulfite or long-read methylation | DNA methylation | Epigenetic variation | Cell-type heterogeneity |

#### Reference Genomes, Pangenomes, and Variant Representation

The **reference genome** (GRCh38; and the Telomere-to-Telomere assembly T2T-CHM13, which completed centromeres and other previously missing regions) is a mosaic from a small number of individuals, and it does not represent all human sequence. Reads from individuals with divergent sequence map poorly, causing reference bias. The **Human Pangenome Reference Consortium** has released a draft pangenome built from dozens of diverse haplotype-resolved assemblies. It is represented as a graph in which alternative paths capture SVs and population-specific sequence, and it improves variant calling, especially for SVs.

Variants are described using a coordinate system and a notation:

- **VCF** (Variant Call Format) stores variant calls with genotypes and annotations. Positions are 1-based, and indels are anchored to a preceding base.
- **HGVS** nomenclature describes the change relative to a transcript or genome reference (for example `NM_000492.4:c.1521_1523del`, p.Phe508del). Always record the transcript version and genome build (GRCh37 or GRCh38).
- **rsIDs** (dbSNP) provide stable identifiers but can be ambiguous for multiallelic sites and indels. `chr:pos:ref:alt` identifiers are unambiguous within a build.

**Example**

A minimal example of reading a VCF record and counting transitions and transversions. The parsing is simplified and ignores multiallelic and structural records.

```python
from collections import Counter

vcf_lines = [
    "1\t10583\trs58108140\tG\tA\t.\tPASS\t.",
    "1\t13116\t.\tT\tG\t.\tPASS\t.",
    "1\t13118\t.\tA\tG\t.\tPASS\t.",
    "1\t14930\t.\tA\tG\t.\tPASS\t.",
    "1\t15211\t.\tT\tG\t.\tPASS\t.",
    "1\t16103\t.\tT\tTA\t.\tPASS\t.",   # insertion, ignored below
]

purines, pyrimidines = {"A", "G"}, {"C", "T"}
counts = Counter()
for line in vcf_lines:
    chrom, pos, vid, ref, alt, *_ = line.split("\t")
    if len(ref) == 1 and len(alt) == 1:
        same_class = (ref in purines and alt in purines) or (ref in pyrimidines and alt in pyrimidines)
        counts["transition" if same_class else "transversion"] += 1

print(dict(counts))
print(f"Ts/Tv = {counts['transition'] / counts['transversion']:.2f}")
```

**Output**

```text
{'transition': 3, 'transversion': 2}
Ts/Tv = 1.50
```

This tiny set is illustrative. Whole-genome call sets typically show Ts/Tv of about 2.0–2.1.

---

### Major Catalogs and Resources

| Resource | Contents and use |
| --- | --- |
| International HapMap Project (2002–2010) | First large catalogue of common SNPs and LD in several populations, enabled the first GWAS wave |
| 1000 Genomes Project | Phase 3: 2,504 individuals from 26 populations. Reference panel for imputation, with tens of millions of variants |
| gnomAD | Aggregated exome and genome data from several hundred thousand individuals. Allele frequencies, constraint, and structural variant frequencies |
| TOPMed | Deep whole-genome sequencing of about 100,000+ individuals, widely used imputation panel |
| UK Biobank | Genotyping of about 500,000 participants, with exome and genome sequencing for subsets |
| All of Us (United States) | Large diverse cohort with genomic and health data |
| Human Genome Diversity Project (HGDP) and Simons Genome Diversity Project | Densely sampled diverse populations, often used for population genetics |
| H3Africa and African genome resources | Genetic data from African populations, which carry the most diversity |
| Human Pangenome Reference Consortium | Haplotype-resolved assemblies from diverse individuals |
| dbSNP, dbVar, DGV | Public variant and structural variant catalogues |
| ClinVar | Clinical interpretations of variants |
| ENCODE, Roadmap Epigenomics, GTEx | Functional annotation, regulatory elements, and expression QTLs |
| Ancient DNA datasets (for example the Allen Ancient DNA Resource) | Genome-wide data from ancient individuals |

---

### Interpreting Variation Clinically

```mermaid
flowchart TD
    A["Observed variant in a patient"] --> B{"Population frequency in matched ancestry (gnomAD and others)?"}
    B -->|Too common for the disorder| C["Evidence toward benign"]
    B -->|Absent or very rare| D["Evidence toward pathogenic, if other criteria support"]
    D --> E["Predicted functional impact: variant type, conservation, in silico predictors, splicing"]
    E --> F["Gene-level constraint and known disease mechanism"]
    F --> G["Segregation, de novo status, and phenotype specificity"]
    G --> H["Functional assays and curated databases"]
    H --> I["ACMG/AMP classification: pathogenic, likely pathogenic, VUS, likely benign, benign"]
    C --> I
```

**Variant classification** follows the ACMG/AMP framework, which combines population, computational, functional, segregation, and case-level evidence into five tiers. Allele frequency evidence is applied with ancestry in mind. A variant that is rare in a reference database dominated by one ancestry may be common in an underrepresented population, which can lead to misclassification. Variants of uncertain significance (VUS) are more frequent in individuals from ancestries poorly represented in reference datasets, which is an equity problem.

**Allele frequency filtering.** For a dominant disorder with prevalence $P$, maximum allele frequency compatible with causality can be estimated as:

$$AF_{max} = \frac{P \times h}{2 \times pen}$$

where $h$ is the maximum fraction of cases attributable to a single allele (allelic contribution) and $pen$ is penetrance. Tools such as the "allele frequency app" implement a related framework (the maximum credible population allele frequency, with confidence bounds). Filtering thresholds should be gene- and disease-specific.

---

### Social, Ethical, and Conceptual Considerations

- **Race, ethnicity, and ancestry are distinct concepts.** Race is a social construct whose categories vary across cultures and time. Genetic ancestry is a continuous, statistical description. Using race as a proxy for ancestry in clinical algorithms (for example, in some kidney function and spirometry equations) has been criticized and has been revised in several guidelines, with directly measured biological markers or genetic ancestry preferred where ancestry is truly relevant.
- **Representation gaps.** Genomic datasets have been dominated by individuals of European ancestry, so reference panels, polygenic scores, and variant interpretation work less well for other groups. Building diverse cohorts and ancestry-aware tools is a priority.
- **Between-group inference.** Genetic differences within a population cannot be used to explain average trait differences between populations, since LD, allele frequencies, and environments differ across groups.
- **Privacy and re-identification.** Genomic data are identifiable, and relatives share variants. Aggregate data and summary statistics have limited but real re-identification risk. Consent, governance, and data security are important.
- **Indigenous and community data sovereignty.** Communities may have specific rights and expectations about use of genetic data and biological samples, with frameworks such as the CARE principles.
- **Discrimination.** Legal protections vary by jurisdiction. In the United States, the Genetic Information Nondiscrimination Act addresses health insurance and employment but excludes life, disability, and long-term care insurance.
- **Historical misuse.** Genetic arguments have been misused to justify eugenics and racial hierarchies. Modern population genetics evidence does not support biological hierarchies among human groups.

---

### Common Pitfalls and Misconceptions

- **"Humans are 99.9% identical, so variation is trivial."** The remaining fraction amounts to millions of differences per genome, many with functional importance, and the figure depends on which variant classes are counted.
- **"Genetic variation divides humans into discrete races."** Variation is mostly continuous and clinal, and most is within-population. Clusters depend on sampling and analysis choices.
- **"Africans are one genetic group."** Africa contains the greatest genetic diversity, deep population structure, and several of the most divergent human lineages.
- **"Common variants are the only ones that matter."** Rare variants collectively contribute large amounts of disease risk and are enriched for strong effects.
- **"The reference genome is the normal or ancestral sequence."** It is a mosaic assembled from a limited number of individuals, and in many positions the reference allele is the minor allele.
- **"A variant that is absent from gnomAD must be pathogenic."** Absence is one line of evidence. Databases have limited coverage for many ancestries and for some genomic regions.
- **"A variant common in one population is common in all."** Allele frequencies, LD, and effect sizes can differ across ancestries.
- **"Mutation rate is constant across the genome and over time."** It varies with sequence context (CpG sites), replication timing, recombination, age of parents, and has probably changed over evolutionary time.
- **"PCA clusters represent biological populations."** PCA axes reflect the sample composition, and their appearance can change when the sampling changes.
- **"Selection signals prove a specific trait was selected."** Demography, background selection, and population structure can mimic selection signals, and the targeted trait is usually uncertain.
- **"Genetic ancestry testing gives an exact percentage of ethnic origin."** Results depend on reference panels, and the percentages are probabilistic estimates that vary between companies and over time.

---

**Conclusion**

Human genetic variation consists of millions of differences per genome, ranging from single-nucleotide changes to large structural rearrangements, generated by mutation and recombination and shaped by drift, selection, migration, and admixture. The pattern of variation reflects a recent African origin with serial founder effects, subsequent population expansions, and gene flow with archaic humans. Most variation is shared and within-population, structured geographically and continuously. It determines disease risk, drug response, and phenotypic traits, with rare variants tending to have larger and more deleterious effects, and common variants tending to contribute small effects to complex traits. Advances in long-read sequencing, pangenome references, and diverse, large-scale cohorts continue to expand the catalog of variation and improve its clinical interpretation, though equitable representation remains a central challenge.

**Related Topics**

- Linkage disequilibrium, haplotype phasing, and genotype imputation
- Population genetics theory: coalescent, drift, selection, and demographic inference
- Ancient DNA and human evolutionary history
- Structural variation, copy number variation, and repeat expansion disorders
- Genome-wide association studies and polygenic risk scores
- Pharmacogenomics and precision medicine
- Variant interpretation and the ACMG/AMP classification framework
- Gene constraint, loss-of-function variants, and human knockouts
- Mitochondrial and Y-chromosome genetics
- Pangenomics and long-read genome assembly
- Ethical, legal, and social implications of population genomics