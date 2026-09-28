## Maximum Likelihood and Bayesian Inference


### Overview

Maximum Likelihood (ML) and Bayesian Inference (BI) are model-based, probabilistic approaches to phylogenetic reconstruction. Unlike parsimony (which minimizes character state changes) or distance methods (which summarize data as pairwise dissimilarities), both ML and BI explicitly incorporate a statistical model of sequence evolution and evaluate trees according to the probability of the observed data given that model — making them the dominant frameworks in modern molecular phylogenetics.

**Key Points**

- Both methods require an explicit substitution model describing how characters (nucleotides, amino acids, codons) change over time.
- ML seeks the single tree (and parameters) that maximizes the probability of observing the data.
- BI integrates over uncertainty in trees and parameters, producing a posterior probability distribution rather than a single point estimate.
- Both are generally more computationally intensive than parsimony or distance methods, but are statistically consistent under a correctly specified model and are not vulnerable to long-branch attraction in the same way as parsimony.

---

### Substitution Models: The Shared Foundation

Both ML and BI require a model describing the instantaneous rate of change between character states, typically represented as a rate matrix $Q$ for nucleotide data.

#### Common Nucleotide Substitution Models

| Model | Base Frequencies | Substitution Rates | Parameters |
| --- | --- | --- | --- |
| JC69 | Equal | Equal | 0 free parameters |
| K80 | Equal | Transition ≠ Transversion | 1 (κ) |
| HKY85 | Unequal | Transition ≠ Transversion | 4 (freq) + 1 (κ) |
| GTR (General Time-Reversible) | Unequal | All 6 substitution types independent | 4 (freq) + 6 rates |

The **GTR model** is the most parameter-rich time-reversible model commonly used, with the rate matrix:

$$Q =$$

\begin{pmatrix}

- & a\pi_C & b\pi_G & c\pi_T \

  a\pi_A & - & d\pi_G & e\pi_T \

  b\pi_A & d\pi_C & - & f\pi_T \

  c\pi_A & e\pi_C & f\pi_G & -

  \end{pmatrix}

  $$

where $\pi_X$ are equilibrium base frequencies and $a$–$f$ are the six exchangeability rate parameters.

#### Rate Heterogeneity Across Sites

Real sequence data commonly show variable substitution rates across sites (e.g., due to differing selective constraints). This is typically modeled with:

- **Gamma distribution (+G)**: rates drawn from a discretized gamma distribution with shape parameter $\alpha$; low $\alpha$ indicates strong rate heterogeneity (most sites slow, few very fast).
- **Proportion of invariant sites (+I)**: a fraction of sites assumed unable to vary at all.
- **Combined models (+G+I)**: both heterogeneity forms modeled simultaneously.

#### Model Selection

Because more complex models always fit the data at least as well (never worse) in raw likelihood terms, model selection procedures balance fit against complexity:

- **Likelihood Ratio Test (LRT)**: compares nested models via $2\Delta\ln L$ against a $\chi^2$ distribution.
- **Akaike Information Criterion (AIC)**: $AIC = -2\ln L + 2k$, penalizing parameter count $k$.
- **Bayesian Information Criterion (BIC)**: $BIC = -2\ln L + k\ln(n)$, penalizing complexity more heavily for large $n$.

Common software for model selection includes jModelTest, ModelTest-NG, and PartitionFinder.

---

### Maximum Likelihood (ML) Phylogenetics

#### The Likelihood Function

The likelihood of a tree $T$ with branch lengths and model parameters $\theta$, given aligned sequence data $D$, is:

$$L(T, \theta \mid D) = P(D \mid T, \theta)$$

Assuming independence across sites, the total likelihood is the product of per-site likelihoods:

$$L = \prod_{i=1}^{n} P(D_i \mid T, \theta)$$

In practice, the **log-likelihood** is used for numerical stability:

$$\ln L = \sum_{i=1}^{n} \ln P(D_i \mid T, \theta)$$

#### Felsenstein's Pruning Algorithm

The per-site likelihood is computed efficiently using a dynamic programming approach (Felsenstein 1981) that traverses the tree from tips to root, computing the conditional likelihood of subtrees:

1. At each tip, the conditional likelihood vector is set to 1 for the observed state and 0 for others.
2. At each internal node $v$ with children $L$ and $R$ and branch lengths $t_L$, $t_R$:

$$P(v = x) = \left(\sum_{y} P_{xy}(t_L) \, P(L = y)\right)\left(\sum_{z} P_{xz}(t_R) \, P(R = z)\right)$$

where $P_{xy}(t)$ is the transition probability from state $x$ to $y$ over branch length $t$, derived from the rate matrix $Q$ via $P(t) = e^{Qt}$.

3. At the root, likelihoods are summed over all possible root states, weighted by equilibrium frequencies:

$$P(D_i) = \sum_{x} \pi_x \, P(\text{root} = x)$$

**Key Points**

- This algorithm avoids the combinatorial explosion of summing over all possible ancestral state assignments explicitly.
- Must be repeated for every candidate tree topology and branch length combination during a search — the major computational bottleneck of ML.

#### Tree Search Strategies for ML

Since exhaustive evaluation of all topologies is computationally infeasible beyond small taxon sets, ML tree searches use heuristic strategies analogous to those in parsimony:

- **Hill-climbing with NNI, SPR, TBR** branch rearrangements to iteratively improve likelihood.
- **Stochastic algorithms**: many ML programs (e.g., RAxML, IQ-TREE) use randomized starting trees and stochastic hill-climbing to reduce the risk of local optima.
- **Rapid bootstrapping**: RAxML-style rapid bootstrap algorithms approximate full bootstrap analysis at reduced computational cost.

#### Assessing Node Support

- **Bootstrap resampling**: as with parsimony, characters (sites) are resampled with replacement; ML analysis is repeated per replicate; the proportion of replicates recovering a given clade is its bootstrap support value.
- **Approximate likelihood-ratio test (aLRT/SH-aLRT)**: a faster alternative to full bootstrapping, testing whether the ML branch length for an edge differs significantly from zero.
- **Ultrafast bootstrap (UFBoot)**: implemented in IQ-TREE, provides bootstrap-like support values at a fraction of the computational cost of standard bootstrapping.

```mermaid
flowchart TD
    A[Aligned Sequence Data] --> B[Select Substitution Model<br/>e.g., GTR+G+I]
    B --> C[Propose Tree Topology<br/>+ Branch Lengths]
    C --> D[Felsenstein Pruning Algorithm:<br/>Compute Per-Site Likelihood]
    D --> E[Sum Log-Likelihoods Across Sites]
    E --> F{Improve via<br/>NNI / SPR / TBR?}
    F -->|Yes| C
    F -->|No: Converged| G[Maximum Likelihood Tree]
    G --> H[Assess Support:<br/>Bootstrap, aLRT, UFBoot]
```

---

### Bayesian Inference (BI) Phylogenetics

#### Bayes' Theorem Applied to Phylogenetics

Bayesian inference treats the tree topology, branch lengths, and model parameters collectively as $\theta$, and computes their **posterior probability** given the data:

$$P(\theta \mid D) = \frac{P(D \mid \theta) \, P(\theta)}{P(D)}$$

where:

- $P(D \mid \theta)$ is the likelihood (as in ML).
- $P(\theta)$ is the **prior probability distribution** over trees and parameters, reflecting beliefs before observing the data.
- $P(D)$ is the marginal likelihood (a normalizing constant, integrated over all possible $\theta$).
- $P(\theta \mid D)$ is the posterior distribution — the primary output of interest.

#### Priors

- **Uninformative/flat priors**: used when no strong prior belief exists (e.g., uniform prior on topology).
- **Informative priors**: incorporate external knowledge (e.g., fossil calibration priors on node ages in divergence-time estimation).
- Priors are placed on branch lengths, substitution model parameters (base frequencies, rate parameters, $\alpha$ shape parameter), and tree topology itself.

[Inference] The influence of the prior relative to the likelihood diminishes as more data are added, but for parameters that are weakly informed by the data (e.g., some clock or calibration parameters), prior choice can noticeably affect posterior estimates; sensitivity analysis with alternative priors is often advisable in such cases.

#### Markov Chain Monte Carlo (MCMC)

Because the posterior distribution cannot be computed analytically for realistic phylogenetic models (the marginal likelihood $P(D)$ requires integrating over an intractably large space of trees and parameters), Bayesian phylogenetics relies on MCMC sampling to approximate the posterior.

**Metropolis-Hastings algorithm** (the standard MCMC approach used):

1. Start with an initial tree and parameter set $\theta_0$.
2. Propose a new state $\theta'$ (e.g., a branch-length perturbation, a topology rearrangement, or a parameter change) via a proposal distribution.
3. Compute the acceptance ratio:

$$r = \min\left(1, \frac{P(D \mid \theta')P(\theta')}{P(D \mid \theta)P(\theta)} \times \frac{q(\theta \mid \theta')}{q(\theta' \mid \theta)}\right)$$

where $q$ is the proposal density (the Hastings ratio correction term accounts for asymmetric proposals).

4. Accept $\theta'$ with probability $r$; otherwise remain at $\theta$.
5. Repeat for many iterations (often millions), recording sampled states after an initial **burn-in** period is discarded.

**Metropolis-Coupled MCMC (MC³)**: runs multiple parallel chains at different "temperatures" (some chains are flattened to more easily traverse low-probability regions), periodically swapping states between chains to improve mixing and avoid entrapment in local posterior peaks — implemented in tools such as MrBayes.

#### Assessing MCMC Convergence

- **Trace plots**: visual inspection of parameter/likelihood values over generations to check for stationarity.
- **Effective Sample Size (ESS)**: estimates the number of effectively independent samples after accounting for autocorrelation; ESS values below ~200 are generally considered inadequate.
- **Potential Scale Reduction Factor (PSRF)**: compares between-chain and within-chain variance across independent runs (values close to 1.0 indicate convergence).
- **Standard deviation of split frequencies**: used in MrBayes specifically to compare topological sampling between independent runs; values approaching zero indicate convergence on similar tree distributions.

#### Output: The Posterior Distribution

Rather than a single tree, Bayesian analysis produces a **sample of trees** from the posterior, typically summarized as:

- **Majority-rule consensus tree** with **posterior probabilities** annotated on each clade (the proportion of sampled trees containing that clade).
- **Maximum a posteriori (MAP) tree**: the single most frequently sampled tree/topology.

```mermaid
flowchart TD
    A[Aligned Sequence Data] --> B[Specify Model + Priors]
    B --> C[Initialize MCMC Chain]
    C --> D[Propose New Tree/Parameters]
    D --> E[Compute Acceptance Ratio<br/>Metropolis-Hastings]
    E -->|Accept| F[Update Current State]
    E -->|Reject| C
    F --> G{Converged?<br/>ESS, PSRF, Trace Plots}
    G -->|No| D
    G -->|Yes| H[Discard Burn-in]
    H --> I[Summarize Posterior:<br/>Consensus Tree + Clade Probabilities]
```

---

### ML vs. Bayesian: Key Conceptual Differences

| Feature | Maximum Likelihood | Bayesian Inference |
| --- | --- | --- |
| Output | Single optimal tree (point estimate) | Posterior distribution of trees |
| Incorporates prior belief | No | Yes (explicit priors required) |
| Node support measure | Bootstrap proportion (frequentist) | Posterior probability (direct probability of clade given data + prior) |
| Computational approach | Optimization (hill-climbing) | Stochastic sampling (MCMC) |
| Computational cost | High | Very high (often higher than ML for comparable model complexity) |
| Interpretation of support values | Proportion of resampled datasets supporting a clade | Probability that the clade is correct, given the model and priors |

[Inference] Bayesian posterior probabilities and ML bootstrap support values are not directly equivalent measures and are sometimes found to disagree numerically on the same dataset (posterior probabilities have in some studies been reported as higher than corresponding bootstrap values for the same clades); interpretation should take into account the differing statistical assumptions underlying each measure, and this remains an area of methodological discussion rather than settled consensus applicable to every dataset.

---

### Worked Example: Likelihood Calculation (Conceptual)

For a single site with observed states {A: T, B: C, C: C, D: T} on a fixed tree topology ((A,B),(C,D)) with branch lengths $t_1, t_2, t_3, t_4$ under the JC69 model:

**Example**

1. Assign conditional likelihood vectors at tips (1 for observed base, 0 elsewhere).
2. Compute transition probabilities $P_{xy}(t)$ for each branch using the JC69 formula:

$$P_{xy}(t) = \frac{1}{4} - \frac{1}{4}e^{-\frac{4}{3}\mu t} \quad (x \neq y)$$



$$P_{xx}(t) = \frac{1}{4} + \frac{3}{4}e^{-\frac{4}{3}\mu t}$$

3. Propagate likelihoods up through internal nodes using Felsenstein's pruning formula.
4. Sum over root states weighted by equilibrium frequency ($\pi_x = 0.25$ under JC69) to obtain the site likelihood.
5. Repeat across all sites and multiply (or sum log-likelihoods) to obtain the total tree likelihood.

This calculation is repeated across many candidate topologies/branch lengths (ML) or sampled proposals (Bayesian MCMC) to identify the best-supported tree(s).

---

### Common Software Implementations

- **ML**: RAxML, RAxML-NG, IQ-TREE, PhyML, GARLI
- **Bayesian**: MrBayes, BEAST/BEAST2 (particularly for divergence time estimation with molecular clocks), RevBayes (flexible probabilistic graphical model framework)
- **Model selection**: jModelTest, ModelTest-NG, PartitionFinder

[Unverified] Specific performance benchmarks, current version capabilities, and default settings for these programs should be checked against official documentation, as software is updated frequently and default behaviors may change between versions.

---

### Strengths and Limitations

**Key Points**

Strengths:

- Explicit statistical model allows formal hypothesis testing (e.g., comparing alternative topologies via likelihood ratio tests, Bayes factors).
- Both methods are generally statistically consistent when the model is correctly specified, and are less susceptible to long-branch attraction than parsimony.
- Bayesian framework naturally incorporates uncertainty in trees, branch lengths, and parameters into a single coherent probabilistic output.
- Extensible to complex evolutionary scenarios: relaxed molecular clocks, partitioned models (different genes/codon positions evolving under different models), species-tree/gene-tree coalescent models, and divergence time estimation with fossil calibration.

Limitations:

- Computationally intensive, particularly for large taxon sets or complex partitioned models; Bayesian MCMC in particular can require very long run times to achieve convergence.
- Results are sensitive to correct model specification; a poorly fitting substitution model can bias tree estimation in both frameworks.
- Bayesian inference requires specification of priors, introducing an additional (sometimes subjective) modeling decision, though the impact diminishes with larger datasets.
- MCMC convergence diagnostics are necessary but do not provide an absolute guarantee that the chain has adequately sampled the true posterior, particularly in multimodal posterior landscapes (e.g., competing well-supported topologies).

---

### Applications in Systematics

- Standard framework for molecular phylogenetics using DNA/protein/codon data across nearly all modern systematic studies.
- Divergence time estimation (molecular dating) using relaxed-clock Bayesian methods calibrated with fossil or biogeographic evidence.
- Species tree estimation from multiple gene trees under the multispecies coalescent (e.g., *BEAST, ASTRAL combined with ML gene trees).
- Formal statistical testing of competing phylogenetic hypotheses (e.g., Shimodaira-Hasegawa test, approximately unbiased test, Bayes factor comparison).
- Phylogenomic analyses integrating hundreds to thousands of loci with partitioned or mixture models.

---

**Related Topics**

- Substitution model selection and rate heterogeneity (Gamma, invariant sites)
- Felsenstein's pruning algorithm in detail
- Markov Chain Monte Carlo theory and convergence diagnostics
- Molecular clock models and relaxed-clock divergence dating
- Multispecies coalescent and species tree estimation
- Bayes factors and marginal likelihood estimation
- Partitioned and mixture models in phylogenomics
- Long-branch attraction and statistical consistency of tree-building methods