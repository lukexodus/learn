## Molecular Clocks

### Overview

A **molecular clock** is a method that uses the accumulation of genetic differences (nucleotide or amino acid substitutions) between homologous sequences to estimate the time since two lineages shared a common ancestor. It rests on the observation that, over long periods, substitutions accumulate at a roughly predictable average rate, so the amount of sequence divergence serves as a proxy for elapsed time.

The central relationship is:

$$T = \frac{d}{2r}$$

where $T$ is the divergence time, $d$ is the genetic distance (expected substitutions per site) between two sequences, and $r$ is the substitution rate per site per unit time on a single lineage. The factor of 2 appears because both lineages accumulate substitutions independently after the split.

Molecular clocks are used to:

- Date speciation and other divergence events that the fossil record cannot resolve.
- Estimate the origin times of clades, genes, and gene duplications.
- Reconstruct the timing of viral outbreaks and pathogen spread (phylodynamics).
- Infer population-level events such as migrations and domestication from ancient and modern DNA.

### Historical Development

| Year | Contribution |
| --- | --- |
| 1962–1965 | Zuckerkandl and Pauling observed that amino acid differences among hemoglobins of different species scaled approximately with divergence times from the fossil record, and proposed an "evolutionary clock". |
| 1963 | Margoliash reported that cytochrome c sequence differences between species increase with divergence time. |
| 1967 | Sarich and Wilson applied immunological distances of serum albumin to estimate a recent human–African ape divergence, challenging fossil-based interpretations at the time. |
| 1968–1969 | Kimura (and King and Jukes) proposed the neutral theory of molecular evolution, giving the clock a population-genetic explanation. |
| 1973 | Ohta proposed the nearly neutral theory, explaining deviations from clock-like behavior. |
| 1974–1981 | Langley and Fitch, and later Felsenstein, introduced statistical tests of clock-likeness. |
| 1998–2007 | Relaxed-clock methods were developed (Thorne, Kishino, and Painter; Sanderson's penalized likelihood; Drummond and colleagues' uncorrelated relaxed clocks; Rannala and Yang's Bayesian calibration framework). |
| 2010s onward | Total-evidence and tip-dating approaches, fossilized birth–death models, and large-scale phylodynamic analyses became widespread. |

### Theoretical Foundation

#### Substitution Rate Under Neutrality

A **substitution** is a mutation that has spread through a population until it is fixed (frequency 1). The **neutral theory** states that most fixed differences at the molecular level result from the random fixation of selectively neutral mutations, rather than positive selection.

In a diploid population of size $N$ with a neutral mutation rate $\mu$ per site per generation:

- New mutations entering the population per generation per site: $2N\mu$.
- Probability that a single new neutral mutation eventually fixes: $\frac{1}{2N}$.

The substitution rate per generation is therefore the product:

$$k = 2N\mu \times \frac{1}{2N} = \mu$$

The population size cancels. Under strict neutrality the substitution rate equals the mutation rate and is independent of population size, which is the theoretical basis for a constant-rate clock.

Because substitutions arise from a stochastic (approximately Poisson) process, the clock is expected to "tick" irregularly, and the number of substitutions on a branch has variance close to its mean. Empirically, the **index of dispersion** $R(t)=\frac{\mathrm{Var}(K)}{\mathrm{E}(K)}$ of protein substitution counts often exceeds 1, which indicates an "overdispersed" or episodic clock and motivates relaxed-clock models.

#### Selection and the Nearly Neutral Theory

For a mutation with selection coefficient $s$ in a population with effective size $N_e$, Kimura's fixation probability yields (for $N_e=N$, a diploid, semidominant mutation) a substitution rate relative to the neutral rate of:

$$\frac{k}{\mu} \approx \frac{4N_e s}{1-e^{-4N_e s}}$$

- When $4N_e|s| \ll 1$ the ratio is approximately 1 (effectively neutral).
- When $4N_e s \gg 1$ (strong positive selection) the ratio is large, so adaptation speeds up substitution.
- When $4N_e s \ll -1$ (strong purifying selection) the ratio approaches 0, so constrained sites evolve slowly.

In the **nearly neutral theory**, slightly deleterious mutations behave as neutral when $N_e$ is small and are purged when $N_e$ is large. The substitution rate for such mutations therefore depends on $N_e$, which can produce rate differences among lineages with different population sizes.

#### Per-Year Rate and Generation Time

The rate in calendar time depends on how many generations occur per unit time. With generation time $g$ (in years) and per-generation substitution rate $\mu$:

$$r = \frac{\mu}{g}$$

If mutations arise mainly from replication errors, short-generation lineages (for example rodents) accumulate more substitutions per year than long-generation lineages (for example primates). This is the **generation-time effect**. If mutations arise mainly from time-dependent damage (for example spontaneous deamination), the clock is more closely tied to absolute time. Real genomes show a mixture of both effects.

#### Gene Divergence Versus Species Divergence

A sequence divergence time estimated from a gene reflects the coalescence of the gene copies, which pre-dates the species split:

$$T_{\text{gene}} = T_{\text{species}} + T_{\text{anc}}$$

where $T_{\text{anc}}$ is the time the two gene lineages spent in the ancestral population before coalescing. For two lineages, the expected value of $T_{\text{anc}}$ is about $2N_e$ generations in a diploid population. Ignoring this term overestimates species divergence times, especially for recent splits with large ancestral populations. Multispecies coalescent models account for this.

### Genetic Distance Estimation

Raw sequence differences underestimate true substitutions because multiple substitutions can occur at the same site (**saturation**), including back mutations. Substitution models correct for this.

The **p-distance** is the proportion of differing sites:

$$p = \frac{n_d}{L}$$

where $n_d$ is the number of differences and $L$ is the number of compared sites.

**Jukes–Cantor (JC69)** assumes equal base frequencies and equal substitution rates among all nucleotides:

$$d = -\frac{3}{4}\ln\left(1-\frac{4}{3}p\right)$$

This is defined only for $p<0.75$, and the correction grows rapidly as $p$ approaches that limit.

**Kimura two-parameter (K2P)** distinguishes transitions (proportion $P$) from transversions (proportion $Q$):

$$d = -\frac{1}{2}\ln(1-2P-Q)-\frac{1}{4}\ln(1-2Q)$$

**Gamma-distributed rate variation** (JC69 form, with shape parameter $\alpha$) allows sites to evolve at different rates:

$$d = \frac{3}{4}\alpha\left[\left(1-\frac{4}{3}p\right)^{-1/\alpha}-1\right]$$

Further model families include HKY85, TN93, and GTR (general time-reversible), commonly combined with a gamma distribution ($+\Gamma$) and a proportion of invariable sites ($+I$). Codon models and amino acid models (for example JTT, WAG, LG) are used for protein-coding data.

In practice, model selection (for example with ModelFinder or jModelTest, using AIC or BIC) precedes dating.

### Calibration

Sequence divergence yields only a **relative** timescale, because the branch length is the product of rate and time:

$$b_i = r_i \times t_i$$

Only the product $b_i$ is identifiable from sequences alone. External time information is needed to separate rate from time. This is the **time–rate confounding** problem.

#### Calibration Sources

| Source | Description | Typical Constraint |
| --- | --- | --- |
| Fossils | A fossil assigned to a clade provides a minimum age for the clade's crown node. | Hard minimum; soft or no maximum |
| Biogeographic events | Geological events (island formation, uplift, continental splits, closure of the Isthmus of Panama) may bound divergence times of lineages separated by them. | Maximum and/or minimum, with caution because dispersal can pre- or post-date the event |
| Tip dates (heterochronous data) | Sampling dates of ancient DNA or rapidly evolving pathogens give calibration at the tips. | Directly measures rate |
| Secondary calibrations | Ages estimated by a previous analysis used as priors. | Risk of overconfidence if uncertainty is not propagated |
| Pedigree or mutation accumulation rates | Direct measurement of mutation rate per generation. | Fixed or informative rate prior |

#### Calibration Priors

Fossil calibrations are usually encoded as probability distributions on node ages:

- **Uniform** between a hard minimum and maximum.
- **Offset lognormal, exponential, or gamma** with the offset at the fossil minimum age and a soft tail representing uncertainty about the true divergence time before the fossil.

A fossil gives a reliable minimum but rarely a reliable maximum, since the true divergence usually precedes the oldest known fossil. Poorly justified maxima are a major source of error. Best practice involves documenting fossil specimen, phylogenetic placement, stratigraphic age, and the reasoning for any bounds. Where multiple calibrations exist, cross-validation can help detect inconsistent ones.

#### Node Dating Versus Tip Dating

- **Node dating** places calibration priors on internal nodes, using fossils only as minimum constraints.
- **Tip dating / total-evidence dating** includes fossil taxa as tips with their ages and morphological (and sometimes molecular) data. A **fossilized birth–death (FBD) process** is used as the tree prior to model speciation, extinction, and fossil sampling.

### Clock Models

A **clock model** describes how substitution rates vary across branches.

| Model | Rate Assumption | Notes |
| --- | --- | --- |
| Strict clock | A single rate $r$ for all branches | Appropriate for closely related taxa or rapidly evolving, similar-biology groups |
| Uncorrelated relaxed clock (UCLN, UCED) | Each branch draws its rate independently from a lognormal or exponential distribution | Does not assume rate heritability |
| Autocorrelated relaxed clock | Rates on child branches are correlated with parent branch rates (for example lognormal with mean at the parent rate) | Assumes rate evolves gradually along lineages |
| Penalized likelihood (r8s, treePL) | Maximizes likelihood while penalizing rate changes between adjacent branches | Smoothing parameter chosen by cross-validation |
| Local clocks / random local clocks | Clades share a rate; rate shifts occur at inferred points | Useful when rate changes are rare and large |
| Partitioned clocks | Different genes or codon positions have separate rates | Accounts for among-locus rate heterogeneity |

A relaxed clock typically gives a more appropriate model when divergences span deep timescales or heterogeneous taxa.

### Testing the Clock Hypothesis

#### Likelihood Ratio Test (LRT)

For $s$ taxa, compare the likelihood of a tree with a strict clock constraint ($\ln L_0$) against the same topology without the constraint ($\ln L_1$):

$$\Delta = 2(\ln L_1 - \ln L_0) \sim \chi^2_{s-2}$$

The clock is rejected when $\Delta$ exceeds the critical value for $s-2$ degrees of freedom. With large datasets the test often rejects the clock even for modest rate variation, so rejection does not by itself indicate that the clock estimate is unusable.

#### Relative Rate Tests

A **relative rate test** compares the rates of two lineages using a third, outgroup lineage. **Tajima's relative rate test** counts sites where only lineage 1 differs from the outgroup ($m_1$) and sites where only lineage 2 differs ($m_2$):

$$\chi^2 = \frac{(m_1 - m_2)^2}{m_1 + m_2}$$

with 1 degree of freedom. Under rate equality, $m_1$ and $m_2$ are expected to be equal.

#### Temporal Signal Tests for Time-Stamped Data

For serially sampled data (for example viruses), **root-to-tip regression** (as implemented in TempEst) plots the genetic distance from each tip to the root against its sampling date. A positive linear relationship indicates temporal signal, where the slope estimates the rate and the x-intercept estimates the date of the root. A **date-randomization test** shuffles sampling dates and compares the resulting rate estimates against the real one.

### Bayesian Divergence Time Estimation

Bayesian molecular dating samples from the joint posterior of times $\mathbf{t}$, rates $\mathbf{r}$, and substitution model parameters $\theta$ given sequence data $D$:

$$p(\mathbf{t},\mathbf{r},\theta \mid D) \propto p(D \mid \mathbf{t},\mathbf{r},\theta)\, p(\mathbf{r}\mid\mathbf{t})\, p(\mathbf{t})\, p(\theta)$$

- $p(D\mid\mathbf{t},\mathbf{r},\theta)$ is the phylogenetic likelihood, dependent on the branch lengths $r_i t_i$.
- $p(\mathbf{r}\mid\mathbf{t})$ is the clock model prior.
- $p(\mathbf{t})$ is the joint prior on node times, combining the tree prior (Yule, birth–death, coalescent, or FBD) with calibration densities. The effective prior on node ages that results from this combination may differ from the user-specified calibrations, so it should be checked by running the analysis without sequence data.
- $p(\theta)$ is the prior on substitution model parameters.

Because of time–rate confounding, even infinite sequence data cannot reduce the uncertainty of node ages below a limit set by the calibration information. Posterior credible intervals therefore do not shrink to zero as sequence length increases.

#### Workflow

```mermaid
flowchart TD
    A["Collect homologous sequences"] --> B["Align and select substitution model"]
    B --> C["Infer tree topology"]
    C --> D["Test temporal signal or clock hypothesis"]
    D --> E{"Strict clock rejected?"}
    E -- "No" --> F["Use strict clock"]
    E -- "Yes" --> G["Use relaxed clock"]
    F --> H["Apply calibrations: fossils, tip dates, biogeography"]
    G --> H
    H --> I["Run Bayesian MCMC or penalized likelihood"]
    I --> J["Check convergence and prior versus posterior"]
    J --> K["Report node ages with credible intervals"]
```

### Sources of Rate Variation

Substitution rates are not perfectly constant. Common sources of variation include:

- **Generation time:** Short-generation lineages tend to evolve faster per year in synonymous sites.
- **Metabolic rate and body size:** These are correlated with rate in some groups, possibly through oxidative damage or replication frequency. The strength of these relationships varies among datasets.
- **DNA repair efficiency:** Differences in repair pathways alter mutation rates among lineages.
- **Effective population size:** Under the nearly neutral theory, small populations fix slightly deleterious mutations more often, increasing the nonsynonymous rate.
- **Functional constraint:** Different genes and different codon positions evolve at different rates. Third codon positions and synonymous sites usually evolve faster than first and second positions and nonsynonymous sites.
- **Mutation spectrum and context:** CpG sites mutate faster because of methylated cytosine deamination. Transitions occur more often than transversions.
- **Genomic location and compartment:** Mitochondrial DNA and nuclear DNA, and different regions within the nuclear genome, evolve at different rates.
- **Hominoid slowdown:** Apes and humans show a lower substitution rate than monkeys, a pattern often attributed to longer generation times. The relative contributions of different mechanisms are still debated.
- **Time-dependent rate phenomenon:** Rates estimated over short timescales are often higher than rates over long timescales, partly because recent polymorphisms that have not yet been removed by purifying selection are counted as divergence. Rate estimates from short timescales (including pedigree rates) therefore should not be applied directly to deep divergences without correction.
- **Saturation and compositional heterogeneity:** Multiple hits and shifting base composition bias distance estimates in deep comparisons.

### Empirical Rate Examples

The values below are approximate and are provided for orders of magnitude. Actual rates depend on the gene, taxon, calibration, and method, and published estimates vary.

| System | Approximate Rate | Comment |
| --- | --- | --- |
| Classical protein families (substitutions per amino acid site per $10^9$ years) | Fibrinopeptides: ~8–9; hemoglobins: ~1; cytochrome c: ~0.3; histone H4: ~0.01 | Illustrates how functional constraint governs rate |
| Mammalian nuclear synonymous sites | Roughly $2$–$4\times10^{-9}$ substitutions/site/year | Higher in short-generation taxa such as rodents |
| Human–chimpanzee neutral nuclear divergence | Order of $10^{-9}$ substitutions/site/year (phylogenetic) | Pedigree-based per-generation rates convert to a lower per-year value, so the two approaches give different divergence time estimates |
| Vertebrate mitochondrial DNA (for example cytochrome b in birds) | Often cited as ~2% pairwise divergence per million years | A rule of thumb with known exceptions; not universal |
| Bacteria (for example *E. coli* synonymous sites) | Order of $10^{-9}$ to $10^{-8}$ substitutions/site/year | Depends on lineage and ecology |
| RNA viruses (for example HIV-1, SARS-CoV-2) | Often $10^{-4}$ to $10^{-3}$ substitutions/site/year or higher | High mutation rates allow tip-dating on short timescales |

### Worked Examples

#### Example 1: Calibrating a Rate and Dating a Second Divergence

Two species (pair A) differ at 50 of 1000 aligned sites, and their divergence is dated at 10 million years ago (Mya) from the fossil record. A second pair (pair B) of the same gene differs at 12% of sites. The goal is to estimate the divergence time of pair B, assuming a strict clock and JC69.

**Example**

```python
import math

def jc69(p):
    """Jukes-Cantor corrected distance from a p-distance."""
    if p >= 0.75:
        raise ValueError("p must be < 0.75 for JC69")
    return -0.75 * math.log(1.0 - (4.0 / 3.0) * p)

# Pair A: calibration pair
L = 1000
p_a = 50 / L
d_a = jc69(p_a)
T_a = 10e6                      # years
rate = d_a / (2.0 * T_a)        # substitutions/site/year per lineage

# Pair B: unknown divergence time
p_b = 0.12
d_b = jc69(p_b)
T_b = d_b / (2.0 * rate)

print(f"Observed p-distance (pair A): {p_a:.4f}")
print(f"JC69-corrected distance (pair A): {d_a:.5f} substitutions/site")
print(f"Calibrated rate: {rate:.3e} substitutions/site/year")
print(f"JC69-corrected distance (pair B): {d_b:.5f}")
print(f"Estimated divergence time (pair B): {T_b / 1e6:.2f} Mya")
```

**Output**



```
Observed p-distance (pair A): 0.0500
JC69-corrected distance (pair A): 0.05174 substitutions/site
Calibrated rate: 2.587e-09 substitutions/site/year
JC69-corrected distance (pair B): 0.13077
Estimated divergence time (pair B): 25.27 Mya
```

The linear relationship between corrected distance and time that underlies this calculation is illustrated below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Molecular Clock Calibration (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Molecular Clock Calibration (svg_diagram)</text>

<line x1="80" y1="320" x2="580" y2="320" stroke="#333333" stroke-width="2" />
<line x1="80" y1="320" x2="80" y2="55" stroke="#333333" stroke-width="2" />

<line x1="80" y1="320" x2="80" y2="326" stroke="#333333" />
<line x1="205" y1="320" x2="205" y2="326" stroke="#333333" />
<line x1="330" y1="320" x2="330" y2="326" stroke="#333333" />
<line x1="455" y1="320" x2="455" y2="326" stroke="#333333" />
<line x1="580" y1="320" x2="580" y2="326" stroke="#333333" />
<text x="80" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="205" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">10</text>
<text x="330" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">20</text>
<text x="455" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">30</text>
<text x="580" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">40</text>
<text x="330" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Divergence time T (Mya)</text>
<text x="24" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222" transform="rotate(-90 24 190)">Corrected distance d (substitutions/site)</text>

<line x1="80" y1="320" x2="580" y2="64" stroke="#1f6feb" stroke-width="3" />
<text x="500" y="110" font-family="Arial, sans-serif" font-size="12" fill="#1f6feb">slope = 2r</text>

<line x1="205" y1="320" x2="205" y2="256" stroke="#888888" stroke-dasharray="5,4" />
<line x1="80" y1="256" x2="205" y2="256" stroke="#888888" stroke-dasharray="5,4" />
<circle cx="205" cy="256" r="6" fill="#d62728" />
<text x="215" y="250" font-family="Arial, sans-serif" font-size="12" fill="#d62728">Calibration: T = 10, d = 0.0517</text>

<line x1="396" y1="320" x2="396" y2="158" stroke="#888888" stroke-dasharray="5,4" />
<line x1="80" y1="158" x2="396" y2="158" stroke="#888888" stroke-dasharray="5,4" />
<circle cx="396" cy="158" r="6" fill="#2ca02c" />
<text x="406" y="152" font-family="Arial, sans-serif" font-size="12" fill="#2ca02c">Inferred: d = 0.1308, T = 25.3</text>
</svg>

#### Example 2: Tajima's Relative Rate Test

Suppose that, relative to an outgroup, 30 sites changed uniquely in lineage 1 ($m_1=30$) and 18 sites changed uniquely in lineage 2 ($m_2=18$).

**Example**

```python
import math

m1, m2 = 30, 18
chi2 = (m1 - m2) ** 2 / (m1 + m2)
# Survival function of chi-square with 1 d.f.
p_value = math.erfc(math.sqrt(chi2 / 2.0))

print(f"chi-square = {chi2:.3f}")
print(f"p-value = {p_value:.4f}")
```

**Output**



```
chi-square = 3.000
p-value = 0.0833
```

At the conventional 5% level the equal-rate hypothesis is not rejected, although the evidence is suggestive of a rate difference between the lineages. The result alone does not identify which lineage is faster in a statistically significant way.

#### Example 3: Root-to-Tip Regression for Time-Stamped Sequences

**Example**

```python
import numpy as np

years = np.array([2000, 2004, 2008, 2012, 2016, 2020], dtype=float)
dist = np.array([0.0100, 0.0152, 0.0197, 0.0255, 0.0298, 0.0352])

slope, intercept = np.polyfit(years, dist, 1)
root_year = -intercept / slope
pred = slope * years + intercept
r2 = 1 - np.sum((dist - pred) ** 2) / np.sum((dist - dist.mean()) ** 2)

print(f"Rate (slope): {slope:.4e} substitutions/site/year")
print(f"Estimated root date (x-intercept): {root_year:.2f}")
print(f"R^2: {r2:.4f}")
```

**Output**



```
Rate (slope): 1.2543e-03 substitutions/site/year
Estimated root date (x-intercept): 1992.01
R^2: 0.9990
```

The strong linear relationship indicates temporal signal in this illustrative dataset, and the slope is a first estimate of the evolutionary rate. Root-to-tip regression is an exploratory tool, since tip distances share evolutionary history and are not independent. Formal inference should use a model-based method.

### Software and Configuration

Behavior and syntax vary among software versions, so the following snippets are abbreviated illustrations. Consult the documentation of the installed version.

| Software | Approach |
| --- | --- |
| BEAST / BEAST 2 | Bayesian MCMC with strict and relaxed clocks, tip dating, coalescent and birth–death tree priors, FBD models |
| MCMCTree (PAML) | Bayesian dating on a fixed topology, with approximate likelihood for genome-scale data |
| MrBayes | Bayesian phylogenetics with clock models and tip dating |
| PhyloBayes | Bayesian dating with autocorrelated clocks and site-heterogeneous models |
| r8s / treePL | Penalized likelihood dating for large trees |
| RelTime (MEGA) | Fast relative-rate-based dating |
| LSD / LSD2 (also in IQ-TREE) | Least-squares dating |
| TempEst, TreeTime | Temporal signal assessment and rapid dating of time-stamped data |

#### BEAST 2 Calibration Fragment (Abbreviated)

```xml
<distribution id="Primates.prior" spec="beast.base.evolution.tree.MRCAPrior"
              monophyletic="true" tree="@Tree.t:data">
    <taxonset id="Primates" spec="TaxonSet">
        <taxon id="human" spec="Taxon"/>
        <taxon id="chimp" spec="Taxon"/>
        <taxon id="gorilla" spec="Taxon"/>
    </taxonset>
    <LogNormal id="LogNormalDistributionModel.1" name="distr" offset="8.0" meanInRealSpace="false">
        <parameter name="M" value="1.0" estimate="false"/>
        <parameter name="S" value="0.5" estimate="false"/>
    </LogNormal>
</distribution>
```

The offset (here in million years) acts as the hard minimum age from the fossil. The lognormal tail provides the soft maximum. The values shown are illustrative and are not recommended calibrations.

#### BEAST 2 Relaxed Clock Fragment (Abbreviated)

```xml
<branchRateModel id="RelaxedClock.c:data"
    spec="beast.base.evolution.branchratemodel.UCRelaxedClockModel"
    clock.rate="@ucldMean.c:data"
    rateCategories="@rateCategories.c:data"
    tree="@Tree.t:data">
    <LogNormal id="LogNormalDistributionModel.c:data" S="@ucldStdev.c:data"
               meanInRealSpace="true" name="distr">
        <parameter id="RealParameter.0" estimate="false" name="M" value="1.0"/>
    </LogNormal>
</branchRateModel>
```

The parameter `ucldStdev` measures the among-branch rate variation. A posterior for this parameter concentrated near zero suggests the data are consistent with a strict clock. Larger values indicate substantial rate heterogeneity.

#### MCMCTree Control File (Abbreviated)



```
seed = -1
seqfile = alignment.phy
treefile = species.tre
mcmcfile = mcmc.txt
outfile = out.txt
ndata = 1
seqtype = 0          * 0: nucleotides
usedata = 1          * 1: exact likelihood (3: approximate likelihood)
clock = 2            * 1: global clock; 2: independent rates; 3: correlated rates
model = 4            * HKY85
alpha = 0.5
ncatG = 5
cleandata = 0
BDparas = 1 1 0.1    * birth, death, sampling fraction for the tree prior
rgene_gamma = 2 20 1 * gamma prior on the mean rate
sigma2_gamma = 1 10 1 * gamma prior on the rate variance
burnin = 20000
sampfreq = 100
nsample = 20000
```

The tree file encodes calibrations directly in Newick format, in time units chosen by the user (for example 100 million years):



```
((human,chimp)'B(0.05,0.10)',gorilla)'B(0.08,0.15)';
```

Here `B(a,b)` is a uniform distribution between minimum $a$ and maximum $b$. These bounds are illustrative only.

#### Convergence and Diagnostic Practices

- Run multiple independent chains and confirm that they converge to the same posterior.
- Inspect effective sample sizes (ESS), with a commonly used guideline of at least 200 for key parameters.
- Run the analysis under the prior only (no sequence data) and compare the effective prior on node ages with the intended calibration densities.
- Compare posteriors from strict and relaxed clocks and from different calibration subsets (calibration sensitivity analysis).

### Applications

- **Primate and hominid evolution:** Estimating divergence between humans and other apes. Estimates depend strongly on which mutation rate (phylogenetic or pedigree-based) and generation time are used, so reported ranges differ among studies.
- **Human population history:** Mitochondrial DNA and Y-chromosome dating of the most recent common ancestor of modern lineages (for example, the mitochondrial coalescence estimated by Cann, Stoneking, and Wilson).
- **Deep evolutionary timescales:** Dating the origin of animals, land plants, angiosperms, and eukaryotic lineages, often integrating many fossil calibrations.
- **Phylodynamics:** Estimating the origin and spread of viruses such as HIV-1 (for example, estimates of its introduction into humans dating to the early twentieth century by Korber and colleagues) and SARS-CoV-2.
- **Ancient DNA:** Using the age of ancient samples to calibrate the rate directly.
- **Gene family evolution:** Dating gene duplications and horizontal gene transfers.
- **Cancer genomics:** Clock-like mutational processes (for example, those associated with deamination at methylated CpG sites) have been used to estimate the timing of tumor evolutionary events. Interpretation depends on the tissue and on the assumptions about constancy of the mutational processes.
- **Conservation and biogeography:** Dating radiations associated with geological or climatic events, and estimating times of island colonization.

### Limitations and Pitfalls

- **Time–rate confounding:** Without informative calibrations, only relative times are identifiable.
- **Calibration errors:** Misidentified fossils, incorrect stratigraphic ages, or unjustified maximum bounds shift all dependent estimates.
- **Model misspecification:** Inadequate substitution models, ignoring saturation, or unmodeled compositional shifts bias distances.
- **Prior influence:** Tree priors and calibration priors interact, and their joint effective prior may differ markedly from what was intended.
- **Rate model choice:** Using a strict clock when rates vary produces biased ages, whereas an overly flexible model with few calibrations produces very wide intervals.
- **Gene tree discordance:** Incomplete lineage sorting and introgression cause gene divergence to differ from species divergence.
- **Time dependency of rates:** Rates estimated at the population level or over short intervals may not extrapolate to deep timescales.
- **Pedigree versus phylogenetic rates:** Per-generation mutation rates measured directly in families yield older divergence dates than traditional fossil-calibrated phylogenetic rates in some comparisons, and reconciling them remains an active research question.
- **Secondary calibration overconfidence:** Reusing point estimates from earlier studies as fixed ages ignores their uncertainty.

**Key Points**

- A molecular clock converts genetic distance into time using $T = d/(2r)$, which requires an independent estimate or calibration of the rate $r$.
- Under neutral theory the substitution rate equals the mutation rate, $k=\mu$, regardless of population size, which explains why a roughly constant rate is expected.
- Real rates vary with generation time, selection, population size, DNA repair, and genomic context, so relaxed clocks that allow rate variation among branches are generally needed for deep divergences.
- Distances must be corrected for multiple substitutions using substitution models such as JC69, K2P, or GTR with rate heterogeneity.
- Calibrations (fossils, geological events, tip dates, direct mutation rates) are essential because branch lengths encode only the product of rate and time.
- Bayesian methods propagate uncertainty in both calibrations and rate variation into credible intervals on node ages.
- Clock tests (likelihood ratio test, relative rate tests, root-to-tip regression with date randomization) assess whether clock assumptions and temporal signal are justified.
- Gene divergence times exceed species divergence times by the ancestral coalescent interval, about $2N_e$ generations in expectation.
- Reported dates are conditional on the model, calibrations, and data, and should be presented with their uncertainty and tested for sensitivity.

**Related Topics**

- Neutral and nearly neutral theories of molecular evolution
- Substitution models and model selection (JC69, K2P, HKY85, GTR, gamma rate heterogeneity)
- Relaxed clock models and rate autocorrelation
- Fossilized birth–death process and total-evidence dating
- Multispecies coalescent and gene tree–species tree discordance
- Phylodynamics and tip-dating of viral genomes
- Mutation rate estimation from pedigrees and ancient DNA
- Generation-time and life-history effects on substitution rate
- Epigenetic clocks and other biological age estimators
- Bayesian MCMC diagnostics and prior sensitivity analysis