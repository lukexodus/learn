## Divergence Time Estimation


### Overview

**Divergence time estimation** (molecular dating) infers when lineages split, from genetic or genomic differences among extant (and sometimes extinct or ancient) taxa. The result is a **time tree** (chronogram), a phylogeny whose branch lengths are in units of absolute time (for example millions of years, Myr) rather than expected substitutions per site.

The central difficulty is that sequence data contain only **genetic distance**, the product of a substitution rate and elapsed time. Converting distance to time requires additional information: fossil or geological **calibrations**, known sampling dates for fast-evolving samples (viruses, ancient DNA), or an independently measured mutation rate. Modern methods also model how the substitution rate varies among lineages (**relaxed clocks**) and propagate uncertainty from the data, the clock model, and the calibrations into the final dates.

**Key Points**

- Branch length $b$ equals rate $r$ times time $t$. Rate and time are not separately identifiable from sequences alone, so calibration information is always required to obtain absolute dates.
- The **strict molecular clock** assumes one constant rate across the tree. It is often rejected for real data, and **relaxed clock** models allow rates to vary among branches.
- Calibrations (usually fossils) generally provide **minimum** ages for nodes. Maximum ages are much harder to justify, so calibration priors are usually probability distributions with a hard minimum and a soft maximum.
- Bayesian methods (BEAST, MCMCTree, MrBayes, RevBayes, PhyloBayes) are the most widely used. Fast alternatives include penalized likelihood, least-squares dating, and RelTime.
- Adding more sequence data does **not** reduce node-age uncertainty to zero. Posterior uncertainty approaches a limit set by the calibrations and the time prior (the **infinite-sites** limit).
- Dates for gene divergences are not the same as dates for species divergences. Gene lineages coalesce before the populations split, so the difference matters most for recent divergences.
- Numerical dates in the literature are model-, calibration-, and dataset-dependent. Values quoted here are indicative, not definitive.

### Conceptual Foundations

#### The molecular clock hypothesis

Zuckerkandl and Pauling observed in the 1960s that amino acid differences among hemoglobins increased roughly in proportion to divergence time, which led to the **molecular clock** hypothesis. Kimura's **neutral theory** supplied a theoretical basis: for strictly neutral mutations in a diploid population of effective size $N_e$ with mutation rate $\mu$ per generation, the substitution rate $K$ equals the mutation rate, independent of population size:

$$K = 2N_e\mu \cdot \frac{1}{2N_e} = \mu$$

The clock "ticks" per generation under this model. Per-year rates therefore depend on generation time, which is one reason real clocks are often not constant among lineages. The molecular clock is better thought of as a statistical model of rate variation than as a perfectly regular process.

#### Distance, rate, and time

For two lineages that split at time $T$ in the past, each evolving at rate $r$ (substitutions per site per unit time), the expected pairwise distance is

$$d = 2rT \quad\Longrightarrow\quad T = \frac{d}{2r}$$

On a phylogeny, the length of branch $i$ is the product of its rate $r_i$ and its duration:

$$b_i = r_i\,\Delta t_i, \qquad \Delta t_i = t_{\text{parent}(i)} - t_i$$

Because only the product $b_i$ is informed by the sequences, many combinations of $(r_i, \Delta t_i)$ explain the data equally well. Dating methods resolve this by using priors or constraints on rates, times, or both.

#### Correcting observed differences

The observed proportion of differing sites $p$ underestimates true distance because of multiple substitutions at the same site (saturation). The Jukes–Cantor (JC69) correction is

$$d = -\frac{3}{4}\ln\!\left(1 - \frac{4}{3}p\right)$$

In practice, dating uses full model-based likelihoods (for example GTR + Γ) rather than pairwise corrections, but the principle is the same. Saturated sites (often third codon positions or fast-evolving loci in deep divergences) carry little reliable information on old nodes.

### Testing Clock-Likeness and Temporal Signal

| Test | Applies to | Idea |
| --- | --- | --- |
| **Likelihood ratio test (LRT) of the clock** | Topology with sequences | Compares the log-likelihood with and without a clock constraint |
| **Tajima's relative rate test** | Two ingroup taxa and an outgroup | Compares counts of unique substitutions in each ingroup lineage |
| **Root-to-tip regression** (TempEst) | Samples with known dates | Regresses root-to-tip distance on sampling date; a positive slope suggests temporal signal |
| **Date-randomization test** | Tip-dated data | Shuffles sampling dates and checks that the real-date rate estimate lies outside the randomized distribution |
| **BETS** (Bayesian Evaluation of Temporal Signal) | Tip-dated data | Compares marginal likelihoods of models with true dates versus no or randomized dates |

The clock LRT statistic for $s$ taxa is

$$\Delta = 2\left(\ln L_{\text{no clock}} - \ln L_{\text{clock}}\right) \sim \chi^2_{s-2}$$

Tajima's relative rate statistic, where $m_1$ and $m_2$ are unique differences in the two ingroup lineages, is

$$\chi^2 = \frac{(m_1 - m_2)^2}{m_1 + m_2}, \quad \text{df} = 1$$

For root-to-tip regression, the slope estimates the substitution rate and the x-intercept estimates the date of the most recent common ancestor (TMRCA). This is an exploratory tool: it ignores shared ancestry among samples and should not substitute for a full phylogenetic analysis.

### Clock Models

| Model | Rate assumption | Notes |
| --- | --- | --- |
| **Strict clock** | One rate for all branches | Appropriate for closely related taxa or data that pass clock tests |
| **Uncorrelated relaxed clock** (lognormal, exponential, gamma) | Each branch draws its rate independently from a shared distribution | Implemented in BEAST, MCMCTree (independent rates), and RevBayes |
| **Autocorrelated relaxed clock** (lognormal, CIR) | Child rates depend on the parent rate, so related lineages have similar rates | Thorne–Kishino model; used in MCMCTree (correlated rates) and PhyloBayes |
| **Local clocks** (fixed or random local clocks) | Rates are constant within clades but differ among them | Useful when a few rate shifts explain the heterogeneity |
| **Episodic and mixed clock models** | Shifts at specific times or a mixture of models | Used for events such as mass extinctions or radiations |
| **Penalized likelihood** | Rates are autocorrelated through a roughness penalty rather than a probability model | Used in r8s and treePL |

#### Uncorrelated lognormal clock

Each branch rate is drawn as

$$r_i \sim \text{LogNormal}(M, S), \qquad E[r_i] = e^{M + S^2/2}$$

The coefficient of variation of rates is

$$\text{CV} = \sqrt{e^{S^2} - 1}$$

A posterior CV near zero indicates a nearly clock-like dataset, and larger values indicate more rate variation.

#### Autocorrelated lognormal clock

In the Thorne–Kishino model, the log-rate of a branch is normally distributed around that of its parent, with variance proportional to elapsed time:

$$\ln r_i \mid r_{\text{parent}} \sim \mathcal{N}\!\left(\ln r_{\text{parent}} - \tfrac{\sigma^2\Delta t}{2},\ \sigma^2\Delta t\right)$$

#### Rate variation and biology

Substitution rates correlate with life-history traits such as generation time, body size, and metabolic rate. Smaller, shorter-lived organisms often show faster per-year rates than larger, longer-lived ones. Whether rate variation is better described as autocorrelated or uncorrelated depends on the dataset, and model comparison (for example using marginal likelihoods) can help choose between them.

### Calibration

#### Types of calibration information

| Source | Constrains | Strengths | Cautions |
| --- | --- | --- | --- |
| **Fossil node calibration** | Minimum (and sometimes soft maximum) age of a clade | Most common and direct | Fossils give only minimum ages; placement in the tree must be justified |
| **Tip dating (total evidence)** | Fossils included as tips with their own ages | Uses morphology and avoids selecting a single node | Requires a morphological dataset and a model for morphological evolution |
| **Fossilized birth–death (FBD) process** | Fossil sampling modeled within the tree prior | Treats fossils coherently and removes the need for many ad hoc node priors | Needs fossil occurrence data and assumptions about sampling |
| **Biogeographic or geological events** | Splits attributed to vicariance (for example island emergence or land-bridge formation) | Provides an independent time constraint | Dispersal across a barrier can occur after the barrier forms, so these are often maxima rather than exact ages |
| **Sampling dates (heterochronous data)** | Tip ages of viruses, bacteria, or ancient DNA | Allows direct estimation of rate | Requires measurable evolution over the sampling interval |
| **Secondary calibrations** | Ages taken from earlier dating studies | Useful when fossils are unavailable | Reuses uncertainty as if it were certain, so intervals are often too narrow |
| **Substitution-rate priors** | Rate from pedigree or other external studies | Helpful for recent divergences | Rates measured over short timescales can differ from long-term rates |

#### Calibration priors

A calibration is encoded as a prior on the node age. Common choices:

| Prior | Parameters | Typical use |
| --- | --- | --- |
| **Uniform** (hard bounds) | Minimum and maximum | Only when both bounds are firmly justified |
| **Lognormal with offset** | Offset (the fossil minimum), $M$, $S$ | Hard minimum with a long soft tail |
| **Exponential with offset** | Offset and mean | Hard minimum with a simple decaying tail |
| **Gamma with offset** | Offset, shape, rate | More flexible tail shapes |
| **Soft bounds** (for example MCMCTree's $B(t_L, t_U)$) | Bounds with small tail probabilities | Allows a small probability of the node lying outside the stated bounds |

#### Best practices for fossil calibrations

Well-justified calibrations typically document the following:

1. The specimen number and repository.
2. The phylogenetic justification for the fossil's placement, ideally from a cladistic analysis.
3. The stratigraphic position and the radiometric or biostratigraphic basis for the age.
4. Whether the fossil is assigned to the crown group or the stem group. A stem fossil does not constrain the crown node in the same way.
5. The rationale for any maximum bound.

#### Specified versus effective priors

When several calibrations and a tree prior are combined, the joint prior must satisfy ancestor-older-than-descendant constraints. The resulting **effective prior** on a calibrated node can differ markedly from the distribution the user specified. Running the analysis with no sequence data (sampling from the prior alone) shows the effective prior, and comparing it with the posterior shows how much the data contribute. Calibrated tree priors that condition on calibrations (Heled and Drummond) were developed to address this problem.

### Tree Priors for Divergence Times

The prior on node times (the **time prior** or tree prior) is a probabilistic model of the branching process.

| Prior | Model | Typical use |
| --- | --- | --- |
| **Yule** | Pure birth with speciation rate $\lambda$ | Species-level trees with negligible extinction |
| **Birth–death** | Speciation $\lambda$ and extinction $\mu$ | Species-level trees, with an extant sampling fraction $\rho$ |
| **Fossilized birth–death** | Adds fossil sampling rate $\psi$ | Tip dating and total-evidence analyses |
| **Coalescent** (constant, exponential, skyline, skygrid) | Models population-level lineage merging | Within-species and viral data |
| **Birth–death skyline** | Time-varying birth, death, and sampling | Epidemic data |

For a Yule process starting from $N_0$ lineages, the expected number of lineages grows as

$$E[N(t)] = N_0\,e^{\lambda t}$$

### Dating Methods

| Method | Approach | Strengths | Limitations |
| --- | --- | --- | --- |
| **Fully Bayesian MCMC** | Joint posterior of times, rates, and substitution parameters | Full uncertainty quantification; flexible priors and clock models | Computationally demanding on large datasets |
| **Approximate-likelihood Bayesian** (MCMCTree) | Taylor-series approximation to the likelihood | Makes genome-scale data tractable | Depends on the accuracy of the approximation |
| **Penalized likelihood** (r8s, treePL) | Maximizes likelihood minus a rate-roughness penalty | Fast; no explicit rate prior | Intervals usually require bootstrapping and are less comprehensive |
| **Least-squares dating** (LSD, LSD2) | Fits times to branch lengths by weighted least squares | Very fast, scales to very large trees | Does not model uncertainty as thoroughly |
| **RelTime** (MEGA) | Computes relative times from branch lengths without an explicit rate model | Very fast | Absolute dates need calibrations applied afterwards |
| **Root-to-tip regression** | Linear regression of distance on sampling date | Simple diagnostic of temporal signal | Ignores shared ancestry |

#### Bayesian formulation

Let $D$ be the sequence data, $\mathbf{t}$ the vector of node times, $\mathbf{r}$ the branch rates, $\boldsymbol{\theta}$ the substitution-model parameters, $\nu$ the parameters of the rate model, and $\boldsymbol{\psi}$ the parameters of the time prior (with calibrations $C$). The posterior is

$$P(\mathbf{t},\mathbf{r},\boldsymbol{\theta},\nu,\boldsymbol{\psi}\mid D)\ \propto\ P(D\mid \mathbf{t},\mathbf{r},\boldsymbol{\theta})\ P(\mathbf{r}\mid \mathbf{t},\nu)\ P(\mathbf{t}\mid \boldsymbol{\psi},C)\ P(\boldsymbol{\theta})\,P(\nu)\,P(\boldsymbol{\psi})$$

The likelihood depends on times and rates only through the branch lengths $b_i = r_i\,\Delta t_i$.

#### Approximate likelihood

For large datasets, the log-likelihood is approximated by a second-order Taylor expansion around the maximum likelihood branch lengths $\hat{\mathbf{b}}$:

$$\ln L(\mathbf{b}) \approx \ln L(\hat{\mathbf{b}}) + \mathbf{g}^{\top}(\mathbf{b}-\hat{\mathbf{b}}) + \tfrac{1}{2}(\mathbf{b}-\hat{\mathbf{b}})^{\top}\mathbf{H}(\mathbf{b}-\hat{\mathbf{b}})$$

Here $\mathbf{g}$ and $\mathbf{H}$ are the gradient and Hessian of the log-likelihood with respect to the branch lengths, computed once from the sequence data. This avoids recomputing the full phylogenetic likelihood at every MCMC step.

#### Penalized likelihood

Penalized likelihood maximizes

$$\ln PL = \ln L(\mathbf{r},\mathbf{t}) - \alpha\sum_{i}\left(r_{\text{anc}(i)} - r_i\right)^2$$

where $\alpha$ is the smoothing parameter (often written $\lambda$ in software documentation) that controls how strongly rate changes between ancestor and descendant branches are penalized. Large $\alpha$ approaches a strict clock and small $\alpha$ allows large rate shifts. The smoothing value is usually chosen by **cross-validation**: each terminal branch is removed in turn, and $\alpha$ is picked to minimize the prediction error.

### Tip Dating, Total Evidence, and the FBD Process

In **node dating**, a fossil is converted into a prior on the age of an internal node, which discards much of the fossil's information. **Tip dating** places fossils as tips on the tree with their own ages, and the tree prior models the whole process.

- **Total-evidence dating** analyzes molecular data for living taxa and morphological data for both living and fossil taxa on one tree. Fossil placement is inferred jointly with divergence times, and a model of morphological character evolution (commonly the Mk model) is needed.
- The **fossilized birth–death process** gives the tree prior parameters for speciation $\lambda$, extinction $\mu$, fossil sampling $\psi$, and extant sampling $\rho$. Fossils can be sampled ancestors (lying directly on a lineage) in some implementations.
- Tip dating usually reduces dependence on subjective choices about which node a fossil calibrates, but it increases model dependence, and results can be sensitive to the morphological clock and to the assumed sampling process.

### Heterochronous Data: Viruses and Ancient DNA

For fast-evolving pathogens, sequences collected at different times contain enough substitutions for the rate to be estimated directly from **tip dates** without fossils.

- Tip dates are specified as sampling dates, and the clock rate is a parameter with its own prior.
- Coalescent or birth–death skyline priors are common for epidemic analyses.
- The rate and TMRCA estimates are informative only if the data show **temporal signal**, which should be tested by root-to-tip regression, date-randomization, or BETS before interpretation.
- Ancient DNA works similarly: radiocarbon-dated samples calibrate the rate for recent divergences.

For example, early analyses of SARS-CoV-2 genomes placed the TMRCA of sampled lineages in late 2019 using tip-dated coalescent models. Such estimates depend on the sampling, the prior, and the clock model, so intervals matter more than point estimates.

### Gene Trees, Species Trees, and the Coalescent

A gene divergence time is older than the corresponding species divergence time by the coalescent waiting time in the ancestral population:

$$t_{\text{gene}} = t_{\text{species}} + t_{\text{coal}}, \qquad E[t_{\text{coal}}] \approx 2N_e \text{ generations (for a pair of lineages in a diploid population)}$$

For recent splits and large ancestral populations, concatenating loci and treating gene divergences as species divergences systematically overestimates species ages. The **multispecies coalescent** (MSC) models this directly. Implementations include BPP (with divergence times $\tau$ and population sizes $\theta$ in substitution units that must be converted using a rate) and StarBEAST2. MSC-based dating is computationally heavier and is typically used for shallow divergences.

### Uncertainty and the Infinite-Sites Limit

Posterior credible intervals (usually the 95% highest posterior density, HPD) reflect uncertainty in the data, the rate model, and the calibrations.

For a node age, the posterior width declines as sequence data accumulate but does not go to zero. Instead, as the number of sites tends to infinity, the posterior converges to a limiting distribution determined by the calibrations and the time prior.

- This is the **infinite-sites** limit. It implies that with a fixed set of calibrations, more molecular data have diminishing returns.
- Plotting posterior means against posterior credible interval widths across nodes (an **infinite-sites plot**) approaches a straight line when the data are essentially infinite. A scatter with a large residual indicates that more sequence data could still help.
- The practical consequence is that improving calibrations (better fossils, better-justified bounds) is often more valuable than sequencing more loci.

### Data and Modeling Considerations

- **Partitioning:** Genes, codon positions, or rate classes can be placed in partitions with separate substitution models and relative rates, which improves fit for heterogeneous data.
- **Locus selection:** Clock-like loci (low rate variation among lineages, no saturation, no evidence of paralogy or introgression) give more reliable dates.
- **Substitution model:** Misspecified substitution models bias branch lengths, especially for deep nodes.
- **Time-dependent rates:** Rate estimates over short timescales tend to be higher than over long timescales, which is commonly attributed to unpurged slightly deleterious mutations in recent branches [Inference]. Extrapolating a recent rate to deep divergences can therefore bias dates.
- **Pedigree versus phylogenetic rates:** Direct pedigree-based mutation rates for humans, converted using generation time, imply older divergences among apes than fossil-calibrated phylogenetic rates. Reconciling the two remains an active area of work.
- **Topology uncertainty:** Dating usually fixes or integrates over a topology. Wrong topology, long-branch attraction, and incomplete lineage sorting all affect dates.
- **Time units:** Software differs in the unit for time (PAML's MCMCTree uses 100 Myr by default, whereas BEAST uses whatever units the calibrations are given in). Consistency between calibration units and rate priors is essential.

### Workflow

```mermaid
flowchart TD
    A["Sequence alignment"] --> B["Select substitution model and partitions"]
    B --> C["Estimate tree topology"]
    C --> D["Test clock-likeness and temporal signal"]
    D --> E["Choose clock model"]
    E --> F["Define calibrations and tree prior"]
    F --> G["Run prior-only analysis"]
    G --> H["Run full analysis with data"]
    H --> I["Check convergence and prior sensitivity"]
    I --> J["Report time tree with credible intervals"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Calibrated Time Tree (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Calibrated Time Tree (svg_diagram)</text>
<rect x="60" y="36" width="12" height="12" fill="#f2b134" fill-opacity="0.5" stroke="currentColor" />
<text x="78" y="47" font-size="11" fill="currentColor">Fossil calibration prior</text>
<rect x="280" y="36" width="12" height="12" fill="#4aa3df" fill-opacity="0.5" stroke="currentColor" />
<text x="298" y="47" font-size="11" fill="currentColor">Posterior 95% credible interval</text>
<line x1="160" y1="105" x2="160" y2="225" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="105" x2="510" y2="105" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="225" x2="435" y2="225" stroke="currentColor" stroke-width="2" />
<line x1="510" y1="80" x2="510" y2="130" stroke="currentColor" stroke-width="2" />
<line x1="510" y1="80" x2="660" y2="80" stroke="currentColor" stroke-width="2" />
<line x1="510" y1="130" x2="660" y2="130" stroke="currentColor" stroke-width="2" />
<line x1="435" y1="200" x2="435" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="435" y1="200" x2="660" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="435" y1="250" x2="660" y2="250" stroke="currentColor" stroke-width="2" />
<rect x="460" y="95" width="75" height="20" fill="#f2b134" fill-opacity="0.45" stroke="none" />
<rect x="100" y="155" width="110" height="20" fill="#4aa3df" fill-opacity="0.45" stroke="none" />
<text x="497" y="150" text-anchor="middle" font-size="10" fill="currentColor">calibrated node</text>
<text x="160" y="262" text-anchor="middle" font-size="10" fill="currentColor">root age interval</text>
<text x="670" y="84" font-size="12" fill="currentColor">Taxon A</text>
<text x="670" y="134" font-size="12" fill="currentColor">Taxon B</text>
<text x="670" y="204" font-size="12" fill="currentColor">Taxon C</text>
<text x="670" y="254" font-size="12" fill="currentColor">Taxon D</text>
<line x1="60" y1="290" x2="660" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="660" y1="290" x2="660" y2="296" stroke="currentColor" />
<text x="660" y="310" text-anchor="middle" font-size="10" fill="currentColor">0</text>
<line x1="560" y1="290" x2="560" y2="296" stroke="currentColor" />
<text x="560" y="310" text-anchor="middle" font-size="10" fill="currentColor">20</text>
<line x1="460" y1="290" x2="460" y2="296" stroke="currentColor" />
<text x="460" y="310" text-anchor="middle" font-size="10" fill="currentColor">40</text>
<line x1="360" y1="290" x2="360" y2="296" stroke="currentColor" />
<text x="360" y="310" text-anchor="middle" font-size="10" fill="currentColor">60</text>
<line x1="260" y1="290" x2="260" y2="296" stroke="currentColor" />
<text x="260" y="310" text-anchor="middle" font-size="10" fill="currentColor">80</text>
<line x1="160" y1="290" x2="160" y2="296" stroke="currentColor" />
<text x="160" y="310" text-anchor="middle" font-size="10" fill="currentColor">100</text>
<line x1="60" y1="290" x2="60" y2="296" stroke="currentColor" />
<text x="60" y="310" text-anchor="middle" font-size="10" fill="currentColor">120</text>
<text x="360" y="330" text-anchor="middle" font-size="12" fill="currentColor">Time before present (Ma)</text>
</svg>

### Worked Examples

#### Strict-clock arithmetic and root-to-tip regression

**Example**

```python
import math

def jc69_distance(p):
    """Jukes-Cantor corrected distance from the proportion of differing sites p."""
    return -0.75 * math.log(1.0 - (4.0 / 3.0) * p)

def divergence_time(d, rate):
    """Strict clock: d = 2 * rate * T, so T = d / (2 * rate)."""
    return d / (2.0 * rate)

def calibrate_rate(d_cal, t_cal):
    """Per-lineage rate implied by a node of known age."""
    return d_cal / (2.0 * t_cal)

def root_to_tip(times, dists):
    """Least-squares regression of root-to-tip distance on sampling time."""
    n = len(times)
    mx = sum(times) / n
    my = sum(dists) / n
    sxx = sum((x - mx) ** 2 for x in times)
    sxy = sum((x - mx) * (y - my) for x, y in zip(times, dists))
    slope = sxy / sxx
    intercept = my - slope * mx
    return slope, intercept, -intercept / slope  # rate, intercept, x-intercept (TMRCA)

# 1. Two-species strict-clock estimate with an illustrative rate
p = 0.0120
d = jc69_distance(p)
T = divergence_time(d, rate=1.0e-9)  # substitutions/site/year/lineage

# 2. Fossil-calibrated rate, then dating other nodes
rate_cal = calibrate_rate(d_cal=0.30, t_cal=60.0)  # Myr
dates = [divergence_time(dd, rate_cal) for dd in (0.18, 0.09)]

# 3. Idealized (noise-free) tip-dated data
years = [2000, 2005, 2010, 2015, 2020]
dist = [0.0100, 0.0125, 0.0150, 0.0175, 0.0200]
slope, intercept, tmrca = root_to_tip(years, dist)

print(f"JC69 distance:            {d:.6f}")
print(f"Strict-clock divergence:  {T / 1e6:.2f} Myr")
print(f"Calibrated rate:          {rate_cal:.4f} substitutions/site/Myr")
print("Node dates (Myr):         " + ", ".join(f"{t:.1f}" for t in dates))
print(f"Root-to-tip slope:        {slope:.2e} substitutions/site/year")
print(f"Estimated TMRCA:          {tmrca:.1f}")
```

**Output**

```text
JC69 distance:            0.012097
Strict-clock divergence:  6.05 Myr
Calibrated rate:          0.0025 substitutions/site/Myr
Node dates (Myr):         36.0, 18.0
Root-to-tip slope:        5.00e-04 substitutions/site/year
Estimated TMRCA:          1980.0
```

All rates, distances, and dates here are illustrative and not from a real dataset. The root-to-tip data are noise-free by construction, whereas real data scatter around the regression line. Exact output formatting may vary by Python version.

#### MCMCTree configuration sketch

MCMCTree (part of PAML) uses a two-stage approximate-likelihood workflow. First, run with `usedata = 3` to generate the gradient and Hessian file, then run again with `usedata = 2` to sample the posterior. Syntax and defaults may vary among PAML versions, so consult the documentation of the installed version.

```text
seed = -1
seqfile = alignment.phy
treefile = calibrated_tree.nwk
mcmcfile = mcmc.txt
outfile = out.txt
ndata = 1
seqtype = 0
usedata = 2          * 3 first to create the in.BV file, then 2
clock = 2            * 1 strict, 2 independent rates, 3 correlated rates
model = 4
alpha = 0.5
ncatG = 5
cleandata = 0
BDparas = 1 1 0.1    * birth, death, sampling fraction
kappa_gamma = 6 2
alpha_gamma = 1 1
rgene_gamma = 2 20 1
sigma2_gamma = 1 10 1
finetune = 1: 0.1 0.1 0.1 0.01 0.5
print = 1
burnin = 20000
sampfreq = 50
nsample = 20000
```

A matching tree file with soft-bounded calibrations (time unit of 100 Myr, so 0.25 is 25 Ma):

```text
((A,B)'B(0.25,0.40)',(C,D))'B(0.80,1.10)';
```

#### BEAST 2 setup outline

1. Import the alignment in BEAUti and define partitions, site models, and clock models.
2. Choose a clock model (strict, optimised relaxed clock, or uncorrelated lognormal relaxed clock) and set a prior on the mean clock rate if one is available.
3. Choose a tree prior (Yule, birth–death, or FBD with the sampled-ancestors package).
4. Add MRCA priors: define a taxon set for each calibrated clade, choose a distribution (for example lognormal with an offset equal to the fossil minimum), and decide whether to monophyly-constrain the clade.
5. Run the MCMC, then inspect trace files in Tracer and summarize trees with TreeAnnotator (typically as a maximum clade credibility tree with median or mean node heights).

#### Fast penalized-likelihood dating

A treePL configuration with one calibrated node (option names may vary by version):

```text
treefile = tree_with_branch_lengths.tre
numsites = 5000
mrca = CAL1 TaxonA TaxonB
min = CAL1 60.0
max = CAL1 80.0
smooth = 1
thorough
outfile = dated.tre
```

An R example using `ape::chronos`:

```r
library(ape)
tr  <- read.tree("tree_with_branch_lengths.tre")
cal <- makeChronosCalib(tr, node = "root", age.min = 60, age.max = 80)
dated <- chronos(tr, lambda = 1, model = "relaxed", calibration = cal)
write.tree(dated, "dated.tre")
```

### Software Overview

| Software | Method | Notes |
| --- | --- | --- |
| **BEAST 1.10 / BEAST 2** | Bayesian MCMC | Wide choice of clock models, tree priors, tip dating, skyline models, and many add-on packages |
| **MCMCTree (PAML)** | Bayesian with approximate likelihood | Efficient for genome-scale data; soft-bound calibrations |
| **MrBayes** | Bayesian | Supports tip dating and FBD |
| **RevBayes** | Bayesian with a graphical-model language | Highly flexible custom models |
| **PhyloBayes** | Bayesian | Autocorrelated clocks and site-heterogeneous substitution models |
| **r8s / treePL** | Penalized likelihood | Fast; bootstrap needed for intervals |
| **chronos (ape)** | Penalized-likelihood variants | R environment |
| **LSD2** (also available inside IQ-TREE 2) | Least-squares dating | Very fast; suitable for very large trees |
| **MEGA (RelTime)** | Relative-time method | Calibrations are applied afterward to convert to absolute time |
| **TreeTime** | Maximum-likelihood dating | Often used for viral phylogenies |
| **TempEst** | Root-to-tip regression | Exploratory check for temporal signal |
| **Tracer, TreeAnnotator, FigTree** | Diagnostics and visualization | Companion tools for BEAST output |
| **TimeTree (resource)** | Compilation of published divergence times | Useful for secondary comparisons, with the cautions about secondary calibrations |

Software behavior, option names, and default priors change between versions, so verify against current documentation.

### MCMC Diagnostics and Model Comparison

- **Convergence:** Run at least two independent chains and check that they agree. A common rule of thumb is an effective sample size (ESS) of at least 200 for all parameters of interest.
- **Trace inspection:** Look for stationarity and good mixing, and discard an appropriate burn-in.
- **Prior sensitivity:** Run with no sequence data to see the effective prior, then compare it with the posterior. Little change from prior to posterior means the data are uninformative about that parameter.
- **Calibration sensitivity:** Re-run the analysis leaving out each calibration in turn (cross-validation of calibrations) to detect conflicting or misleading calibrations.
- **Model comparison:** Marginal likelihoods from path sampling or stepping-stone sampling support Bayes factor comparisons between strict and relaxed clocks, between uncorrelated and autocorrelated clocks, and between tree priors. Marginal likelihood estimators can be noisy, so replicates are advisable.
- **Rate diagnostics:** Examine the posterior of the rate-variation parameter (the lognormal standard deviation or the CV). Values near zero suggest a strict clock would suffice.

### Applications and Case Studies

| Question | Typical approach | Comment |
| --- | --- | --- |
| Timing of the crown radiation of placental mammals | Fossil-calibrated relaxed clocks on genome-scale data | Estimates differ in how much of the radiation precedes the end-Cretaceous extinction, and results depend on calibration and model choices |
| Origin of flowering plants | Relaxed clocks with fossil calibrations | Molecular estimates are often older than the oldest unequivocal angiosperm fossils, and the discrepancy is debated |
| Early animal evolution | Relaxed clocks with limited fossil constraints | Estimates of crown animal origin often predate the Cambrian, with wide intervals |
| Human–chimpanzee divergence | Fossil-calibrated phylogenetic rates versus pedigree mutation rates | Estimates span a range, partly because of the rate discrepancy discussed earlier |
| Pathogen origin and spread | Tip-dated coalescent or birth–death skyline models | Estimates depend on sampling density and temporal signal |
| Species-level radiations (for example island birds, cichlids) | Birth–death or FBD priors with geological or fossil calibrations | Vicariance and island-age calibrations should be treated as maxima unless dispersal is excluded |

### Common Pitfalls and Misconceptions

- **"A fossil gives the age of the node."** A fossil gives a minimum age for the clade it belongs to. The true divergence is older by an unknown interval.
- **"More loci will give precise dates."** Calibration uncertainty sets a floor on precision (the infinite-sites limit).
- **"Secondary calibrations are as good as fossils."** Treating a previous estimate as a fixed constraint discards its uncertainty and can give falsely narrow intervals.
- **"The molecular clock must be strict."** Modern analyses assume rate variation and estimate it.
- **"Gene divergence equals species divergence."** Coalescence in the ancestral population makes gene divergences older, with the largest effect on recent splits.
- **"Dating without calibrations gives absolute ages."** Without calibration or tip dates, only relative times are identifiable.
- **"A narrow credible interval means the date is accurate."** Credible intervals are conditional on the model and calibrations. Misplaced fossils, wrong topology, or a misspecified clock model can give precise but wrong dates.
- **"Vicariance events fix divergence times."** Dispersal after a barrier formed can produce younger splits, and older lineages can predate the barrier.
- **"Tip-dating removes subjectivity."** It replaces node-calibration choices with choices about the morphological model, fossil sampling, and priors.

### Selected Literature

(Verify details before citing.)

- Zuckerkandl, E. and Pauling, L., 1965, "Evolutionary divergence and convergence in proteins," in *Evolving Genes and Proteins*.
- Kimura, M., 1968, "Evolutionary rate at the molecular level," *Nature*.
- Thorne, J.L., Kishino, H. and Painter, I.S., 1998, "Estimating the rate of evolution of the rate of molecular evolution," *Molecular Biology and Evolution*.
- Sanderson, M.J., 2002, "Estimating absolute rates of molecular evolution and divergence times: a penalized likelihood approach," *Molecular Biology and Evolution*.
- Drummond, A.J. et al., 2006, "Relaxed phylogenetics and dating with confidence," *PLoS Biology*.
- Yang, Z. and Rannala, B., 2006, "Bayesian estimation of species divergence times under a molecular clock using multiple fossil calibrations with soft bounds," *Molecular Biology and Evolution*.
- Rannala, B. and Yang, Z., 2007, "Inferring speciation times under an episodic molecular clock," *Systematic Biology*.
- dos Reis, M. and Yang, Z., 2011, "Approximate likelihood calculation on a phylogeny for Bayesian estimation of divergence times," *Molecular Biology and Evolution*.
- Heled, J. and Drummond, A.J., 2012, "Calibrated tree priors for relaxed phylogenetics and divergence time estimation," *Systematic Biology*.
- Parham, J.F. et al., 2012, "Best practices for justifying fossil calibrations," *Systematic Biology*.
- Ronquist, F. et al., 2012, "A total-evidence approach to dating with fossils, applied to the early radiation of the Hymenoptera," *Systematic Biology*.
- Heath, T.A., Huelsenbeck, J.P. and Stadler, T., 2014, "The fossilized birth–death process for coherent calibration of divergence-time estimates," *PNAS*.
- dos Reis, M., Donoghue, P.C.J. and Yang, Z., 2016, "Bayesian molecular clock dating of species divergences in the genomics era," *Nature Reviews Genetics*.
- Rambaut, A. et al., 2016, "Exploring the temporal structure of heterochronous sequences using TempEst," *Virus Evolution*.
- To, T.-H. et al., 2016, "Fast dating using least-squares criteria and algorithms," *Systematic Biology*.
- Duchêne, S. et al., 2020, "Bayesian evaluation of temporal signal in measurably evolving populations," *Molecular Biology and Evolution*.
- Ho, S.Y.W. et al., 2005, "Time dependency of molecular rate estimates and systematic overestimation of recent divergence times," *Molecular Biology and Evolution*.

**Conclusion**

Divergence time estimation turns sequence differences into a timescale by combining a model of how substitution rates vary across the tree, a prior on the branching process, and external calibration information. Because rate and time are confounded, the quality of the calibrations and the realism of the clock model usually matter more than the quantity of sequence data, and the infinite-sites limit makes this precise. Reliable practice involves testing clock-likeness or temporal signal, justifying every calibration, inspecting the effective prior, checking convergence, and testing sensitivity to calibration and model choices. Results are best reported as credible intervals that acknowledge their dependence on these choices rather than as single dates.

**Related Topics**

- Molecular clock theory and the neutral theory of molecular evolution
- Substitution models and rate heterogeneity among sites
- Bayesian phylogenetic inference and MCMC diagnostics
- Fossil calibration justification and the fossil record's incompleteness
- Fossilized birth–death process and total-evidence dating
- Multispecies coalescent and species-tree estimation
- Phylodynamics and epidemic dating with skyline models
- Ancient DNA and tip-calibrated rates
- Rate variation and life-history traits
- Diversification rate analysis on time trees
- Biogeographic dating and vicariance versus dispersal