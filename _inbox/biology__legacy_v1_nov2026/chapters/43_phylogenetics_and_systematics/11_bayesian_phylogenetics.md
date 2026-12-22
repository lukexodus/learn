## Bayesian Phylogenetics


### Overview

**Bayesian phylogenetics** infers evolutionary trees by combining the likelihood of the observed data under an explicit evolutionary model with prior probability distributions over the tree, branch lengths, and model parameters. The result is a **posterior distribution** over trees and parameters, not a single point estimate. Uncertainty is therefore summarized directly from the distribution: the proportion of posterior samples containing a clade is the **posterior probability** of that clade, conditional on the data, the model, and the priors.

By Bayes' theorem, for data $D$ (an alignment), tree topology $\tau$, branch lengths $\mathbf{t}$, and substitution model parameters $\theta$:

$$P(\tau, \mathbf{t}, \theta \mid D) = \frac{P(D \mid \tau, \mathbf{t}, \theta)\, P(\tau, \mathbf{t}, \theta)}{P(D)}$$

where the denominator, the **marginal likelihood** (or model evidence), is:

$$P(D) = \sum_{\tau} \int_{\mathbf{t}} \int_{\theta} P(D \mid \tau, \mathbf{t}, \theta)\, P(\tau, \mathbf{t}, \theta)\, d\theta\, d\mathbf{t}$$

This sum over all topologies and integral over continuous parameters cannot be computed analytically for realistic datasets. Bayesian phylogenetics therefore relies on **Markov chain Monte Carlo (MCMC)**, which samples from the posterior without evaluating $P(D)$.

**Key Points**

- The likelihood $P(D \mid \tau, \mathbf{t}, \theta)$ is computed with the same machinery as Maximum Likelihood: a continuous-time Markov substitution model and Felsenstein's pruning algorithm.
- The additional ingredient is the prior, which must be specified for topology, branch lengths (or node times), and every model parameter.
- MCMC explores the posterior by proposing parameter changes and accepting or rejecting them. Convergence and mixing must be diagnosed.
- Posterior clade probabilities tend to be higher than bootstrap proportions for the same data, and they are not interchangeable measures of support.
- Bayesian frameworks integrate naturally with relaxed molecular clocks, fossil calibrations, species-tree inference, phylogeography, and trait evolution.
- Widely used software includes MrBayes, BEAST and BEAST 2, RevBayes, PhyloBayes, and ExaBayes.

### Historical Context

| Contributor | Year | Contribution |
| --- | --- | --- |
| Thomas Bayes; Pierre-Simon Laplace | 1763; 1774 | Foundations of Bayesian inference. |
| Metropolis et al. | 1953 | The Metropolis algorithm for sampling from distributions. |
| Hastings | 1970 | Generalization to asymmetric proposals (Metropolis-Hastings). |
| Geman and Geman | 1984 | Gibbs sampling. |
| Rannala and Yang | 1996 | Bayesian estimation of phylogeny, with posterior probabilities of trees. |
| Mau and Newton; Mau, Newton, and Larget | 1996-1999 | MCMC for phylogenetic trees. |
| Li, Pearl, and Doss | 2000 | Early MCMC phylogenetic approaches (Bayesian tree inference). |
| Huelsenbeck and Ronquist | 2001 | MrBayes. |
| Drummond and Rambaut | 2007 | BEAST. |
| Drummond et al. | 2006 | Relaxed molecular clocks in a Bayesian framework. |
| Lartillot and Philippe | 2004 | CAT site-heterogeneous mixture model (PhyloBayes). |
| Bouckaert et al. | 2014 | BEAST 2. |
| Höhna et al. | 2016 | RevBayes with graphical-model specification. |

### Foundations of Bayesian Inference

#### Components

| Component | Meaning in phylogenetics |
| --- | --- |
| **Likelihood** | Probability of the alignment given tree, branch lengths, and model. |
| **Prior** | Beliefs about topology, branch lengths, and parameters before seeing the data. |
| **Posterior** | Updated distribution after conditioning on the data. |
| **Marginal likelihood** | Normalizing constant, used for Bayesian model comparison. |

#### Posterior as a Sample

MCMC produces a correlated sequence of samples $\{(\tau^{(i)}, \mathbf{t}^{(i)}, \theta^{(i)})\}_{i=1}^{N}$. Posterior quantities are estimated by averaging over samples. For a clade $C$:

$$\hat{P}(C \mid D) = \frac{1}{N}\sum_{i=1}^{N} \mathbf{1}\big[C \in \tau^{(i)}\big]$$

where $\mathbf{1}[\cdot]$ is the indicator function. Because samples are autocorrelated, the effective number of independent samples is smaller than $N$.

### Priors

Prior choice is a central modeling decision. Posterior conclusions can be sensitive to it, particularly when data are weakly informative.

#### Topology Priors

- **Uniform prior over labeled topologies:** every tree has equal prior probability. This is the default in many programs. It implies non-uniform priors on clades, because some clades occur in many more topologies than others.
- **Birth-death or Yule priors (tree-shape priors with times):** the topology prior derives from a speciation process. The Yule process has speciation rate $\lambda$ and no extinction; the birth-death process adds extinction rate $\mu$ and may include a sampling fraction $\rho$.
- **Coalescent priors:** used for population-level data, with constant or variable population size.
- **Topological constraints:** specified clades fixed as monophyletic, or a backbone tree enforced.

#### Branch-Length and Node-Time Priors

- **Exponential prior on branch lengths:** a common default for unclock trees, with a mean parameter (for example 0.1 substitutions per site). Exponential priors with mean too small relative to true branch lengths can produce the **long-tree artifact**, an overestimation of tree length.
- **Compound Dirichlet priors:** place a prior on total tree length and divide it among branches, reducing the long-tree artifact in some datasets.
- **Time-tree priors:** under a clock, node ages are given a prior from a birth-death, Yule, or coalescent process, constrained by calibrations.

#### Substitution Model Priors

| Parameter | Typical prior |
| --- | --- |
| Base frequencies $\boldsymbol{\pi}$ | Dirichlet$(1,1,1,1)$ (flat) |
| Exchangeabilities (GTR) | Dirichlet$(1,1,1,1,1,1)$ |
| Transition/transversion ratio $\kappa$ | Lognormal or gamma |
| Gamma shape $\alpha$ | Exponential, or uniform on a bounded interval |
| Proportion of invariable sites | Uniform$(0,1)$ |

Priors that look uninformative on one parameterization can be informative on another (for example, a flat prior on $\kappa$ versus a flat prior on the transition proportion).

#### Fossil Calibration Priors

Calibrations specify prior distributions on node ages:

- **Uniform:** equal probability between a hard minimum and maximum.
- **Lognormal or exponential (offset):** a hard minimum age from the oldest fossil, with a soft tail for the maximum.
- **Normal:** used for secondary calibrations from earlier studies, where the uncertainty from the earlier analysis should be propagated.

Calibration choice strongly affects dates. The **effective prior** (the joint prior implied by multiple calibrations plus the tree prior) can differ from the specified marginal priors and should be examined by running MCMC without data (sampling from the prior).

#### Prior Sensitivity

Good practice includes:

1. **Sampling from the prior** (running MCMC with the data omitted) to see what the priors imply.
2. **Comparing posterior to prior** for key parameters, because a posterior nearly identical to the prior shows that the data carry little information about that parameter.
3. **Testing alternative priors** and checking whether conclusions change.

### Markov Chain Monte Carlo

#### Metropolis-Hastings Algorithm

Let the current state be $x$ and the target posterior be $\pi(x)$.

1. Propose a new state $x'$ from a proposal distribution $q(x' \mid x)$.
2. Compute the acceptance probability:

$$\alpha(x \to x') = \min\left(1, \; \frac{\pi(x')\, q(x \mid x')}{\pi(x)\, q(x' \mid x)}\right)$$

For the phylogenetic posterior, the ratio expands to the product of three terms:

$$\frac{\pi(x')}{\pi(x)} = \underbrace{\frac{P(D \mid x')}{P(D \mid x)}}_{\text{likelihood ratio}} \times \underbrace{\frac{P(x')}{P(x)}}_{\text{prior ratio}}$$

with the proposal ratio $q(x \mid x')/q(x' \mid x)$ (the Hastings ratio) as the third factor. The marginal likelihood $P(D)$ cancels, which is why MCMC avoids computing it.

3. Draw $u \sim \text{Uniform}(0,1)$. Accept the proposal if $u < \alpha$, otherwise keep $x$.
4. Record the state (typically every $k$ generations, called **thinning**) and repeat.

Under regularity conditions, the chain's stationary distribution is the posterior.

#### Proposal Mechanisms (Moves)

| Parameter type | Common moves |
| --- | --- |
| Continuous parameters (for example $\kappa$, $\alpha$) | Sliding window, multiplier, normal random walk |
| Simplexes (frequencies, exchangeabilities) | Dirichlet proposals |
| Branch lengths | Multiplier on single branches, or on tree length |
| Topology | NNI, SPR, TBR, stochastic NNI, extending TBR |
| Node ages (clock trees) | Subtree slide, subtree exchange, Wilson-Balding, node-height scaling |
| Rate multipliers | Multiplier moves |

Mixing across topology space is often the hardest part. Tuning parameters (window width, multiplier strength) are adjusted so that acceptance rates fall in a reasonable range (often cited as roughly 20% to 40%, a rule of thumb that varies by move type and dimension).

#### Metropolis-Coupled MCMC (MC$^3$)

Posteriors over trees often have multiple peaks separated by low-probability valleys. In MC$^3$, several chains run in parallel. One **cold chain** targets the posterior $\pi(x)$, while $m$ **heated chains** target flattened versions:

$$\pi_i(x) \propto \pi(x)^{\beta_i}, \qquad \beta_i = \frac{1}{1 + \lambda i}, \quad i = 0, 1, \ldots, m$$

where $\lambda$ is the heating increment and $\beta_0 = 1$ for the cold chain. Chains periodically attempt to swap states, with swap acceptance probability:

$$\alpha_{\text{swap}} = \min\left(1, \; \frac{\pi_i(x_j)\,\pi_j(x_i)}{\pi_i(x_i)\,\pi_j(x_j)}\right)$$

Heated chains cross valleys more easily, and accepted swaps carry those states to the cold chain. Only the cold chain's samples are used for inference. Too much heating gives low swap rates, and too little provides no benefit. Swap acceptance rates of roughly 10% to 70% between adjacent chains are commonly targeted (a practical guideline, not a strict rule).

#### Other Sampling Strategies

- **Gibbs and conjugate updates** where full conditional distributions are available.
- **Hamiltonian Monte Carlo (HMC):** uses gradient information, used for continuous parameters in some phylogenetic software.
- **Stepping-stone and path sampling:** for estimating marginal likelihoods (see Model Comparison).
- **Sequential Monte Carlo** and **variational Bayes:** approximate alternatives for very large datasets, with different accuracy and speed trade-offs.

### Models in Bayesian Phylogenetics

The substitution models are shared with Maximum Likelihood (JC69, HKY85, GTR, empirical amino acid matrices, codon models, gamma and invariant-site extensions). Features that are especially prominent in Bayesian practice include:

#### Site and Partition Heterogeneity

- **Partitioned models:** each partition has its own parameters, with rates linked or unlinked across partitions.
- **Mixture models:** the CAT and CAT-GTR models in PhyloBayes use a Dirichlet process to cluster sites into categories with distinct equilibrium amino acid frequencies, which can reduce long-branch attraction artifacts in deep phylogenies. Whether they outperform partitioned models depends on the dataset.
- **Reversible-jump MCMC** over substitution models: model uncertainty is integrated out by sampling models in proportion to their posterior (for example the reversible-jump over GTR submodels in BEAST 2 and MrBayes).

#### Molecular Clock Models

| Clock model | Description |
| --- | --- |
| **Strict clock** | A single rate across all branches. |
| **Uncorrelated relaxed clock (lognormal or exponential)** | Each branch rate is drawn independently from a distribution. |
| **Autocorrelated clock** | Rates evolve along the tree, with child rates tied to parent rates (for example lognormal autocorrelated). |
| **Random local clock** | Rate changes occur at a small number of sampled branches. |
| **Fixed local clock** | Different clades have different, but internally constant, rates. |

Divergence times are $t_{\text{branch}} = \text{length}_{\text{substitutions}} / \text{rate}$. Rate and time are confounded (only their product is identified from sequence data), so calibrations or other external information are required to separate them.

#### Tree Priors and Sampling

- **Fossilized birth-death (FBD) process:** treats fossils as sampled lineages along the tree rather than as fixed constraints on nodes, and lets fossil and extant data inform topology and times jointly (total-evidence dating).
- **Skyline and skygrid coalescent:** non-parametric inference of changes in effective population size over time.
- **Birth-death skyline:** time-varying rates, widely used for epidemiological inference (for example reproduction number estimates).

#### Species-Tree Inference

The **multispecies coalescent (MSC)** models gene trees as evolving within a species tree, accounting for incomplete lineage sorting. Bayesian implementations (for example `*BEAST` and StarBEAST2 in BEAST 2, and BPP) co-estimate gene trees and species trees. This is more computationally demanding than concatenation, and scalability limits the number of loci and taxa that can be analyzed.

### Workflow of a Bayesian Analysis

```mermaid
flowchart TD
    A["Prepare alignment and check quality"] --> B["Select substitution models and partitions"]
    B --> C["Choose clock model and tree prior"]
    C --> D["Specify priors and calibrations"]
    D --> E["Run MCMC from the prior only (sanity check)"]
    E --> F["Run MCMC with data: multiple independent runs"]
    F --> G["Diagnose convergence: ESS, trace plots, ASDSF"]
    G --> H{"Converged and well mixed?"}
    H -- "No" --> I["Adjust moves, increase chain length, reconsider model"]
    I --> F
    H -- "Yes" --> J["Discard burn-in"]
    J --> K["Summarize: consensus tree, MCC tree, parameter estimates"]
    K --> L["Compare posterior with prior"]
    L --> M["Report posterior probabilities and credible intervals"]
```

### Convergence and Diagnostics

An MCMC sample is useful only if the chain has converged to the stationary distribution and has adequately explored it. Diagnostics can detect many failures but cannot prove convergence.

#### Burn-In

The initial portion of the chain, before it reaches the high-probability region, is discarded as **burn-in**. A typical practice is to discard the first 10% to 25% of samples, then verify by inspecting trace plots (this fraction is a convention, not a rule).

#### Effective Sample Size (ESS)

For a parameter with $N$ post-burn-in samples and autocorrelation $\rho_k$ at lag $k$:

$$\text{ESS} = \frac{N}{1 + 2\sum_{k=1}^{\infty} \rho_k}$$

ESS estimates the number of independent samples equivalent to the autocorrelated sample. A commonly cited minimum is ESS $\geq 200$ for every parameter (Tracer's convention), with larger values desirable for tail quantities such as 95% credible intervals.

#### Convergence Across Runs

- **Multiple independent runs** started from different random states should give consistent results.
- **Average Standard Deviation of Split Frequencies (ASDSF):** in MrBayes, compares clade frequencies between runs. Values below about 0.01 are often cited as good, and values above 0.05 indicate poor convergence (rules of thumb).
- **Potential Scale Reduction Factor (PSRF, Gelman-Rubin statistic):** compares within-run and between-run variance, with values close to 1.0 indicating agreement.
- **Cumulative split frequency plots** and **split-frequency scatterplots** (for example in AWTY or RWTY) show whether clade probabilities have stabilized.

#### Visual Checks

- **Trace plots:** a converged parameter looks like a stationary "hairy caterpillar" with no trend.
- **Marginal posterior histograms:** should be smooth and consistent across runs.
- **Autocorrelation plots:** slow decay indicates poor mixing.

#### Common Convergence Problems

| Symptom | Possible cause | Response |
| --- | --- | --- |
| Low ESS for tree length | Branch-length prior poorly suited, or extreme parameter correlation | Change prior, add or tune moves |
| High ASDSF | Chains stuck in different tree islands | More heated chains, longer runs |
| Trace shows persistent trend | Burn-in not finished | Longer run |
| Low swap acceptance | Heating too high | Reduce temperature increment |
| Posterior bounded by prior limit | Prior too narrow or truncated | Widen prior, check calibrations |

### Summarizing the Posterior

#### Posterior Tree Summaries

| Summary | Description |
| --- | --- |
| **Majority-rule consensus** | Includes clades with posterior probability above 0.5, and shows compatible lower-probability clades if the "all compatible" option is chosen. Branch lengths are averaged. |
| **Maximum a posteriori (MAP) tree** | Topology sampled most frequently. In large analyses, the MAP topology may appear only once or a few times. |
| **Maximum clade credibility (MCC) tree** | The sampled tree that maximizes the product of its clade posterior probabilities, widely used for time trees. |
| **Credible set of trees** | The smallest set of topologies whose cumulative posterior probability reaches, for example, 95%. |

Consensus trees may not match any sampled tree. Mean branch lengths in a consensus tree can be misleading when a clade is present in only part of the samples, so annotated time-tree summaries in BEAST report node heights conditional on the clade's presence.

#### Credible Intervals

- **Equal-tailed interval:** the 2.5th to 97.5th percentile.
- **Highest posterior density (HPD) interval:** the shortest interval containing 95% of the posterior mass.

A 95% credible interval states that, given the model, priors, and data, the parameter lies in the interval with 95% posterior probability. This differs from the frequentist confidence interval.

### Interpreting Posterior Probabilities

- A **posterior clade probability** is the probability that the clade is correct, conditional on the model, the priors, and the data. It is only as reliable as those assumptions.
- Posterior probabilities are often higher than bootstrap values for the same clade. Several studies have reported overconfidence in Bayesian posterior probabilities, particularly under model misspecification or with the star-tree paradox and polytomies. The reasons and the size of the effect are debated, so values should be interpreted with caution.
- **Star-tree paradox:** when the true tree is a polytomy (unresolved), a Bayesian analysis may assign high posterior to arbitrary resolutions. Priors that place positive mass on polytomies, or on collapsed branches, can alleviate this.
- High posterior support does not guarantee accuracy if the model is misspecified: systematic error (for example long-branch attraction) can be strongly supported.
- Common qualitative thresholds (for example 0.95) are conventions without a formal justification.

### Model Comparison

#### Bayes Factors

For two models $M_1$ and $M_0$, the **Bayes factor** is the ratio of marginal likelihoods:

$$B_{10} = \frac{P(D \mid M_1)}{P(D \mid M_0)}$$

Interpretation is often done on the log scale, $2\ln B_{10}$ (Kass and Raftery): values of 0 to 2 are "not worth more than a bare mention", 2 to 6 "positive", 6 to 10 "strong", and above 10 "very strong". These categories are conventions.

#### Estimating Marginal Likelihoods

| Method | Notes |
| --- | --- |
| **Harmonic mean estimator** | Easy, from MCMC output, but known to be unreliable (can have infinite variance), and is generally discouraged. |
| **Path sampling (thermodynamic integration)** | Runs a series of chains along a path from prior to posterior, and integrates. |
| **Stepping-stone sampling** | Similar to path sampling with often better accuracy. |
| **Generalized stepping-stone** | Uses a working reference distribution for improved efficiency. |
| **Nested sampling** | Alternative method implemented in some BEAST 2 packages. |

These estimators are computationally costly, because each requires many additional MCMC runs, and results should be replicated.

#### Other Approaches

- **Reversible-jump MCMC** over models (for example model averaging in substitution-model space).
- **Posterior predictive simulation:** simulate datasets from the posterior and compare summary statistics with the observed data, which tests absolute model adequacy rather than relative fit.
- **Information criteria (for example DIC, WAIC, LOO):** cheaper alternatives, with limited use and debated validity for phylogenetic models. [Inference] Performance for tree models is less well-characterized than in standard regression settings.

### Worked Example: A Tiny Posterior Calculation

Consider three taxa with a single site observation (A = `A`, B = `A`, C = `C`) under JC69 with a fixed branch length structure, and the three possible rooted topologies. Suppose a uniform prior $P(\tau_i) = 1/3$ and the site likelihoods for the three topologies, conditional on fixed illustrative branch lengths, are:

| Topology | Likelihood $P(D \mid \tau_i)$ |
| --- | --- |
| $((A,B),C)$ | 0.0172 |
| $((A,C),B)$ | 0.0110 |
| $((B,C),A)$ | 0.0110 |

The posterior of each topology is:

$$P(\tau_i \mid D) = \frac{P(D \mid \tau_i)\,\tfrac{1}{3}}{\sum_j P(D \mid \tau_j)\,\tfrac{1}{3}} = \frac{P(D \mid \tau_i)}{0.0392}$$

- $P(((A,B),C) \mid D) = 0.0172 / 0.0392 \approx 0.439$
- $P(((A,C),B) \mid D) = 0.0110 / 0.0392 \approx 0.281$
- $P(((B,C),A) \mid D) = 0.0110 / 0.0392 \approx 0.281$

With one site, the data only modestly favor the first topology. With a uniform prior over topologies and equal branch lengths, the posterior is proportional to the likelihood. The likelihood values here are illustrative, not derived from a particular branch-length configuration. With many sites, the posterior would concentrate on the best-supported topology if the data are informative.

### Implementation Examples

#### Pure Python: A Minimal Metropolis-Hastings Sampler

This example estimates a single JC69 branch length $t$ between two sequences (the likelihood has a closed form) with an exponential prior. It illustrates MCMC mechanics rather than full phylogenetic inference.

```python
import math
import random

def jc_log_likelihood(t, n_sites, n_diff):
    e = math.exp(-4.0 * t / 3.0)
    p_same = 0.25 + 0.75 * e
    p_diff = 0.25 - 0.25 * e
    # each site contributes pi * P(same or diff); pi = 0.25 cancels as a constant
    return (n_sites - n_diff) * math.log(0.25 * p_same) \
         + n_diff * math.log(0.25 * p_diff / 1.0 * 1.0)

def log_prior(t, mean=0.1):
    if t <= 0:
        return float("-inf")
    return -math.log(mean) - t / mean   # Exponential(mean)

def mcmc(n_sites, n_diff, n_iter=50000, step=0.05, seed=1):
    random.seed(seed)
    t = 0.1
    cur = jc_log_likelihood(t, n_sites, n_diff) + log_prior(t)
    samples, accepted = [], 0
    for _ in range(n_iter):
        t_new = t + random.uniform(-step, step)    # symmetric sliding window
        if t_new > 0:
            new = jc_log_likelihood(t_new, n_sites, n_diff) + log_prior(t_new)
            if math.log(random.random()) < new - cur:
                t, cur = t_new, new
                accepted += 1
        samples.append(t)
    return samples, accepted / n_iter

samples, acc = mcmc(n_sites=500, n_diff=75)
burn = samples[len(samples) // 5:]
mean_t = sum(burn) / len(burn)
srt = sorted(burn)
lo, hi = srt[int(0.025 * len(srt))], srt[int(0.975 * len(srt))]
print(f"acceptance = {acc:.2f}")
print(f"posterior mean t = {mean_t:.4f}, 95% interval = ({lo:.4f}, {hi:.4f})")
```

For $n = 500$ sites with 75 differences ($p = 0.15$), the corrected distance is about 0.167 (the ML estimate for $t$ under JC69 with equal frequencies). The posterior mean will be close to that value, shifted slightly by the exponential prior, with exact numbers depending on the random seed. Because the proposal is symmetric, the Hastings ratio equals 1 and does not appear in the acceptance test.

#### Computing ESS in Python

```python
def effective_sample_size(x):
    n = len(x)
    mean = sum(x) / n
    var = sum((v - mean) ** 2 for v in x) / n
    if var == 0:
        return float(n)
    s = 0.0
    for lag in range(1, n // 2):
        cov = sum((x[i] - mean) * (x[i + lag] - mean) for i in range(n - lag)) / n
        rho = cov / var
        if rho <= 0:          # truncate at first non-positive autocorrelation
            break
        s += rho
    return n / (1.0 + 2.0 * s)

print(f"ESS = {effective_sample_size(burn[::5]):.1f}")
```

This is a simple truncated-autocorrelation estimator for illustration. Dedicated tools (Tracer, the R package `coda`, or `ArviZ`) use more robust estimators, and it is O(n²) in this form.

#### MrBayes



```
begin mrbayes;
    set autoclose=yes nowarn=yes;
    execute alignment.nex;

    lset nst=6 rates=invgamma;               [GTR + I + Gamma]
    prset statefreqpr=dirichlet(1,1,1,1);
    prset brlenspr=unconstrained:exp(10.0);   [exponential prior, mean 0.1]

    mcmc ngen=5000000 samplefreq=1000 printfreq=10000
         nruns=2 nchains=4 temp=0.1 burninfrac=0.25
         diagnfreq=5000 stoprule=yes stopval=0.01;

    sump;
    sumt;
end;
```

Option names, defaults, and syntax may vary by MrBayes version, so consult the program's manual.

#### BEAST 2 Workflow

1. Create an XML file with **BEAUti** (import the alignment, choose partitions, site models such as HKY+G or bModelTest, clock model, tree prior, calibrations, and MCMC chain length).
2. Run BEAST 2:

```bash
beast -threads 4 -seed 12345 analysis.xml
```

3. Inspect logs in **Tracer** (confirm ESS $\geq$ 200 and examine traces).
4. Summarize trees with **TreeAnnotator**:

```bash
treeannotator -burnin 10 -heights median analysis.trees mcc.tree
```

5. Visualize the MCC tree in **FigTree** or an R package such as `ggtree`.

Package names and options vary by BEAST 2 version.

#### RevBayes Sketch



```
# Alignment and basic setup
data <- readDiscreteCharacterData("alignment.nex")
n_taxa <- data.ntaxa()
taxa <- data.taxa()
moves = VectorMoves()

# Substitution model: GTR + Gamma
er_prior <- v(1,1,1,1,1,1)
pi_prior <- v(1,1,1,1)
er ~ dnDirichlet(er_prior);  moves.append(mvSimplexMove(er, weight=3))
pi ~ dnDirichlet(pi_prior);  moves.append(mvSimplexMove(pi, weight=2))
Q := fnGTR(er, pi)

alpha ~ dnExponential(1.0);  moves.append(mvScale(alpha, weight=2))
sr := fnDiscretizeGamma(alpha, alpha, 4)

# Tree and branch lengths
topology ~ dnUniformTopology(taxa)
moves.append(mvNNI(topology, weight=n_taxa))
moves.append(mvSPR(topology, weight=n_taxa/10))
for (i in 1:(2*n_taxa-3)) {
    br_lens[i] ~ dnExponential(10.0)
    moves.append(mvScale(br_lens[i]))
}
phylogeny := treeAssembly(topology, br_lens)

# Likelihood
seq ~ dnPhyloCTMC(tree=phylogeny, Q=Q, siteRates=sr, type="DNA")
seq.clamp(data)

# MCMC
mymodel = model(phylogeny)
monitors = VectorMonitors()
monitors.append(mnModel(filename="output/run.log", printgen=10))
monitors.append(mnFile(filename="output/run.trees", printgen=10, phylogeny))
mymcmc = mcmc(mymodel, monitors, moves, nruns=2)
mymcmc.burnin(generations=10000, tuningInterval=200)
mymcmc.run(generations=200000)
```

This is a condensed illustration. RevBayes syntax evolves between releases, so consult the current tutorials. In particular, the number of branches for an unrooted binary tree is $2n-3$.

#### PhyloBayes

```bash
# CAT-GTR + Gamma on an amino acid alignment, two chains
pb -d alignment.phy -cat -gtr -dgam 4 chain1
pb -d alignment.phy -cat -gtr -dgam 4 chain2

# Compare chains and build a consensus
bpcomp -x 1000 10 chain1 chain2
tracecomp -x 1000 chain1 chain2
```

Flag names vary by version. Also, convergence of CAT-based analyses on large datasets can be slow and should be verified with `bpcomp` and `tracecomp` statistics.

#### R: Summarizing and Diagnosing Output

```r
library(coda)
library(ape)

# Parameter log from BEAST or MrBayes (tab-delimited)
log <- read.table("analysis.log", header = TRUE, skip = 3)
mcmc_obj <- as.mcmc(log[-(1:round(0.1 * nrow(log))), c("posterior", "likelihood", "TreeHeight")])

effectiveSize(mcmc_obj)               # ESS
HPDinterval(mcmc_obj, prob = 0.95)    # HPD intervals

# Read posterior trees and compute a consensus
trees <- read.nexus("analysis.trees")
trees <- trees[-(1:round(0.1 * length(trees)))]
cons <- consensus(trees, p = 0.5)     # majority-rule
prop.clades(cons, trees) / length(trees)   # posterior clade probabilities
```

Column names in the log file depend on the software and the model.

### Bayesian versus Maximum Likelihood and Other Methods

| Aspect | Bayesian Inference | Maximum Likelihood | Maximum Parsimony | Distance Methods |
| --- | --- | --- | --- | --- |
| Output | Posterior distribution | Point estimate | Minimum-length tree(s) | Single tree from matrix |
| Uses priors | Yes | No | No | No |
| Support measure | Posterior probability | Bootstrap, aLRT, UFBoot | Bootstrap, jackknife, Bremer | Bootstrap |
| Handles uncertainty in nuisance parameters | Integrates over them | Maximizes over them | Not applicable | Not applicable |
| Complex models (relaxed clocks, MSC, FBD) | Natural framework | More limited | Not applicable | Limited |
| Computational cost | Highest | High | Moderate | Low |
| Main risks | Prior sensitivity, non-convergence, overconfident support | Local optima, model misspecification | Long-branch attraction | Distance model dependence |

ML maximizes the likelihood over nuisance parameters, whereas Bayesian inference **integrates** over them, which can matter when parameter estimates are uncertain.

### Applications in Biology

- **Divergence time estimation:** dating the origin of clades with fossil calibrations and relaxed clocks.
- **Total-evidence dating:** combining molecular data, morphology, and fossils with the fossilized birth-death process.
- **Species delimitation and species trees:** multispecies coalescent analyses (for example BPP, StarBEAST2).
- **Phylodynamics and epidemiology:** estimating transmission dynamics, reproduction numbers, and spatial spread of pathogens from sequence data sampled through time (for example BEAST with birth-death skyline or coalescent skyline models).
- **Phylogeography:** discrete or continuous trait models for geographic location along the tree.
- **Ancestral state reconstruction:** posterior probabilities of ancestral states that integrate over tree and parameter uncertainty.
- **Comparative analyses:** propagate phylogenetic uncertainty to analyses of trait evolution and diversification (for example, using a posterior sample of trees).
- **Deep phylogeny with site-heterogeneous models:** CAT-type mixtures for protein alignments spanning ancient divergences.
- **Macroevolution:** diversification rate estimation with state-dependent or time-varying birth-death models.

### Best Practices

- Define the question, then choose a model adequate to it. Use model selection (for example, ModelFinder, PartitionFinder, bModelTest, or reversible-jump) and consider model adequacy tests.
- Examine **priors explicitly**: run the analysis under the prior and compare it with the posterior.
- Run **at least two independent chains** with different starting values, plus multiple heated chains if topology search is difficult.
- Report **ESS** values, convergence diagnostics, the burn-in used, chain length, and sampling frequency.
- Use **stepping-stone or path sampling** (not the harmonic mean) for Bayes factors.
- Report **posterior probabilities** with caution and consider complementing them with a bootstrap-based ML analysis.
- For dating analyses, justify each **fossil calibration** (specimen, stratigraphic age, phylogenetic placement) and report the calibration distributions used.
- Save **XML or script files, random seeds, software versions, and logs** for reproducibility.
- Sensitivity-test **key priors** (branch-length prior, tree prior, calibrations).
- Visualize traces and compare posterior samples across runs before drawing conclusions.

### Common Pitfalls

- Concluding that a clade is "correct" because its posterior probability is high, without checking model adequacy.
- Using default priors without checking their implied effects (for example, the long-tree artifact with a poorly scaled exponential prior).
- Treating ESS below 200 or ASDSF above 0.05 as acceptable.
- Using the harmonic mean estimator for model comparison.
- Running one chain and assuming convergence from a smooth-looking trace plot.
- Using secondary calibrations as if they were primary data, which can artificially tighten divergence time estimates.
- Interpreting a consensus tree's branch lengths as if every sampled tree contained those clades.
- Setting a very informative prior unintentionally (for example, tight calibrations on multiple nodes whose combined effective prior conflicts with the tree prior).
- Ignoring rate and time confounding when no calibrations are available.
- Treating posterior probabilities and bootstrap proportions as directly comparable numbers.
- Discarding too little burn-in, or thinning so aggressively that disk and analysis savings are outweighed by lost information (thinning does not improve the ESS per unit of computation, it mainly reduces storage).

**Conclusion**

Bayesian phylogenetics combines an evolutionary likelihood with explicit priors to produce a posterior distribution over trees, branch lengths, divergence times, and model parameters. MCMC makes this computation tractable and supports sophisticated models such as relaxed clocks, the fossilized birth-death process, and the multispecies coalescent. The approach gives a direct probabilistic summary of uncertainty, but its conclusions depend on the model, the priors, and convergence of the sampler. Rigorous use pairs careful prior specification, multiple independent runs, thorough diagnostics, and honest interpretation of posterior probabilities.

**Related Topics**

- Markov Chain Monte Carlo and the Metropolis-Hastings Algorithm
- Prior Specification and Prior Sensitivity Analysis
- Metropolis-Coupled MCMC
- Convergence Diagnostics: ESS, ASDSF, and PSRF
- Bayes Factors and Marginal Likelihood Estimation
- Molecular Clock Models and Divergence Time Estimation
- Fossil Calibration and the Fossilized Birth-Death Process
- Multispecies Coalescent and Species-Tree Inference
- Phylodynamics and Birth-Death Skyline Models
- Site-Heterogeneous Mixture Models (CAT)
- Posterior Predictive Model Checking
- Maximum Likelihood Phylogenetics
- Phylogeography and Discrete Trait Evolution
- Phylogenetic Comparative Methods