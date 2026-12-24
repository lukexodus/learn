## Introduction to Bayesian Reasoning


### Overview

Bayesian reasoning is a framework for updating beliefs about unknown quantities (parameters, hypotheses, models) in light of observed data, using probability to represent degrees of belief rather than only long-run frequencies. In contrast to the frequentist paradigm — which treats parameters as fixed unknowns and probability as long-run frequency of repeatable events — Bayesian inference treats parameters as random variables with probability distributions that are updated as evidence accumulates. This framework underlies many modern tools in biology, including phylogenetics (Bayesian tree inference), genomics (empirical Bayes shrinkage in RNA-seq), diagnostic test interpretation, and clinical trial design.

### Bayes' Theorem

The foundational equation:

$$P(H \mid D) = \frac{P(D \mid H) \, P(H)}{P(D)}$$

| Term | Name | Meaning |
| --- | --- | --- |
| $P(H)$ | Prior | Belief about hypothesis $H$ before observing data |
| $P(D \mid H)$ | Likelihood | Probability of observing data $D$ if $H$ is true |
| $P(D)$ | Marginal likelihood (evidence) | Total probability of the data, averaged over all hypotheses |
| $P(H \mid D)$ | Posterior | Updated belief about $H$ after observing data |

The marginal likelihood is computed by summing (discrete) or integrating (continuous) over all possible hypotheses:

$$P(D) = \sum_i P(D \mid H_i)P(H_i) \quad \text{or} \quad P(D) = \int P(D \mid \theta)P(\theta)\,d\theta$$

Since $P(D)$ is a normalizing constant with respect to $H$, Bayes' theorem is often written in proportional form:

$$P(H \mid D) \propto P(D \mid H)\, P(H)$$

i.e., **Posterior $\propto$ Likelihood $\times$ Prior**.

### Worked Example: Diagnostic Testing

A classic biological application — interpreting a positive test result for a rare disease.



```
Disease prevalence (prior):     P(Disease) = 0.001  (1 in 1,000)
Test sensitivity:                P(Positive | Disease) = 0.99
Test specificity:                P(Negative | No Disease) = 0.95
                                  => P(Positive | No Disease) = 0.05 (false positive rate)

Step 1: Compute P(Positive) via law of total probability
P(Positive) = P(Pos|Disease)*P(Disease) + P(Pos|No Disease)*P(No Disease)
            = (0.99)(0.001) + (0.05)(0.999)
            = 0.00099 + 0.04995
            = 0.05094

Step 2: Apply Bayes' theorem
P(Disease | Positive) = (0.99 * 0.001) / 0.05094
                       = 0.00099 / 0.05094
                       ≈ 0.0194  (about 1.9%)
```

Despite a 99% sensitive, 95% specific test, a positive result implies only a ~1.9% probability of actually having the disease, because the disease is rare. This counterintuitive result — driven by the low prior — is a canonical illustration of why prevalence must be incorporated into test interpretation, and is the statistical basis for concerns about overtesting in low-prevalence screening contexts.

### Bayesian vs. Frequentist Interpretation

| Aspect | Frequentist | Bayesian |
| --- | --- | --- |
| Parameter | Fixed, unknown constant | Random variable with a probability distribution |
| Probability | Long-run frequency of repeatable events | Degree of belief, updatable with evidence |
| Core output | p-value, confidence interval | Posterior distribution, credible interval |
| Confidence interval interpretation | 95% of such intervals, over infinite repeated sampling, would contain the true parameter | 95% credible interval: given the data and prior, there is a 95% probability the parameter lies in this interval |
| Prior information | Not formally incorporated | Explicitly incorporated via the prior distribution |
| Hypothesis comparison | p-value against a single null hypothesis | Posterior probabilities or Bayes factors comparing hypotheses directly |

[Inference] The choice between frameworks is often more a matter of methodological tradition and practical convenience within a given subfield than a settled philosophical question; many modern analyses (e.g., mixed-effects models, phylogenetics) use Bayesian methods for computational tractability regardless of any deeper allegiance to Bayesian epistemology.

### Components in Detail

#### Prior Distribution

Encodes existing knowledge or assumptions before seeing the current data.

- **Informative prior**: incorporates substantial existing knowledge (e.g., prior clinical trial results, known biological ranges).
- **Weakly informative prior**: provides mild regularization without strongly constraining the posterior.
- **Uninformative (flat/diffuse) prior**: intended to have minimal influence on the posterior, letting the data dominate; e.g., a uniform distribution over a wide range.
- **Conjugate prior**: a prior chosen such that the resulting posterior belongs to the same distributional family, permitting closed-form updates (see below).

#### Likelihood

Determined by the assumed data-generating process (e.g., binomial for count-of-successes data, Poisson for count data such as sequencing reads, normal for continuous measurements). Identical to the likelihood used in frequentist maximum likelihood estimation — Bayesian and frequentist approaches share the same likelihood function but differ in what is done with it.

#### Posterior Distribution

The complete output of Bayesian inference — a full probability distribution over the parameter, not a single point estimate. Common posterior summaries:

- **Posterior mean** or **posterior median**: point estimates analogous to frequentist point estimates.
- **Maximum a posteriori (MAP)**: the mode of the posterior, analogous to the MLE but incorporating the prior.
- **Credible interval**: an interval containing a specified probability mass of the posterior (e.g., 95% credible interval).

### Conjugate Prior Example: Beta-Binomial Model

Widely used for estimating a proportion (e.g., mutation rate, allele frequency, treatment response rate) from binary/count data.

**Setup**: Prior $\theta \sim \text{Beta}(\alpha, \beta)$; data are $k$ successes in $n$ trials, modeled as Binomial($n, \theta$).

**Posterior update** (conjugacy gives a closed-form result):

$$\theta \mid \text{data} \sim \text{Beta}(\alpha + k, \, \beta + n - k)$$

**Example**



```
Research question: What is the mutation rate at a specific locus?

Prior belief: Beta(2, 8)   [prior mean = 2/(2+8) = 0.20, weakly favoring low rates]
Observed data: 15 mutations in 50 sequenced samples (k=15, n=50)

Posterior: Beta(2+15, 8+50-15) = Beta(17, 43)

Posterior mean = 17 / (17+43) = 17/60 ≈ 0.283
Compare to:
  Prior mean (no data)        = 0.20
  MLE / frequentist estimate  = 15/50 = 0.30

The posterior mean (0.283) lies between the prior (0.20) and the
data-only MLE (0.30), reflecting a blend weighted by the relative
"strength" of the prior (10 pseudo-observations) vs. the data (50 observations).
```

As sample size $n \to \infty$, the posterior mean converges to the MLE regardless of the prior — the data eventually overwhelm the prior's influence. This is a general property of Bayesian updating: with enough data, the choice of a reasonable (non-degenerate) prior matters less and less.

### Sequential Updating

A defining feature of Bayesian reasoning is that the posterior after one dataset can serve as the prior for the next, enabling natural incorporation of data collected over time — well suited to iterative experimental designs common in biology.

```mermaid
flowchart LR
    A[Prior belief] --> B[Observe Data Batch 1]
    B --> C[Posterior 1]
    C --> D[Posterior 1 becomes new Prior]
    D --> E[Observe Data Batch 2]
    E --> F[Posterior 2]
    F --> G[...]
```

**Example**



```
Day 1: Prior Beta(2,8); observe 5/10 successes -> Posterior Beta(7,13)
Day 2: Use Beta(7,13) as new prior; observe 8/10 successes -> Posterior Beta(15,15)
Day 3: Use Beta(15,15) as new prior; observe 3/10 successes -> Posterior Beta(18,22)

Final posterior mean = 18/40 = 0.45
Equivalent to a single pooled update: Beta(2 + 16, 8 + 14) = Beta(18,22) -- identical result
```

This equivalence — sequential updating and pooled (batch) updating yield the same final posterior — is a mathematical property of Bayes' theorem, not an approximation, provided the data are conditionally independent given $\theta$.

### Bayes Factors

Used to compare the relative evidential support for two competing hypotheses or models, replacing the p-value-based null hypothesis significance testing framework.

$$BF_{10} = \frac{P(D \mid H_1)}{P(D \mid H_0)}$$

| $BF_{10}$ | Interpretation (Jeffreys' scale, approximate) |
| --- | --- |
| 1–3 | Barely worth mentioning |
| 3–10 | Substantial evidence for $H_1$ |
| 10–30 | Strong evidence for $H_1$ |
| 30–100 | Very strong evidence for $H_1$ |
| $>100$ | Decisive evidence for $H_1$ |

Unlike a p-value, a Bayes factor can provide evidence *in favor of* the null hypothesis (values $< 1$ favor $H_0$), which classical significance testing cannot directly express (a non-significant p-value indicates failure to reject $H_0$, not evidence for it).

### Applications in Biology

| Domain | Application |
| --- | --- |
| Phylogenetics | Bayesian tree inference (e.g., MrBayes, BEAST) uses MCMC to sample the posterior distribution over tree topologies and branch lengths given sequence data |
| Genomics | Empirical Bayes shrinkage of variance estimates in RNA-seq (limma, DESeq2, edgeR) borrows information across genes, effectively using other genes' data as an informative prior on any single gene's variance |
| Genetics | Bayesian estimation of allele frequencies, linkage disequilibrium, and population structure (e.g., STRUCTURE software) |
| Diagnostics/Epidemiology | Updating disease probability given sequential test results; Bayesian meta-analysis pooling evidence across studies |
| Clinical trials | Bayesian adaptive trial designs that update treatment-effect posteriors during the trial and can adjust randomization or stop early for efficacy/futility |
| Ecology | Bayesian hierarchical models for population dynamics, capture-recapture, and species distribution modeling with sparse data |

### Markov Chain Monte Carlo (MCMC)

For most realistic biological models, the posterior distribution has no closed form (no conjugate prior exists, or the model has many parameters), and $P(D)$ cannot be computed analytically. MCMC methods draw samples from the posterior without requiring the normalizing constant.

**Key Points**

- **Metropolis-Hastings algorithm**: proposes a new parameter value, accepts or rejects it probabilistically based on the ratio of posterior densities.
- **Gibbs sampling**: a special case that samples each parameter conditional on the current values of all others.
- **Convergence diagnostics**: trace plots, the Gelman-Rubin statistic ($\hat{R}$), and effective sample size are used to assess whether the chain has adequately sampled the posterior.
- **Burn-in**: initial samples discarded because the chain has not yet reached its stationary distribution.

```mermaid
flowchart TD
    A[Initialize parameter value] --> B[Propose new value from proposal distribution]
    B --> C{Compute acceptance ratio r = posterior_new / posterior_current}
    C --> D{Accept with probability min 1,r}
    D -->|Accepted| E[Move to new value]
    D -->|Rejected| F[Stay at current value]
    E --> G[Record sample]
    F --> G
    G --> H{Converged / enough samples?}
    H -->|No| B
    H -->|Yes| I[Discard burn-in, use remaining samples as posterior]
```

### Credible Interval vs. Confidence Interval (Visualized)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Posterior Distribution and 95% Credible Interval (svg_diagram)</text>
<line x1="60" y1="260" x2="640" y2="260" stroke="black" stroke-width="2" />
<text x="350" y="290" text-anchor="middle" font-size="13">Parameter value (theta)</text>
<path d="M 60 260 C 150 260, 200 100, 300 90 C 400 100, 450 260, 640 260" fill="none" stroke="#2563eb" stroke-width="3" />
<path d="M 190 260 C 220 180, 260 100, 300 92 C 340 100, 380 170, 415 260 Z" fill="#93c5fd" opacity="0.6" />
<line x1="190" y1="260" x2="190" y2="200" stroke="#1d4ed8" stroke-dasharray="4,3" />
<line x1="415" y1="260" x2="415" y2="200" stroke="#1d4ed8" stroke-dasharray="4,3" />
<text x="300" y="230" text-anchor="middle" font-size="12" fill="#1e3a8a">95% Credible Interval</text>
<text x="300" y="150" text-anchor="middle" font-size="12">Posterior Density</text>
<line x1="300" y1="90" x2="300" y2="260" stroke="#dc2626" stroke-dasharray="2,2" />
<text x="300" y="70" text-anchor="middle" font-size="11" fill="#dc2626">Posterior mode (MAP)</text>
</svg>

The shaded region represents the interval containing 95% of the posterior probability mass — directly interpretable as "there is a 95% probability the true parameter lies in this range, given the model and data," unlike the more convoluted long-run repeated-sampling interpretation of a frequentist confidence interval.

### Sensitivity to Prior Choice

A central practical consideration in applied Bayesian analysis is evaluating how much the posterior depends on the choice of prior.

**Key Points**

- With large sample sizes, the likelihood typically dominates and reasonable priors converge to similar posteriors.
- With small sample sizes (common in early-stage biological experiments, rare disease studies, or pilot data), the prior can substantially influence conclusions, making prior justification and transparency important.
- **Sensitivity analysis**: re-running the analysis under several plausible priors (e.g., uninformative, weakly informative, and an informative prior from prior literature) to assess robustness of conclusions.
- Critics of Bayesian methods often cite prior subjectivity as a weakness; proponents note that frequentist methods make implicit assumptions (e.g., about the null hypothesis, test construction) that are similarly value-laden but less explicit.

### Common Software Tools

| Tool | Use Case |
| --- | --- |
| Stan / `rstan`, `PyStan`, `cmdstanpy` | General-purpose Bayesian modeling via Hamiltonian Monte Carlo |
| JAGS / `rjags` | General-purpose Bayesian modeling via Gibbs sampling |
| PyMC | Python probabilistic programming for Bayesian inference |
| BEAST / BEAST2 | Bayesian phylogenetics and molecular dating |
| MrBayes | Bayesian phylogenetic tree inference |
| brms | R interface to Stan for Bayesian regression models with a familiar formula syntax |
| limma / DESeq2 | Empirical Bayes shrinkage for RNA-seq differential expression (not "fully Bayesian" but Bayesian in spirit) |

**Conclusion**

Bayesian reasoning provides a coherent framework for combining prior knowledge with observed data to produce a full probability distribution over unknown parameters or hypotheses, in contrast to the point estimates and p-values of frequentist inference. Its core mechanism — Bayes' theorem — updates a prior into a posterior via the likelihood of observed data, and this posterior can itself become the prior for subsequent data, enabling natural sequential learning. While conjugate models (e.g., Beta-Binomial) permit exact closed-form solutions, most realistic biological models require simulation-based approaches such as MCMC to approximate the posterior. Bayesian methods are now deeply embedded in biological data analysis, from empirical Bayes shrinkage in genomics pipelines to full hierarchical Bayesian models in phylogenetics and ecology.

**Related Topics**

- Markov Chain Monte Carlo methods and convergence diagnostics
- Empirical Bayes methods in high-throughput genomics (limma, DESeq2, edgeR)
- Bayesian phylogenetics (BEAST, MrBayes, molecular clock dating)
- Hierarchical / multilevel Bayesian models
- Bayes factors and Bayesian model comparison
- Conjugate priors and exponential family distributions
- Bayesian adaptive clinical trial design