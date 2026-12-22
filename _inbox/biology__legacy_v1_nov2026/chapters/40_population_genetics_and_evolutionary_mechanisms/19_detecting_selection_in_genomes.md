## Detecting Selection in Genomes


### Overview

**Natural selection** changes allele frequencies in a population according to the fitness effects of genetic variants. Because selection acts on particular loci while demographic processes (drift, migration, bottlenecks, expansions) act on the whole genome, selection can be detected as a **locus-specific departure from a neutral, demography-aware null model**.

Methods for detecting selection fall into several families, depending on which genomic signature they target:

- **Between-species divergence at coding sites** (nonsynonymous versus synonymous change).
- **The site frequency spectrum (SFS)** within a population.
- **Linkage disequilibrium (LD) and haplotype structure** around a focal allele.
- **Population differentiation** between populations, ecotypes, or time points.
- **Genealogical structure** (coalescent trees, ancestral recombination graphs).
- **Allele-frequency trajectories** through time (ancient DNA, experimental evolution).
- **Genotype–environment associations** and **polygenic shifts** across many loci.
- **Evolutionary constraint** measured from cross-species conservation or from depletion of variation within species.

No single statistic is universally best. Statistics differ in the type of selection they detect, the evolutionary time window they cover, and their sensitivity to confounders such as demography and background selection. Reliable inference usually combines several statistics with simulations under an explicit demographic model.

### Foundations

#### Key Terms

- **Selection coefficient ($s$):** The relative fitness advantage ($s>0$) or disadvantage ($s<0$) of a genotype or allele.
- **Effective population size ($N_e$):** The size of an idealized Wright–Fisher population that would experience the same amount of genetic drift as the real population. Selection is effective when $|N_e s| \gg 1$ and nearly neutral when $|N_e s| \lesssim 1$.
- **Substitution:** A mutation that has reached fixation in a population or species.
- **Genetic hitchhiking:** The change in frequency of neutral variants that are physically linked to a selected variant.
- **Selective sweep:** The reduction in linked genetic variation caused by a beneficial allele rising rapidly in frequency.
- **Recombination rate ($r$):** The per-base-pair, per-generation probability of a crossover between two sites. It determines how far a sweep's footprint extends.
- **Site frequency spectrum (SFS):** The distribution of allele counts across polymorphic sites in a sample. The **unfolded** SFS requires knowing which allele is ancestral. The **folded** SFS uses only minor allele counts.

#### Fixation Probability

For a new mutation in a diploid population with additive effect $s$ per copy (genotype fitnesses $1$, $1+s$, $1+2s$), the Kimura approximation gives the fixation probability starting from frequency $p = \frac{1}{2N}$:

$$u \approx \frac{1-e^{-2s N_e/N}}{1-e^{-4N_e s}}$$

For a beneficial allele with $N_e = N$ and $N_e s \gg 1$, this reduces to approximately $u \approx 2s$ (Haldane's result). Most new beneficial mutations are therefore lost to drift while rare, and those that escape rise quickly. The ratio of the substitution rate to the neutral rate is approximately:

$$\frac{k}{\mu} \approx \frac{4N_e s}{1-e^{-4N_e s}}$$

This ratio is about 1 for nearly neutral mutations, much greater than 1 under positive selection, and approaches 0 under strong purifying selection. It underlies the interpretation of $d_N/d_S$.

#### Timescales of Detectability

Different signatures persist for different lengths of time. The orders of magnitude below are approximate and depend on $N_e$, recombination rate, selection strength, and the statistic used.

| Signature | Approximate Detection Window | Notes |
| --- | --- | --- |
| Elevated $d_N/d_S$ or MK-test signal | Entire divergence between species (millions of years) | Averages over a gene, so it detects recurrent or sustained selection |
| SFS distortions after a hard sweep | A fraction of $N_e$ generations after fixation | Skew toward rare variants recovers as new mutations arise |
| Long-range haplotype homozygosity (EHH-based) | Ongoing or recently completed sweeps, often incomplete sweeps | Decays quickly because recombination breaks down haplotypes |
| Population differentiation ($F_{ST}$-based) | Since the populations split | Depends on divergence time and gene flow |
| Balancing selection (trans-species polymorphism) | Can span millions of years | Long coalescence times leave excess diversity |
| Time-series allele frequency change | Observation period only | Directly measures change and does not rely on a null of linked variation |

### Modes of Selection and Their Signatures

| Mode of Selection | Mechanism | Expected Genomic Signature |
| --- | --- | --- |
| Purifying (negative) selection | Removes deleterious alleles | Low $d_N/d_S$, high conservation, low diversity at functional sites, excess rare variants among nonsynonymous variants |
| Hard sweep | A single new beneficial mutation sweeps to fixation | Strong dip in diversity, excess rare variants, long extended haplotype, high LD on each side of the site, but low LD across the site |
| Soft sweep from standing variation | A pre-existing allele on several haplotypes becomes beneficial | Modest diversity reduction, several high-frequency haplotypes |
| Soft sweep from recurrent mutation | Multiple independent new mutations of the same beneficial type | Multiple haplotype backgrounds carrying the allele |
| Partial (incomplete) sweep | The beneficial allele has not yet fixed | High-frequency allele on an unusually long haplotype |
| Background selection (BGS) | Linked deleterious variants removed | Genome-wide reduction in diversity correlated with gene density and low recombination, mild excess of rare variants |
| Balancing selection (heterozygote advantage, negative frequency dependence, spatially or temporally varying selection) | Maintains multiple alleles | Excess intermediate-frequency variants, elevated local diversity, deep coalescence times, sometimes trans-species polymorphism |
| Local adaptation | Different alleles favored in different environments | High $F_{ST}$ at the locus relative to genome background, correlation of allele frequency with environmental variables |
| Polygenic adaptation | Small coordinated frequency shifts at many trait-associated loci | Directional shift in trait-associated allele frequencies, detectable only by aggregating loci |
| Adaptive introgression | Beneficial allele transferred between populations or species | Divergent haplotype with high similarity to the donor, unusually long introgressed tract |

### Theory Behind the Signatures

#### Hard Sweeps and Hitchhiking

When a beneficial allele rises from a single copy to fixation, linked neutral variants rise with it unless recombination moves them onto a non-selected background. Three expectations follow:

1. **Reduced diversity.** Neutral variation near the selected site is mostly eliminated, producing a valley in diversity whose width scales approximately with $s/r$ (the ratio of selection strength to recombination rate), with a logarithmic correction involving $N_e s$. Stronger selection and lower recombination produce wider valleys.
2. **Excess of rare variants.** After fixation, new mutations accumulate on the single surviving haplotype and are initially at low frequency. This produces a negative Tajima's $D$ in the swept region.
3. **Characteristic LD pattern.** LD is high on each side of the selected site but is low or absent between the two flanks, because the sweep has left separate haplotype blocks on each side (as used by $\omega$-type statistics).

The time to complete a sweep for an additive allele is on the order of $\frac{2}{s}\ln(N_e)$ generations. The exact constant depends on the dominance and ploidy convention, so this should be treated as an approximate scale. Strong selection produces fast sweeps and broad footprints.

The figure below shows the idealized diversity valley around a hard sweep.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>Hard Sweep Diversity Valley (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Hard Sweep Diversity Valley (svg_diagram)</text>

<line x1="80" y1="290" x2="590" y2="290" stroke="#333333" stroke-width="2" />
<line x1="80" y1="60" x2="80" y2="290" stroke="#333333" stroke-width="2" />

<line x1="74" y1="90" x2="80" y2="90" stroke="#333333" />
<line x1="74" y1="290" x2="80" y2="290" stroke="#333333" />
<text x="68" y="94" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">1.0</text>
<text x="68" y="294" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="26" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222" transform="rotate(-90 26 180)">Relative diversity (pi / pi_0)</text>
<text x="335" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Genomic position (distance from selected site)</text>

<line x1="80" y1="90" x2="580" y2="90" stroke="#888888" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="585" y="86" font-family="Arial, sans-serif" font-size="11" fill="#666666">neutral</text>
<text x="585" y="99" font-family="Arial, sans-serif" font-size="11" fill="#666666">expectation</text>

<line x1="320" y1="60" x2="320" y2="290" stroke="#d62728" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="320" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#d62728">selected site</text>

<path d="M 80 90 C 200 90, 250 260, 320 260 C 390 260, 440 90, 560 90" fill="none" stroke="#1f6feb" stroke-width="3" />
<text x="335" y="250" font-family="Arial, sans-serif" font-size="12" fill="#1f6feb">reduced diversity</text>

<line x1="205" y1="305" x2="435" y2="305" stroke="#2ca02c" stroke-width="2" />
<line x1="205" y1="299" x2="205" y2="311" stroke="#2ca02c" stroke-width="2" />
<line x1="435" y1="299" x2="435" y2="311" stroke="#2ca02c" stroke-width="2" />
<text x="320" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#2ca02c">width ~ s / r (approximate)</text>
</svg>

#### Soft Sweeps and Partial Sweeps

In a **soft sweep**, more than one haplotype carries the beneficial allele at the time selection begins. Soft sweeps arise when the beneficial allele is already segregating (selection on standing variation) or when the population-scaled beneficial mutation rate $\theta_A = 4N_e\mu_A$ is large enough that multiple independent mutations contribute. As a rule of thumb, $\theta_A \ll 1$ favors hard sweeps and $\theta_A \gtrsim 1$ favors soft sweeps. SFS-based tests tend to have low power for soft sweeps because the diversity valley is shallow. Haplotype-frequency statistics such as H12 and H2/H1 are designed for them.

#### Background Selection

Deleterious mutations continually arise and are removed, and linked neutral variants are removed with them. Under a simple model, diversity at a neutral site is reduced by a factor:

$$B = \frac{\pi}{\pi_0} \approx \exp\left(-\frac{U}{s_{\text{eff}}}\right)$$

where $U$ is the genomic deleterious mutation rate for the linked region and $s_{\text{eff}}$ is an effective selection-and-recombination scale (the approximation holds for tightly linked regions, and recombination weakens the effect). BGS reduces local effective population size, producing signals similar to weak sweeps. It is therefore both a confounder for sweep scans and an important component of an appropriate null model.

#### Balancing Selection

Balancing selection keeps alleles at intermediate frequency for long periods. The coalescence time of the alleles becomes long, so linked neutral diversity accumulates and the SFS is enriched for intermediate-frequency variants. The HKA test, Tajima's $D$ (positive values), and the non-central deviation (NCD) statistic target this pattern. Examples include the human MHC/HLA genes and the sickle-cell allele *HbS* at *HBB*.

#### Polygenic Adaptation

If a trait is controlled by many loci, selection on the trait changes allele frequencies at each locus only slightly, and no single locus shows a sweep. Detection therefore uses information from genome-wide association studies (GWAS) to test whether trait-increasing alleles are systematically at higher frequency in one population or lineage than expected under drift, for example with the $Q_X$ statistic. Such tests are sensitive to uncorrected population stratification in the GWAS effect-size estimates, and the strength of some published polygenic-adaptation signals (for example, for height in Europeans) has been disputed on these grounds.

### Detecting Selection From Coding Sequences

#### $d_N/d_S$ ($\omega$)

The ratio of nonsynonymous substitutions per nonsynonymous site ($d_N$) to synonymous substitutions per synonymous site ($d_S$) is:

$$\omega = \frac{d_N}{d_S}$$

- $\omega < 1$ indicates purifying selection.
- $\omega \approx 1$ is consistent with neutral evolution.
- $\omega > 1$ indicates positive (diversifying) selection.

A gene-wide average usually falls below 1 because most sites are constrained, so positive selection is more sensitively detected at individual sites or on particular lineages. Codon-substitution models allow $\omega$ to vary among sites, among branches, or both.

| Model Family | Question Addressed | Typical Test |
| --- | --- | --- |
| Site models (PAML M1a vs M2a, M7 vs M8) | Do some codons have $\omega > 1$ across the phylogeny? | Likelihood ratio test with $\chi^2$ reference, followed by Bayes empirical Bayes (BEB) site posteriors |
| Branch models | Does $\omega$ differ on specified lineages? | LRT comparing one-ratio and multi-ratio models |
| Branch-site models | Do some sites on a specified (foreground) branch have $\omega > 1$? | LRT of the model with $\omega_2 \ge 1$ against the model with $\omega_2 = 1$ fixed |
| Episodic models (HyPhy MEME, aBSREL, BUSTED) | Is there episodic positive selection at sites, on branches, or in the gene? | LRT and, for some methods, adjusted thresholds |
| Pervasive-selection models (HyPhy FEL, FUBAR, SLAC) | Is there pervasive (sustained) selection at sites? | Likelihood, Bayesian, or counting approaches |

#### Likelihood Ratio Test for Site Models

For two nested models with maximized log-likelihoods $\ell_0$ (null) and $\ell_1$ (alternative):

$$2\Delta\ell = 2(\ell_1-\ell_0)$$

This is compared with a $\chi^2$ distribution whose degrees of freedom equal the difference in the number of free parameters. For M1a versus M2a, 2 degrees of freedom are typically used.

**Example**

```python
import math

lnL_M1a = -2500.00   # nearly neutral model (omega0 < 1, omega1 = 1)
lnL_M2a = -2494.50   # positive selection model (adds omega2 > 1)

stat = 2 * (lnL_M2a - lnL_M1a)
df = 2
# For 2 degrees of freedom, the chi-square survival function is exp(-x/2)
p_value = math.exp(-stat / 2)

print(f"2*Delta lnL = {stat:.2f}")
print(f"degrees of freedom = {df}")
print(f"p-value = {p_value:.4f}")
```

**Output**



```
2*Delta lnL = 11.00
degrees of freedom = 2
p-value = 0.0041
```

The positive-selection model fits significantly better than the nearly neutral model in this illustrative case. A significant LRT is usually followed by identification of the specific sites using BEB posterior probabilities, with a common (but not mandatory) reporting threshold of 0.95.

**Example**

Abbreviated PAML `codeml` control file for site models (parameter names are standard, but behavior can vary among versions):



```
seqfile = alignment.phy
treefile = species.tree
outfile = results_sites.txt
noisy = 3
verbose = 1
runmode = 0
seqtype = 1           * codon sequences
CodonFreq = 2         * F3x4
model = 0             * one omega ratio across branches
NSsites = 1 2 7 8     * M1a, M2a, M7, M8
icode = 0             * universal genetic code
fix_kappa = 0
kappa = 2
fix_omega = 0
omega = 0.4
cleandata = 1
```

For a branch-site test, set `model = 2`, `NSsites = 2`, label the foreground branch in the tree file (for example `#1`), run once with `fix_omega = 0` (alternative) and once with `fix_omega = 1` and `omega = 1` (null).

#### McDonald–Kreitman (MK) Test

The MK test contrasts within-species polymorphism with between-species divergence, separately for nonsynonymous and synonymous sites. Under neutrality, the ratio of nonsynonymous to synonymous changes should be equal for polymorphism and divergence:

$$\frac{D_n}{D_s} = \frac{P_n}{P_s}$$

The **neutrality index** and the estimated **proportion of adaptive substitutions** are:

$$NI = \frac{P_n/P_s}{D_n/D_s}, \qquad \alpha = 1 - NI$$

An $NI < 1$ (equivalently $\alpha > 0$) indicates an excess of nonsynonymous divergence, which is interpreted as positive selection. Significance is usually tested with Fisher's exact test or a $G$-test on the $2\times2$ table. The test is robust to differences in mutation rate among genes because it compares nonsynonymous to synonymous counts within each gene.

**Example**

```python
# Illustrative counts for one gene
Dn, Ds = 7, 17     # fixed differences between species (nonsynonymous, synonymous)
Pn, Ps = 2, 42     # polymorphisms within species (nonsynonymous, synonymous)

NI = (Pn / Ps) / (Dn / Ds)
alpha = 1 - NI

print(f"Neutrality index (NI) = {NI:.3f}")
print(f"alpha (proportion adaptive) = {alpha:.3f}")
```

**Output**



```
Neutrality index (NI) = 0.116
alpha (proportion adaptive) = 0.884
```

The excess of nonsynonymous fixed differences suggests that a large fraction of amino acid divergence in this illustrative gene was driven by positive selection. Segregating slightly deleterious nonsynonymous polymorphisms inflate $P_n$ and bias $\alpha$ downward, so refinements are widely used, including excluding low-frequency polymorphisms, asymptotic MK (which models $\alpha$ as a function of allele frequency), and methods that jointly estimate the distribution of fitness effects (DFE).

### Detecting Selection From the Site Frequency Spectrum

#### Tajima's $D$

Two estimators of the population mutation rate $\theta = 4N_e\mu$ are compared. The first is based on pairwise differences ($\hat\theta_\pi$), the second on the number of segregating sites $S$ (Watterson's estimator, $\hat\theta_W$):

$$\hat\theta_W = \frac{S}{a_1}, \qquad a_1 = \sum_{i=1}^{n-1}\frac{1}{i}$$



$$D = \frac{\hat\theta_\pi - \hat\theta_W}{\sqrt{e_1 S + e_2 S(S-1)}}$$

The constants $e_1$ and $e_2$ are functions of the sample size $n$ (via $a_1$, $a_2=\sum 1/i^2$, and the standard auxiliary terms $b_1, b_2, c_1, c_2$).

| $D$ | Interpretation |
| --- | --- |
| $D < 0$ | Excess of rare variants (sweeps, BGS, population expansion, purifying selection) |
| $D \approx 0$ | Consistent with the neutral equilibrium model |
| $D > 0$ | Excess of intermediate-frequency variants (balancing selection, bottleneck, population structure) |

Because demography shifts $D$ across the whole genome, interpretation relies on comparing a locus with the genome-wide distribution or with simulations under a fitted demographic model, rather than on the theoretical threshold of 0.

**Example**

```python
import numpy as np

def tajimas_d_from_sfs(sfs, n):
    """sfs[i-1] = number of sites with derived-allele count i (i = 1..n-1)."""
    sfs = np.asarray(sfs, dtype=float)
    i = np.arange(1, n)
    S = sfs.sum()
    pi = np.sum(i * (n - i) * sfs) / (n * (n - 1) / 2)
    a1 = np.sum(1.0 / i)
    a2 = np.sum(1.0 / i**2)
    b1 = (n + 1) / (3 * (n - 1))
    b2 = 2 * (n**2 + n + 3) / (9 * n * (n - 1))
    c1 = b1 - 1 / a1
    c2 = b2 - (n + 2) / (a1 * n) + a2 / a1**2
    e1 = c1 / a1
    e2 = c2 / (a1**2 + a2)
    theta_w = S / a1
    D = (pi - theta_w) / np.sqrt(e1 * S + e2 * S * (S - 1))
    return S, pi, theta_w, D

sfs = [12, 3, 2, 1, 1, 0, 0, 0, 1]   # n = 10 haplotypes, i = 1..9
S, pi, theta_w, D = tajimas_d_from_sfs(sfs, n=10)

print(f"n = 10, S = {int(S)}")
print(f"pi = {pi:.4f}")
print(f"theta_W = {theta_w:.4f}")
print(f"Tajima's D = {D:.3f}")
```

**Output**



```
n = 10, S = 20
pi = 5.6889
theta_W = 7.0697
Tajima's D = -0.918
```

The negative value reflects the excess of singletons. A single window with $D=-0.918$ is not strong evidence of selection, and it must be compared with the genome-wide distribution.

#### Fay and Wu's $H$

Fay and Wu's $H$ targets the **high-frequency derived alleles** that arise as a sweep completes. It requires polarized (ancestral-state-aware) data:

$$H = \hat\theta_\pi - \hat\theta_H, \qquad \hat\theta_H = \frac{\sum_{i=1}^{n-1} i^2\,\xi_i}{\binom{n}{2}}$$

where $\xi_i$ is the number of sites with $i$ derived copies. Strongly negative $H$ indicates an excess of high-frequency derived variants. Misassigned ancestral states can produce spurious signals, and the statistic loses power as the sweep ages. Normalized versions (Zeng's $E$ and normalized $H$) improve its use in practice.

#### Composite Likelihood Ratio (CLR) Tests

CLR methods such as SweepFinder, SweepFinder2, and SweeD compare, at each position, the composite likelihood of the local SFS under a **sweep model** with the likelihood under a **neutral model** whose SFS is taken from the genome-wide background:

$$\Lambda = 2\ln\frac{\mathcal{L}_{\text{sweep}}}{\mathcal{L}_{\text{neutral}}}$$

Using the empirical genome-wide SFS as the null makes these tests more robust to demography than tests that assume equilibrium. Because the likelihoods are composite (sites are treated as independent although they are linked), $\Lambda$ should be calibrated by simulation rather than by a $\chi^2$ reference.

#### Neutrality Tests Based on Mutation and Divergence

The **HKA test** (Hudson–Kreitman–Aguadé) compares polymorphism within species with divergence between species at two or more loci. Under neutrality, both are proportional to the mutation rate, so a locus with relatively low polymorphism or high divergence deviates from expectation. It tests for sweeps (reduced polymorphism relative to divergence) and for balancing selection (elevated polymorphism relative to divergence), and is used to control for locus-specific mutation rate.

### Detecting Selection From Linkage Disequilibrium and Haplotypes

#### Extended Haplotype Homozygosity (EHH)

For a core allele (or core region) $c$ and a position $x_i$ at distance from the core, the **extended haplotype homozygosity** is the probability that two randomly chosen chromosomes carrying the core allele are identical at all sites between the core and $x_i$:

$$\text{EHH}(x_i) = \frac{\sum_{h}\binom{n_h}{2}}{\binom{n_c}{2}}$$

where $n_c$ is the number of chromosomes carrying the core allele and $n_h$ is the number of chromosomes sharing the same extended haplotype $h$. EHH is 1 at the core and decays with distance because of recombination and mutation. A beneficial allele that has risen to high frequency quickly retains a slowly decaying EHH.

The **integrated haplotype homozygosity (iHH)** is the area under the EHH curve (integrated across both sides of the core).

#### Statistics Based on EHH

| Statistic | Definition and Use | Notes |
| --- | --- | --- |
| iHS (integrated haplotype score) | $\ln\left(\frac{iHH_A}{iHH_D}\right)$ for ancestral ($A$) versus derived ($D$) alleles, standardized within bins of derived-allele frequency | Detects partial sweeps and sweeps in progress, needs ancestral allele and a genetic (or physical) map |
| nSL | Counts the number of segregating sites in the extended haplotype instead of physical or genetic distance | More robust to recombination-rate misspecification |
| XP-EHH | Compares integrated EHH between two populations | Detects sweeps that are fixed or nearly fixed in one population but not the other |
| Rsb | Compares EHH-derived site-specific haplotype decay between populations | Similar purpose to XP-EHH |
| H12 and H2/H1 | Haplotype homozygosity computed in windows, with H12 pooling the two most common haplotypes | Designed to detect both hard and soft sweeps, with H2/H1 distinguishing them |
| $\omega$ (OmegaPlus, LD-based) | Contrasts LD within each flank of a candidate site with LD across the two flanks | Captures the "high LD on each side, low LD between" sweep signature |

Haplotype tests generally require accurate **phasing**, good genotype quality, and a reliable recombination map. They are most powerful for ongoing or recent sweeps and lose power after fixation because recombination and new mutation erode the haplotype.

**Example**

Using the Python library `scikit-allel` (API details vary among versions):

```python
import allel
import numpy as np

# h: HaplotypeArray with shape (n_variants, n_haplotypes), phased
# pos: array of physical positions (bp) with length n_variants
h = allel.HaplotypeArray(haplotype_matrix)
ac = h.count_alleles()

# Raw iHS, then standardization within derived-allele-count bins
ihs_raw = allel.ihs(h, pos, include_edges=True)
ihs_std, bins = allel.standardize_by_allele_count(ihs_raw, ac[:, 1], n_bins=20)

# Treat |standardized iHS| above a chosen empirical cutoff as candidates
candidates = np.where(np.abs(ihs_std) > 2.5)[0]
```

**Example**

Command-line scans using `selscan` and its normalization utility (flags can vary among versions, so confirm with `--help`):

```bash
# iHS on a single population, then normalize across frequency bins
selscan --ihs --vcf pop1.chr1.vcf.gz --map chr1.map --out pop1.chr1
norm --ihs --files pop1.chr1.ihs.out

# Cross-population EHH between pop1 (target) and pop2 (reference)
selscan --xpehh --vcf pop1.chr1.vcf.gz --vcf-ref pop2.chr1.vcf.gz \
        --map chr1.map --out pop1_vs_pop2.chr1
norm --xpehh --files pop1_vs_pop2.chr1.xpehh.out
```

### Detecting Selection From Population Differentiation

Local adaptation or sweeps that occur in one population but not another increase allele-frequency differences between them. The most widely used measure is **$F_{ST}$**, which can be written in terms of expected heterozygosities:

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

where $H_T$ is the expected heterozygosity of the pooled populations and $H_S$ is the average expected heterozygosity within subpopulations. Estimators such as Weir and Cockerham's $\theta$ and Hudson's $F_{ST}$ correct for sample size and are preferred for real data.

**Example**

```python
import numpy as np

def fst_simple(p1, p2):
    """Two equal-sized populations, no sample-size correction."""
    pbar = (p1 + p2) / 2
    HT = 2 * pbar * (1 - pbar)
    HS = (2 * p1 * (1 - p1) + 2 * p2 * (1 - p2)) / 2
    return (HT - HS) / HT

loci = {"differentiated locus": (0.80, 0.20),
        "background locus":     (0.55, 0.45)}

for name, (p1, p2) in loci.items():
    print(f"{name}: FST = {fst_simple(p1, p2):.2f}")
```

**Output**



```
differentiated locus: FST = 0.36
background locus: FST = 0.01
```

The first locus is a candidate for divergent selection only if its $F_{ST}$ is extreme relative to the genome-wide distribution under the population history.

#### Related Methods

- **Lewontin–Krakauer and FLK-type tests:** Compare each locus's differentiation with the expected variance given the population relationships, accounting for shared drift.
- **OutFLANK:** Fits a $\chi^2$ distribution to the central part of the empirical $F_{ST}$ distribution to define outliers.
- **BayeScan:** A Bayesian model that separates locus-specific from population-specific effects on allele frequencies.
- **pcadapt:** Identifies loci that are outliers with respect to principal components of population structure.
- **Population branch statistic (PBS):** For three populations $A$, $B$, $C$, with $T = -\log(1-F_{ST})$:

$$\text{PBS}_A = \frac{T^{AB} + T^{AC} - T^{BC}}{2}$$

PBS isolates change along the lineage leading to population $A$.

- **XP-CLR:** A composite likelihood method comparing allele-frequency change between two populations while modeling linkage.
- **Genotype–environment association (GEA):** Latent-factor mixed models (LFMM) and BayPass test for correlation between allele frequencies and environmental variables while controlling for population structure.

**Example**

Window-based $F_{ST}$ and Tajima's $D$ using `vcftools` (flag behavior can vary among versions):

```bash
# Weir-Cockerham FST in 50 kb windows with a 10 kb step
vcftools --gzvcf data.vcf.gz \
         --weir-fst-pop popA.txt --weir-fst-pop popB.txt \
         --fst-window-size 50000 --fst-window-step 10000 \
         --out popA_vs_popB

# Tajima's D in 10 kb bins for one population
vcftools --gzvcf data.vcf.gz --keep popA.txt --TajimaD 10000 --out popA
```

### Detecting Balancing Selection

Balancing selection leaves signatures that are in many ways the opposite of those of a sweep:

- **Elevated local diversity** relative to divergence (HKA-type tests and the MLHKA approach).
- **Excess of intermediate-frequency alleles** (positive Tajima's $D$).
- **Non-central deviation (NCD)** statistics, which measure how far allele frequencies deviate from a target frequency $f$:

$$\text{NCD}_1 = \sqrt{\frac{\sum_{i=1}^{m}(p_i - f)^2}{m}}$$

where $p_i$ is the minor-allele frequency at the $i$th informative site and $m$ is the number of such sites. Lower values indicate allele frequencies closer to the target.

- **BetaScan:** Detects clusters of intermediate-frequency variants whose frequencies are correlated with that of a focal site.
- **Trans-species polymorphism:** Alleles that are shared between species and predate their divergence, found when balanced polymorphism has been maintained for millions of years. The MHC is a classical case.

Because the signatures are weaker and more localized than those of sweeps, they are easily masked by mapping artifacts (for example, collapsed paralogs inflate apparent heterozygosity), so rigorous filtering is essential.

### Genealogy-Based and Time-Series Approaches

#### Genealogy-Based Methods

Methods that infer the **ancestral recombination graph (ARG)** or its tree sequences from genomic data, such as Relate and tsinfer (with tsdate for dating), can detect selection through:

- The **speed of allele-frequency rise** inferred from the branch lengths of the local trees.
- **Likelihood-based estimation of $s$** under a model of the allele frequency trajectory (for example, CLUES).
- The **Singleton Density Score (SDS)**, which uses the distance to the nearest singleton on each allele's background to detect very recent selection (within the last few thousand years) in large samples.

#### Time-Series Data

Allele frequency trajectories from ancient DNA or experimental evolution provide direct evidence of change. A typical framework models the trajectory with a Wright–Fisher process, with the likelihood computed by a hidden Markov model, and tests $s = 0$ against $s \ne 0$. Key practical considerations include:

- Uncertainty in sample ages and the genotype calls from low-coverage ancient DNA.
- Population structure and continuity (a change in frequency can reflect replacement by migrants rather than selection).
- In **evolve-and-resequence (E&R)** experiments, replicate populations, and tests such as the Cochran–Mantel–Haenszel (CMH) test, help separate selection from drift.

### Detecting Purifying Selection and Constraint

Because purifying selection is the most common mode, quantifying it is central to genome interpretation.

| Approach | Principle |
| --- | --- |
| Phylogenetic conservation (phastCons, phyloP, GERP) | Positions in multi-species alignments that change less than expected under neutral evolution are inferred to be constrained |
| Depletion of variation within species | Genes or regions with fewer observed than expected protein-truncating or missense variants (for example, observed/expected loss-of-function ratios in large population cohorts) are under constraint |
| Distribution of fitness effects (DFE) inference | The SFS of nonsynonymous variants, compared with synonymous variants, is fitted with a distribution of selection coefficients (for example, DFE-alpha, polyDFE) |
| $d_N/d_S < 1$ | Gene-level or branch-level constraint |

These methods also provide the neutral-reference and constraint annotations needed to model background selection.

### Using Simulation and Machine Learning

#### Simulation for Null Models

Because the distributions of most statistics depend on demography, recombination, and mutation, significance is commonly established by simulating data under a fitted neutral demographic model and computing the statistic for each replicate. Commonly used simulators include `msprime` and `SLiM` (forward simulation, allowing selection and complex genomic structure), and `discoal` (coalescent with sweeps). The stdpopsim library supplies community-curated demographic models for several species.

**Example**

Parametric null distribution of Tajima's $D$ with `msprime` and `tskit` (API names may vary slightly among versions):

```python
import msprime
import numpy as np

reps = msprime.sim_ancestry(
    samples=5,                 # 5 diploids = 10 haplotypes
    population_size=10_000,
    sequence_length=50_000,
    recombination_rate=1e-8,
    num_replicates=1000,
    random_seed=42,
)

d_values = []
for ts in reps:
    ts = msprime.sim_mutations(ts, rate=1e-8)
    if ts.num_sites > 0:
        d_values.append(ts.Tajimas_D())

lower, upper = np.nanpercentile(d_values, [2.5, 97.5])
print(f"Neutral 95% interval for Tajima's D: [{lower:.2f}, {upper:.2f}]")
```

An observed $D$ falling well outside this interval, under a model that includes the actual demographic history, is evidence against neutrality for that window, although it remains consistent with the confounders described below.

#### Supervised Learning

Machine-learning classifiers are trained on simulated data labeled by evolutionary scenario (neutral, hard sweep, soft sweep, linked to a sweep). Examples include S/HIC and diploS/HIC (which use feature vectors of summary statistics computed in windows) and convolutional neural networks that use alignments directly. Advantages include combining the complementary power of several statistics and separating sweeps from sweep-linked regions. Their performance depends on how well the training simulations match the real demographic and mutational process, and performance can degrade when they do not.

### Detection Workflow

```mermaid
flowchart TD
    A["Define hypothesis: purifying, sweep, balancing, local, polygenic"] --> B["Quality control: mapping, filtering, phasing, ancestral state"]
    B --> C["Estimate demography and recombination map"]
    C --> D["Simulate neutral null, optionally with background selection"]
    D --> E["Compute statistics: SFS, LD or haplotype, differentiation, dN/dS"]
    B --> E
    E --> F["Compare with genome-wide distribution and simulations"]
    D --> F
    F --> G["Correct for multiple testing and define candidate regions"]
    G --> H["Fine-map target and check for confounders"]
    H --> I["Functional annotation, replication in independent data"]
    I --> J["Report effect size, uncertainty, and caveats"]
```

### Significance and Multiple Testing

- **Outlier approach:** Take the extreme tail (for example, the top 0.1% or 1%) of a statistic's genome-wide distribution as candidates. This does not by itself indicate selection, since an extreme tail exists under neutrality, and the proportion of true positives is unknown.
- **Model-based approach:** Calibrate empirical $p$-values with simulations under a neutral demographic model, then correct for the number of tests (Bonferroni or false-discovery-rate control).
- **Window dependency:** Overlapping windows and linked sites are not independent. Permutation or block resampling procedures help to account for this.
- **Candidate clustering:** Report **regions** (merging adjacent significant windows) rather than isolated windows, and examine the supporting evidence from several independent statistics.

### Confounding Factors and Pitfalls

| Confounder | Effect | Mitigation |
| --- | --- | --- |
| Demographic history (bottlenecks, expansions, structure) | Shifts the SFS and LD genome-wide in ways that mimic selection | Use a demography-aware null model; use locus-specific outliers rather than absolute thresholds |
| Background selection | Reduces diversity and skews the SFS in gene-dense, low-recombination regions | Include BGS in simulations, use maps of the BGS reduction factor $B$, compare with local recombination rate |
| Recombination and mutation rate variation | Low-recombination regions have broader sweep footprints and lower diversity; mutation hotspots affect polymorphism | Use fine-scale genetic maps; use divergence as a mutation-rate control (HKA-style) |
| Biased gene conversion (gBGC) | Favors G/C alleles in recombination hotspots, elevating apparent substitution rates | Exclude or model AT→GC biased changes; examine GC content context |
| Mapping and assembly errors | Collapsed paralogs generate false heterozygosity and false balancing selection signals | Filter on coverage, mappability, and Hardy–Weinberg deviation; mask repeats and duplications |
| Phasing and genotyping errors | Break haplotype structure and reduce power of EHH-based statistics | Use trio or reference-panel phasing; apply quality filters |
| Ascertainment bias (for example, SNP arrays) | Distorts the SFS | Use sequencing data, or model the ascertainment scheme |
| Ancestral-state errors | Corrupt unfolded SFS statistics, including Fay and Wu's $H$ | Use multiple outgroups and probabilistic ancestral reconstruction, or use folded statistics |
| Population stratification in GWAS | Inflates polygenic selection signals | Use within-family or sibling-based effect sizes, or properly controlled GWAS |
| Incomplete lineage sorting and introgression | Inflate or shrink divergence-based measures | Use methods that model them explicitly; test for introgression |

### Interpretation and Validation

A candidate region is a hypothesis, not a demonstration. Support strengthens when several of the following are present:

- **Concordant evidence** from independent statistics that target different signatures (for example, low diversity, high-frequency derived alleles, and long haplotypes in the same location).
- **Replication** in independent populations or species showing parallel signals.
- **Functional evidence**, such as the variant's effect on gene expression, protein function, or phenotype (reporter assays, genome editing, association with the trait).
- **Plausible ecological or phenotypic explanation**, tested rather than assumed.
- **Time-series support**, when available.

Without such evidence, it is easy to construct an adaptive "story" for any outlier. The correct framing is that statistical outliers produce candidate loci for follow-up.

### Case Studies

| Locus (Organism) | Selection Inferred | Key Observations |
| --- | --- | --- |
| *LCT*/*MCM6* (humans) | Positive selection on lactase persistence | Long haplotypes around persistence alleles in pastoralist populations, with different causal variants in Europeans and in some African populations (convergent adaptation) |
| *EPAS1* (Tibetans) | Positive selection for high-altitude adaptation, adaptive introgression | A haplotype in Tibetans closely related to Denisovan sequences, at high frequency |
| *HBB* (humans) | Balancing selection | The sickle-cell allele (*HbS*) is maintained by heterozygote advantage against malaria |
| MHC/HLA (vertebrates) | Long-term balancing selection | Very high diversity, trans-species polymorphism, signals of pathogen-driven selection |
| *Eda* (threespine stickleback) | Repeated adaptation to freshwater | A low-plated allele present at low frequency in marine populations as standing variation, sorted repeatedly in freshwater |
| *Cyp6g1* (*Drosophila melanogaster*) | Positive selection for insecticide resistance | Transposable-element insertion associated with elevated expression and a selective sweep |

### Software Reference

Behavior, options, and input formats vary among versions, so consult each tool's documentation.

| Task | Tools |
| --- | --- |
| Codon-based selection tests | PAML (`codeml`), HyPhy (FEL, MEME, aBSREL, BUSTED, FUBAR) |
| MK-type tests and DFE inference | DFE-alpha, polyDFE, asymptotic MK implementations |
| Summary statistics in windows | vcftools, scikit-allel, PopGenome, pixy (unbiased $\pi$ and $d_{XY}$ with missing data), ANGSD (genotype-likelihood methods for low-coverage data) |
| SFS-based sweep detection | SweepFinder2, SweeD |
| LD and haplotype scans | selscan, rehh (R), OmegaPlus, scikit-allel |
| Differentiation and outlier tests | OutFLANK, BayeScan, pcadapt, BayPass, LFMM2, XP-CLR |
| Balancing selection | BetaScan, NCD implementations |
| Genealogy-based inference | Relate, tsinfer/tsdate, CLUES |
| Simulation | msprime, SLiM, discoal, stdpopsim |
| Machine-learning classification | S/HIC, diploS/HIC |

### Limitations

- **Power depends on selection strength, timing, and mode.** Weak selection (below roughly $1/N_e$ in magnitude), selection on standing variation, and polygenic selection leave signals that are hard to separate from drift.
- **Signals fade with time.** Old sweeps are indistinguishable from neutral regions in many statistics.
- **No test is conclusive on its own.** Each statistic has a characteristic set of false-positive scenarios.
- **Models are approximations.** Estimated demographic histories carry uncertainty that propagates into null distributions, and unknown demographic misspecification can inflate false positives.
- **Bias toward detectable cases.** Strong sweeps in high-recombination or well-assembled regions are easier to detect, so catalogs of selected loci overrepresent them.
- **Effect size is not identified by outlier status.** An extreme statistic does not measure how large the fitness effect is, and estimating $s$ requires explicit model-based inference.

**Key Points**

- Selection is detected as a locus-specific departure from a neutral model that accounts for demography, mutation, and recombination.
- Different statistics target different signatures: $d_N/d_S$ and the MK test (divergence), Tajima's $D$, Fay and Wu's $H$, and CLR (SFS), iHS, nSL, XP-EHH, and H12 (haplotypes), $F_{ST}$, PBS, and XP-CLR (differentiation), NCD and HKA (balancing selection).
- A hard sweep leaves a diversity valley, an excess of rare and high-frequency derived variants, and an extended haplotype. A soft sweep leaves a weaker, multi-haplotype signal that SFS-based tests often miss.
- Background selection and demographic history are the principal confounders and should be included in null models.
- Purifying selection is the most pervasive mode and is measured through conservation, constraint, and DFE inference.
- Polygenic adaptation is detected by aggregating small allele-frequency shifts across trait-associated loci, and is sensitive to stratification in the GWAS used.
- Empirical outliers are candidates, and validation through independent statistics, replication, and functional evidence is needed before inferring adaptation.
- Software flags, APIs, and default behaviors vary among versions, so results should be reproducible from documented versions and parameters.

**Related Topics**

- Neutral and nearly neutral theories of molecular evolution
- Coalescent theory and the ancestral recombination graph
- Demographic inference from the SFS and from whole-genome sequences
- Distribution of fitness effects and the genetic load
- Recombination landscapes and hotspots
- Adaptive introgression and archaic admixture
- Genome-wide association studies and polygenic scores
- Ancient DNA and time-series inference of selection
- Experimental evolution and evolve-and-resequence designs
- Convergent evolution and parallel adaptation
- Molecular clocks and substitution rate variation