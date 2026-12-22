## Human Genetic Diversity


### Overview

Human genetic diversity is the variation in DNA sequence, structure, and copy number among individual humans and among human populations. Any two unrelated people share roughly 99.9% of their single-nucleotide sequence, yet the remaining differences number in the millions and shape physiology, disease risk, drug response, and ancestry. Diversity is a record of mutation, recombination, genetic drift, natural selection, migration, and admixture acting over hundreds of thousands of years.

**Key Points**

- Two haploid human genomes differ at about 1 in 1,000 nucleotides (nucleotide diversity $\pi \approx 0.001$), which is low compared with many other species, including chimpanzees and gorillas.
- A typical genome differs from the reference at about 4–5 million sites. Structural variants (SVs) affect more total bases than single-nucleotide variants (SNVs).
- Most variants are rare and recent, a consequence of rapid recent population growth. Most common variants are shared across continents.
- Roughly 85–95% of total variation lies within populations, depending on the dataset and statistic. Only a small fraction is between continental groups.
- Africa holds the highest genetic diversity, and non-African diversity is largely a subset shaped by serial founder effects.
- Archaic admixture (Neanderthal, Denisovan, and likely other lineages) contributes a few percent of ancestry in many modern populations.
- Diversity is clinal and continuous. Genetic ancestry is a useful quantitative concept, whereas discrete biological "races" are not supported by the structure of human variation.

### Quantifying Genetic Diversity

#### Core Metrics

| Metric | Symbol | What it measures |
| --- | --- | --- |
| Allele frequency | $p, q$ | Proportion of an allele in a population |
| Expected heterozygosity | $H_E$ | Probability two randomly drawn alleles at a locus differ |
| Nucleotide diversity | $\pi$ | Average pairwise differences per site between two sequences |
| Watterson's estimator | $\theta_W$ | Diversity inferred from the number of segregating sites |
| Tajima's $D$ | $D$ | Contrast of $\pi$ and $\theta_W$, sensitive to demography and selection |
| Fixation index | $F_{ST}$ | Fraction of total variance attributable to between-population differences |
| Linkage disequilibrium | $D', r^2$ | Non-random association between alleles at different loci |
| Runs of homozygosity | ROH | Long autozygous segments reflecting inbreeding or small population size |

#### Key Equations

Hardy–Weinberg genotype proportions for a biallelic locus with allele frequencies $p$ and $q=1-p$ (in the absence of drift, selection, mutation, migration, and non-random mating):

$$p^2 + 2pq + q^2 = 1$$

Expected heterozygosity for a locus with $k$ alleles:

$$H_E = 1 - \sum_{i=1}^{k} p_i^2$$

Nucleotide diversity per site for $n$ sampled sequences over $L$ sites, where $p_s$ is the allele frequency at biallelic site $s$:

$$\pi = \frac{1}{L}\cdot\frac{n}{n-1}\sum_{s} 2p_s(1-p_s)$$

Watterson's estimator, with $S$ segregating sites:

$$\theta_W = \frac{S}{L\,a_n}, \qquad a_n = \sum_{i=1}^{n-1}\frac{1}{i}$$

Under neutrality at mutation–drift equilibrium for an autosomal locus (diploid population of effective size $N_e$, per-generation per-site mutation rate $\mu$):

$$E[\pi] = \theta = 4N_e\mu$$

Fixation index in terms of heterozygosity, with $H_T$ the expected heterozygosity of the pooled population and $H_S$ the mean expected heterozygosity within subpopulations:

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

Linkage disequilibrium between alleles $A$ and $B$ at two loci:

$$D = p_{AB} - p_A p_B, \qquad r^2 = \frac{D^2}{p_A(1-p_A)\,p_B(1-p_B)}$$

Expected site frequency spectrum under constant size, where $\xi_i$ is the number of sites with derived-allele count $i$:

$$E[\xi_i] = \frac{\theta}{i}$$

**Key Points**

- Observed human $\pi$ is about $8\text{–}10\times10^{-4}$. Solving $N_e=\pi/(4\mu)$ gives a long-term effective population size of roughly 10,000–20,000, depending on the mutation rate assumed ($\mu\approx 1.2\times10^{-8}$ to $2.5\times10^{-8}$ per site per generation). This is far smaller than the present census size of billions, reflecting ancestral bottlenecks and recent explosive growth.
- $N_e$ estimates are model-dependent, and values vary by method and mutation-rate calibration.

### Types of Genetic Variation

| Variant class | Size range | Typical features | Detection |
| --- | --- | --- | --- |
| SNV / SNP | 1 bp | Most numerous. Transitions outnumber transversions (Ti/Tv ≈ 2.0–2.1 genome-wide) | Short-read sequencing, arrays |
| Small indel | 1–50 bp | Frameshifts in coding regions are often deleterious | Short-read sequencing |
| Microsatellite (STR) | 1–6 bp repeat units | High mutation rate (about $10^{-3}$–$10^{-4}$ per generation); forensic and genealogical use | PCR fragment analysis, sequencing |
| Minisatellite / VNTR | 10–100 bp units | Highly variable repeat count | Long-read sequencing, PCR |
| Copy-number variant (CNV) | ≥50 bp up to Mb | Gene dosage differences (e.g., *AMY1*) | Read depth, arrays, long reads |
| Inversion | kb–Mb | Can suppress recombination; some are polymorphic (e.g., 17q21.31 *MAPT* region) | Long reads, optical mapping |
| Mobile element insertion | ~300 bp (Alu), up to ~6 kb (L1) | Ongoing retrotransposition creates polymorphic insertions | Short and long reads |
| Mitochondrial variants | 16,569 bp genome | Maternal inheritance, heteroplasmy possible | Targeted or whole-genome sequencing |

**Key Points**

- A typical genome from large-scale reference sequencing carries roughly 4.1–5.0 million variant sites, about 2,100–2,500 structural variants, roughly 10,000–12,000 protein-altering variants, and around 150–180 protein-truncating variants (values from short-read reference panels; exact numbers vary with ancestry, coverage, and calling method).
- Single-nucleotide differences between two genomes total a few million bases, whereas structural variants affect on the order of tens of megabases. This is why differences between two genomes depend strongly on whether SVs are included.

### Mutation: The Source of New Variation

- **Germline mutation rate:** about $1.2\times10^{-8}$ per base pair per generation, producing roughly 60–80 de novo single-nucleotide mutations per diploid genome per generation.
- **Parental age effect:** most de novo mutations arise in the paternal germline, with about one to two additional mutations per year of paternal age. Maternal age contributes a smaller increase.
- **CpG hypermutability:** methylated CpG dinucleotides deaminate to TpG, mutating about 10-fold faster than other sites.
- **Mutation spectrum:** transitions (C↔T, A↔G) dominate over transversions. Population-specific mutation-spectrum differences have been reported, for example enrichment of TCC→TTC changes in Europeans (the underlying cause is debated).
- **Mitochondrial DNA** has a higher per-base mutation rate than nuclear DNA, and the Y chromosome is transmitted only through males.

**Example**

For a gene of 10 kb coding sequence, the expected number of new mutations per gamete per generation is $10{,}000\times1.2\times10^{-8}=1.2\times10^{-4}$, about 1 in 8,300 gametes.

### Evolutionary Forces Shaping Diversity

```mermaid
flowchart TD
    M["Mutation: new alleles"] --> V["Standing genetic variation"]
    R["Recombination: new haplotypes"] --> V
    G["Gene flow and admixture"] --> V
    V --> D["Genetic drift: random frequency change"]
    V --> S["Natural selection"]
    S --> S1["Purifying: removes deleterious alleles"]
    S --> S2["Positive: sweeps advantageous alleles"]
    S --> S3["Balancing: maintains polymorphism"]
    D --> P["Observed patterns of diversity"]
    S1 --> P
    S2 --> P
    S3 --> P
    P --> P1["Allele frequency spectrum"]
    P --> P2["Linkage disequilibrium"]
    P --> P3["Population differentiation FST"]
```

#### Genetic Drift and Founder Effects

Heterozygosity decays in a finite population of $N$ diploid individuals as:

$$H_t = H_0\left(1-\frac{1}{2N}\right)^t$$

**Example**

For a population of $N=100$ diploids over $t=100$ generations:

$$\frac{H_t}{H_0} = \left(1-\frac{1}{200}\right)^{100} = 0.995^{100} \approx 0.606$$

About 60.6% of the starting heterozygosity remains. A prolonged small population size therefore erodes diversity, and founder events and bottlenecks have lasting effects.

#### Natural Selection

- **Purifying selection** removes deleterious variants, producing low diversity near functionally constrained genes and an excess of rare alleles at damaging sites.
- **Positive selection** drives beneficial alleles toward fixation. It reduces nearby diversity (a selective sweep), and partial sweeps leave extended haplotype homozygosity.
- **Balancing selection** maintains polymorphism through heterozygote advantage, frequency-dependent selection, or fluctuating environments.

For heterozygote advantage with fitnesses $w_{AA}=1-s$, $w_{Aa}=1$, $w_{aa}=1-t$, the stable equilibrium frequency of $A$ is:

$$\hat{p} = \frac{t}{s+t}$$

**Example**

For the sickle-cell polymorphism at *HBB* with illustrative values $s=0.15$ (malaria susceptibility of the normal homozygote) and $t\approx1$ (severe disease in the homozygous sickle genotype), $\hat{p}=1/1.15\approx0.87$ and $\hat{q}\approx0.13$. These numbers illustrate the model only. Real selection coefficients are context-dependent and vary by region and time.

#### Gene Flow and Admixture

Migration homogenizes allele frequencies between populations, and admixture creates novel combinations of ancestry segments. Admixed populations, such as many African American and Latin American groups, carry genomes that are mosaics of ancestry tracts whose lengths shrink over generations through recombination. Average ancestry proportions vary widely among individuals. African American genomes, for instance, average roughly three-quarters African and one-quarter European ancestry, with large individual variation.

### Demographic History and Global Patterns

```mermaid
flowchart TD
    A["Structured ancestral populations in Africa"] --> B["Deep divergence of some African lineages"]
    A --> C["Ancestors of non-African populations"]
    C --> D["Out-of-Africa dispersal bottleneck"]
    D --> E["Admixture with Neanderthals"]
    D --> F["Spread across Eurasia, Oceania, Americas"]
    E --> F
    F --> G["Admixture with Denisovans in some Asian and Oceanian lineages"]
    F --> H["Neolithic farming expansions"]
    H --> I["Bronze Age migrations and further mixing"]
    I --> J["Rapid recent population growth: excess rare variants"]
```

#### Out of Africa and Serial Founder Effects

- Anatomically modern humans originated in Africa, where genetic diversity is greatest. Some of the deepest divergences among living human lineages (e.g., Khoe-San lineages) are estimated at roughly 200,000–300,000 years ago, though dates depend on the model and mutation rate.
- Ancestors of present-day non-Africans passed through a bottleneck during a dispersal commonly dated to about 50,000–70,000 years ago, reducing diversity.
- Heterozygosity declines approximately linearly with geographic distance from East Africa along likely migration routes. This is consistent with a series of small founder events as populations expanded.
- Linkage disequilibrium extends over longer segments in non-African populations, and the number of private alleles is highest in African populations.

#### Archaic Introgression

| Archaic source | Approximate ancestry in modern humans | Notes |
| --- | --- | --- |
| Neanderthals | About 1–2% in present-day non-Africans | Smaller amounts in Africans, partly from back-migration into Africa. Introgressed alleles affect immunity, skin, and metabolic traits |
| Denisovans | Up to about 3–6% in some Oceanian and Southeast Asian populations; lower in other Asian groups | Includes the high-altitude *EPAS1* haplotype found in Tibetans |
| Unidentified "ghost" archaic lineage(s) in Africa | Estimated in the range of a few percent to higher in some West African populations | [Inference] Estimates are model-based and vary substantially between studies |

Introgressed segments are depleted in regions of high gene density and on the X chromosome, consistent with purifying selection against archaic alleles in a modern human background. [Inference] This is commonly attributed to reduced fitness of hybrids and mutation load in smaller archaic populations.

#### Ancient DNA Insights

Ancient genomes show that present-day European ancestry is largely a mixture of at least three source groups: Western Hunter-Gatherers, Early European Farmers (from Anatolian Neolithic ancestry), and Steppe pastoralist ancestry linked to the Yamnaya culture. Similar layered mixtures are documented in other regions, and present-day populations are often poor proxies for ancient ones.

#### Recent Population Growth

Explosive growth over the last few thousand years produced a large excess of rare, young variants. Most variants in large sequencing panels have very low frequency, with only a few million being common (minor allele frequency above 5%). Many rare variants are population-specific, which matters for clinical variant interpretation.

### Apportionment of Human Genetic Variation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="640" height="280" role="img">
<rect x="0" y="0" width="640" height="280" fill="#ffffff" stroke="#999999" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Apportionment of Human Genetic Variation (svg_diagram)</text>
<text x="20" y="48" font-family="Arial, sans-serif" font-size="11" fill="#444444">Illustrative values from Lewontin (1972), classical protein polymorphisms; later DNA-based studies often report 90–95% within populations</text>
<text x="20" y="92" font-family="Arial, sans-serif" font-size="12" fill="#111111">Within populations</text>
<rect x="20" y="98" width="427" height="28" fill="#2a6fb0" />
<text x="455" y="117" font-family="Arial, sans-serif" font-size="12" fill="#111111">85.4%</text>
<text x="20" y="152" font-family="Arial, sans-serif" font-size="12" fill="#111111">Among populations within a major group</text>
<rect x="20" y="158" width="42" height="28" fill="#3d9970" />
<text x="70" y="177" font-family="Arial, sans-serif" font-size="12" fill="#111111">8.3%</text>
<text x="20" y="212" font-family="Arial, sans-serif" font-size="12" fill="#111111">Among major groups</text>
<rect x="20" y="218" width="32" height="28" fill="#d9822b" />
<text x="60" y="237" font-family="Arial, sans-serif" font-size="12" fill="#111111">6.3%</text>
<text x="20" y="266" font-family="Arial, sans-serif" font-size="10" fill="#444444">Bar length proportional to the percentage of total variance (500 px = 100%)</text>
</svg>

**Key Points**

- Most variation is found between individuals within any given population. Any single population contains most of the allelic variation present in the whole species.
- **Lewontin's fallacy** (named in a critique by A. W. F. Edwards) refers to the inference that low between-group variance at individual loci means groups cannot be distinguished. Because allele frequencies at many loci are correlated, combinations of hundreds or thousands of markers can reliably infer an individual's geographic ancestry. This does not imply discrete, biologically bounded "races."
- Human variation is largely **clinal**: allele frequencies change gradually with geography (isolation by distance), with some sharper breaks where geographic barriers or historical events limited gene flow.
- Typical $F_{ST}$ values among continental-scale groups for genome-wide SNPs are on the order of 0.05–0.15, whereas many other mammal species show much higher values. Values depend on the markers, populations, and estimator used.
- Different traits have different geographic distributions. Skin pigmentation, for example, follows environmental gradients (ultraviolet radiation) and has independent genetic bases in different populations, so a single trait does not predict ancestry or other traits.
- "Race" is a social and historical category. Genetic ancestry is a quantitative, continuous description of genealogical origin. Equating the two is a common error.

### Uniparental and Sex-Linked Markers

| Marker | Inheritance | Recombination | Key features |
| --- | --- | --- | --- |
| mtDNA | Maternal (typically) | Essentially none | High copy number, high mutation rate; haplogroups L0–L6 (African), M, N and derived lineages |
| Y chromosome (non-recombining region) | Paternal | None across most of its length | Haplogroups A, B, C–T; used for paternal lineage and population history |
| X chromosome | Both, with 2:1 female:male transmission | Recombines in females | Effective population size about three-quarters that of autosomes, so lower expected diversity |

- The **time to the most recent common ancestor (TMRCA)** of all human mtDNA ("mitochondrial Eve") is roughly 150,000–200,000 years, and for the Y chromosome ("Y-chromosomal Adam") estimates range roughly 200,000–300,000 years and are model-sensitive. These individuals were not the only ancestors of humanity. Other contemporaries also contributed autosomal DNA.
- Single-locus TMRCAs differ among loci because each locus has its own genealogy. For a sample of $n$ sequences from a constant-size diploid population, the expected TMRCA is approximately $4N_e(1-1/n)$ generations.
- Uniparental markers reveal sex-biased demographic processes, such as sex-specific migration and differences in reproductive variance.

### Linkage Disequilibrium and Haplotype Structure

- Recombination breaks down associations between nearby alleles at a rate set by genetic distance, so LD declines with physical distance, with sharp local peaks (recombination hotspots) mostly guided by PRDM9 binding.
- **Haplotype blocks** and **tag SNPs** allow genotyping arrays to capture much of the variation with a subset of markers.
- LD decays faster in African populations (older, larger effective population sizes) than elsewhere, so fine-mapping resolution is typically higher in African-ancestry samples.
- LD structure differs across ancestries, which affects how well genotype arrays, imputation panels, and polygenic scores transfer between populations.

### Adaptive Variation: Selected Case Studies

| Locus / variant | Phenotype or function | Population distribution | Selective context |
| --- | --- | --- | --- |
| *LCT* enhancer in *MCM6* (e.g., −13910*T) | Lactase persistence into adulthood | Several independent alleles in Europe, East Africa, and the Arabian peninsula | Dairying and pastoralism |
| *HBB* (HbS, E6V) | Sickle-cell trait/disease | Regions with historical malaria | Heterozygote advantage against *Plasmodium falciparum* |
| *ACKR1* (Duffy-null, FY*O) | Absence of Duffy antigen on red cells | Near fixation in much of sub-Saharan Africa | Protection against *Plasmodium vivax* |
| *G6PD* variants | Enzyme deficiency | Malaria-endemic regions | Partial protection from malaria |
| *EPAS1*, *EGLN1* | Hypoxia response | Tibetan high-altitude populations (*EPAS1* haplotype of Denisovan-like origin) | High-altitude adaptation. Andean and Ethiopian highlanders use different genetic routes |
| *SLC24A5* (A111T), *SLC45A2* | Lighter skin pigmentation | High frequency in Europeans | Independent depigmentation pathways exist in East Asian populations |
| *EDAR* (V370A) | Hair thickness, tooth shape, sweat gland density | High frequency in East Asians and Native Americans | Selection pressure debated [Inference] |
| *APOL1* (G1, G2) | Trypanosome resistance; kidney disease risk | African ancestry | Protection from African trypanosomiasis with a cost for kidney disease |
| *AMY1* copy number | Salivary amylase dosage | Higher on average in populations with starch-rich diets | Dietary adaptation (associations vary across studies) |
| *ALDH2* (rs671, Glu504Lys) | Alcohol flush reaction | Common in East Asians | Possible protective or pathogen-related effects [Speculation] |
| *CCR5*-Δ32 | HIV-1 entry resistance in homozygotes | About 10% in some northern European populations | Historical selective pressure is debated |
| *FADS* cluster | Fatty-acid desaturation | Regional differences | Diet-related selection |
| *HLA* region | Antigen presentation | Global, extremely polymorphic | Balancing selection from pathogen pressure |

**Key Points**

- Many adaptations involve soft sweeps or polygenic adaptation, where small allele-frequency shifts occur at many loci, so they are not detectable by classic sweep scans alone.
- Convergent adaptation is common. Different populations can reach similar phenotypes through different genetic changes (e.g., lactase persistence, high-altitude tolerance, skin pigmentation).

### Deleterious Variation and Genetic Load

- Each person carries a substantial number of mildly deleterious variants and a smaller number of damaging loss-of-function (LoF) variants, many in heterozygous form.
- Large exome and genome aggregations such as gnomAD (hundreds of thousands of individuals in its recent releases) show that most LoF and damaging missense variants are very rare, consistent with purifying selection.
- Gene-level constraint metrics (for example, the observed-to-expected LoF ratio) identify genes intolerant to heterozygous LoF variation.
- **Founder effects and bottlenecks** raise the frequency of certain recessive disorders in specific populations (for example, the Finnish disease heritage, and Tay–Sachs and certain other disorders in Ashkenazi Jewish ancestry), while **consanguinity** increases autozygosity and recessive disease burden.
- Whether out-of-Africa populations carry a higher "load" of deleterious variants than Africans depends on the model, the definition of load (additive vs. recessive), and demographic assumptions, and the evidence is debated. [Inference] Differences are likely modest relative to variation among individuals.

### The Highly Polymorphic HLA Region

- The human leukocyte antigen (HLA) region on chromosome 6p21 encodes antigen-presenting molecules and is the most polymorphic region of the genome, with tens of thousands of alleles catalogued across the classical loci.
- Variation is maintained by balancing selection driven by pathogen diversity, and by mate-choice or maternal–fetal interactions in some models (evidence varies).
- HLA matching matters for transplantation, and specific alleles are associated with autoimmune disease and drug hypersensitivity (e.g., *HLA-B*57:01* with abacavir hypersensitivity; *HLA-B*15:02* with carbamazepine-induced Stevens–Johnson syndrome in several Asian populations).
- Because of its complexity and high polymorphism, the HLA region is poorly handled by single-reference short-read alignment and benefits from dedicated typing tools and pangenome references.

### Major Resources and Reference Datasets

| Resource | Description |
| --- | --- |
| Human Genome Project | First reference human genome, completed 2003 |
| T2T-CHM13 | First gapless, telomere-to-telomere human genome assembly (2022) |
| International HapMap Project | Early genome-wide map of common variants and LD in several populations |
| 1000 Genomes Project | Low-coverage sequencing of 2,504 individuals from 26 populations across five continental groups in its final phase; widely used for imputation and reference allele frequencies |
| Human Genome Diversity Project (HGDP) | Cell-line panel from globally distributed populations, later sequenced at high coverage |
| Simons Genome Diversity Project | High-coverage genomes from many diverse populations |
| gnomAD | Aggregated exome and genome variant frequencies from hundreds of thousands of individuals; widely used for clinical variant interpretation |
| UK Biobank, All of Us, TOPMed, H3Africa, GenomeAsia 100K | Large population cohorts and consortia emphasizing different ancestries and phenotypes |
| Human Pangenome Reference Consortium | Graph-based pangenome built from diverse, high-quality haplotype assemblies, intended to reduce reference bias |

**Key Points**

- Historically, a large majority (often cited as roughly 80–90% depending on the year and study type) of genome-wide association study participants have been of European ancestry, which limits discovery and prediction accuracy for other groups.
- A single linear reference genome introduces **reference bias**, so reads from divergent haplotypes align poorly. Graph pangenomes and long-read assemblies reduce this bias.

### Analytical Methods

| Method | Purpose |
| --- | --- |
| Principal component analysis (PCA) | Summarizes genome-wide variation into axes that often mirror geography and ancestry |
| STRUCTURE / ADMIXTURE | Model-based estimation of ancestry proportions from $K$ assumed ancestral components |
| $F_{ST}$ (Weir–Cockerham, Hudson) | Pairwise population differentiation with sample-size corrections |
| $f$-statistics ($f_2$, $f_3$, $f_4$) and $D$-statistics (ABBA–BABA) | Tests of admixture and tree-like relationships |
| PSMC / MSMC | Infers historical effective population size and population-split times from genome sequences |
| Site frequency spectrum (SFS) methods | Fit demographic models to allele-frequency distributions |
| IBD / ROH analysis | Detects shared segments, recent relatedness, and inbreeding |
| iHS, XP-EHH, composite likelihood scans | Detect selective sweeps from haplotype or frequency patterns |
| Local ancestry inference | Assigns ancestry to chromosomal segments in admixed individuals |

The ABBA–BABA statistic for testing gene flow between populations $P_2$ and $P_3$ using an outgroup $O$:

$$D = \frac{N_{ABBA} - N_{BABA}}{N_{ABBA} + N_{BABA}}$$

Under no gene flow (a strict tree), $D\approx0$. A significant positive or negative value indicates excess allele sharing consistent with admixture. The $f_3$ statistic for target $C$ and sources $A, B$ is:

$$f_3(C;A,B)=E[(c-a)(c-b)]$$

A significantly negative $f_3$ is evidence that $C$ is admixed between lineages related to $A$ and $B$.

### Worked Example: Computing Differentiation Between Two Populations

Consider three SNPs and two equally sized populations with the following alternate-allele frequencies:

| SNP | Population 1 ($p_1$) | Population 2 ($p_2$) |
| --- | --- | --- |
| 1 | 0.50 | 0.30 |
| 2 | 0.10 | 0.10 |
| 3 | 0.80 | 0.20 |

For SNP 1: $H_1=2(0.5)(0.5)=0.50$, $H_2=2(0.3)(0.7)=0.42$, so $H_S=0.46$. The pooled frequency is $\bar{p}=0.40$, so $H_T=2(0.4)(0.6)=0.48$ and $F_{ST}=(0.48-0.46)/0.48\approx0.0417$.

**Example**

```python
import numpy as np

# Alternate-allele frequencies at 3 SNPs in two equally sized populations
p1 = np.array([0.50, 0.10, 0.80])
p2 = np.array([0.30, 0.10, 0.20])

def expected_het(p):
    return 2 * p * (1 - p)

H_S = (expected_het(p1) + expected_het(p2)) / 2   # mean within-population heterozygosity
p_bar = (p1 + p2) / 2                             # pooled allele frequency
H_T = expected_het(p_bar)                         # total heterozygosity

fst_per_snp = (H_T - H_S) / H_T
fst_ratio_of_averages = (H_T.sum() - H_S.sum()) / H_T.sum()

print("H_S per SNP:", np.round(H_S, 4))
print("H_T per SNP:", np.round(H_T, 4))
print("Per-SNP FST:", np.round(fst_per_snp, 4))
print("Ratio-of-averages FST:", round(float(fst_ratio_of_averages), 4))
```

**Output**

```text
H_S per SNP: [0.46 0.18 0.32]
H_T per SNP: [0.48 0.18 0.5 ]
Per-SNP FST: [0.0417 0.     0.36  ]
Ratio-of-averages FST: 0.1724
```

**Key Points**

- The "ratio of averages" (summing numerators and denominators across loci before dividing) is generally preferred over the "average of ratios" because it is less sensitive to low-diversity loci.
- This simplified estimator assumes equal-sized populations and no sampling error. Real data analyses should use estimators with finite-sample corrections (e.g., Weir–Cockerham or Hudson). Numerical outputs may vary slightly across library versions and print settings.

### Practical Workflow: Population Genetic Analysis with Standard Tools

The following is a typical outline. Command-line options differ between tool versions, so consult the current documentation for each tool.

```bash
# 1. Quality-control a multi-sample VCF (biallelic SNPs, minor allele frequency, missingness)
bcftools view -m2 -M2 -v snps input.vcf.gz -Oz -o snps.vcf.gz
plink2 --vcf snps.vcf.gz --maf 0.01 --geno 0.05 --make-bed --out qc

# 2. Prune variants in strong LD before PCA / ADMIXTURE
plink2 --bfile qc --indep-pairwise 50 5 0.2 --out prune
plink2 --bfile qc --extract prune.prune.in --make-bed --out pruned

# 3. Principal component analysis
plink2 --bfile pruned --pca 10 --out pca

# 4. Ancestry proportions for K = 2..6 with cross-validation
for K in 2 3 4 5 6; do admixture --cv pruned.bed $K | tee log${K}.out; done
```

A Python sketch using the `scikit-allel` library for diversity statistics (API details may vary between versions):

```python
import allel
import numpy as np

callset = allel.read_vcf("snps.vcf.gz")
gt = allel.GenotypeArray(callset["calldata/GT"])
ac = gt.count_alleles()

# Nucleotide diversity and Tajima's D over 100 kb windows
pos = callset["variants/POS"]
pi, windows, n_bases, counts = allel.windowed_diversity(pos, ac, size=100_000)
D, windows_d, counts_d = allel.windowed_tajima_d(pos, ac, size=100_000)

# Hudson FST between two sample subsets (indices defined by population labels)
pop1_idx, pop2_idx = np.arange(0, 50), np.arange(50, 100)
ac1 = gt.take(pop1_idx, axis=1).count_alleles()
ac2 = gt.take(pop2_idx, axis=1).count_alleles()
num, den = allel.hudson_fst(ac1, ac2)
fst = np.sum(num) / np.sum(den)
```

### Biomedical and Societal Applications

#### Medical Genetics

- **Monogenic disease:** carrier frequencies vary by population (e.g., *HBB* variants, *CFTR* ΔF508, *HEXA*), which informs carrier screening programs.
- **Complex traits:** genome-wide association studies (GWAS) test millions of common variants. The distribution of causal variants and LD patterns differ among ancestries, so effect estimates and tag SNPs may not transfer perfectly.
- **Polygenic scores (PGS):** predictive accuracy generally declines when scores trained in one ancestry are applied to another, with reported reductions of several-fold for African-ancestry individuals relative to European-ancestry individuals in published comparisons. Inclusion of diverse reference cohorts and ancestry-aware methods improves portability.
- **Variant interpretation:** a variant common in one population may be rare or absent in another, and reference databases lacking diverse samples can lead to misclassification of benign variants as pathogenic.

#### Pharmacogenomics

- Allele frequencies of drug-metabolizing variants differ among populations. Examples include *CYP2C19* loss-of-function alleles (affecting clopidogrel activation), *CYP2D6* copy-number and activity variants (affecting codeine and tamoxifen), *TPMT* and *NUDT15* (thiopurines), and *VKORC1* with *CYP2C9* (warfarin dosing).
- Frequencies vary substantially within as well as between populations, so ancestry is a poor substitute for direct genotyping.

#### Forensics and Genealogy

- Forensic identification relies on STR panels (the core CODIS panel comprises 20 loci in current use in the United States) and increasingly on SNP-based and sequencing-based methods.
- Match statistics must account for population structure, using subpopulation correction factors such as $\theta$ (an $F_{ST}$-like parameter).
- Consumer ancestry reports estimate ancestry proportions against reference panels. Results depend on panel composition and algorithm and should be read as statistical estimates.

#### Ethics and Equity

- Underrepresentation of non-European ancestries in genomic research limits clinical benefit and may widen health disparities.
- Indigenous and community data sovereignty frameworks, informed consent, and benefit sharing are central to responsible sampling.
- Genetic data can reveal relatives and ancestry, raising privacy and re-identification concerns, including through public genealogy databases.
- Misuse of genetics to justify racial hierarchy (genetic essentialism or determinism) is unsupported by the data. Most phenotypic variation reflects the combined influence of many variants and environment.

### Common Misconceptions

| Misconception | Accurate picture |
| --- | --- |
| Humans of different continents are genetically very different | Humans are highly similar. Most variation occurs within populations, and non-African diversity largely subsets African diversity |
| Distinct genetic "races" exist | Variation is mostly clinal and overlapping. Genetic ancestry is continuous and multi-dimensional |
| Neanderthals were fully replaced with no genetic legacy | Many present-day humans carry Neanderthal-derived alleles. Archaic ancestry is a minor but biologically relevant component |
| Variation in a trait implies genetic differences between groups | Within-group heritability does not explain between-group differences, which can reflect environment and population history |
| "Mitochondrial Eve" was the only woman alive in her time | She is the most recent common matrilineal ancestor, and her contemporaries also contributed autosomal DNA |
| Rare variants are insignificant | Rare variants collectively account for much of an individual's deleterious load and a substantial share of Mendelian disease |
| More common variants are always older | Allele age and frequency are correlated, but demographic history and selection can distort the relationship |

**Conclusion**

Human genetic diversity is modest in magnitude but rich in structure. It emerges from a species history marked by an African origin, structured ancestral populations, a dispersal bottleneck, archaic admixture, local adaptation, and recent explosive growth. Quantifying it requires attention to variant type, summary statistics ($\pi$, $H_E$, $F_{ST}$, LD), and demographic models. Interpreting it responsibly means recognizing that variation is continuous, mostly shared among populations, and shaped by environment and history, and that representative sampling is necessary for both scientific accuracy and equitable medicine.

**Related Topics**

- Population genetics theory: Wright–Fisher model, coalescent theory, and effective population size
- Neanderthal and Denisovan genomes and archaic introgression
- Ancient DNA methods and prehistoric migrations
- Mitochondrial and Y-chromosome phylogeography
- Genome-wide association studies and polygenic risk scores
- Pharmacogenomics and population-specific drug response
- Structural variation, long-read sequencing, and pangenomes
- Natural selection scans (iHS, XP-EHH, composite likelihood methods)
- Ethical, legal, and social implications (ELSI) of human genomics
- Mutation rate evolution and the molecular clock in primates