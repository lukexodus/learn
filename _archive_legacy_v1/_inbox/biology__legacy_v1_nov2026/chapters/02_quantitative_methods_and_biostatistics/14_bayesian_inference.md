## Bayesian Inference


### Overview

**Bayesian inference** is a framework for statistical reasoning in which probability expresses a degree of belief about unknown quantities, and data are used to update that belief. A researcher specifies a **prior distribution** for the unknown parameters, combines it with the **likelihood** (the probability model for the data), and obtains the **posterior distribution**, which summarizes everything known about the parameters after seeing the data. Unlike frequentist inference, which treats parameters as fixed and describes the long-run behavior of procedures over repeated sampling, Bayesian inference makes direct probability statements about parameters, hypotheses, and predictions.

In biology the framework is used for diagnostic testing, population genetics, phylogenetics, ecological modeling, pharmacokinetics, genomics, and any setting where prior knowledge, small samples, hierarchical structure, or propagated uncertainty matter.

**Key Points**

- **Bayes' theorem** gives the posterior as proportional to likelihood times prior: $p(\theta\mid y)\propto p(y\mid\theta)\,p(\theta)$.
- The **posterior** is a full distribution. Summaries include the posterior mean, median, mode (MAP), and **credible intervals**.
- A **95% credible interval** is an interval that contains the parameter with 95% posterior probability, given the model and prior. This differs from a frequentist confidence interval, which describes long-run coverage of a procedure.
- The **prior** encodes existing knowledge or regularization. With abundant data the posterior is dominated by the likelihood, but with sparse data the prior can matter a great deal, so **sensitivity analysis** is essential.
- **Conjugate priors** give closed-form posteriors (beta-binomial, gamma-Poisson, normal-normal). Most realistic models require **Markov chain Monte Carlo (MCMC)** or other approximations.
- MCMC output must be checked with **convergence diagnostics** ($\hat R$, effective sample size, trace plots, divergences). Posterior summaries from unconverged chains are not valid.
- **Posterior predictive checks** assess whether the fitted model can reproduce the observed data.
- **Hierarchical models** share information across groups (individuals, sites, genes) through partial pooling, which stabilizes estimates for small groups.
- **Bayes factors**, posterior model probabilities, and information criteria (WAIC, LOO-CV) are used for model comparison, with Bayes factors being strongly prior-sensitive.
- Results should be reported with the model, priors, software, sampler settings, and diagnostics so that others can reproduce them.

### Probability Foundations

#### Conditional Probability and Bayes' Theorem

For events $A$ and $B$ with $P(B)>0$:

$$P(A\mid B)=\frac{P(B\mid A)\,P(A)}{P(B)}$$

with the law of total probability giving the denominator for a partition $\{A_i\}$:

$$P(B)=\sum_iP(B\mid A_i)\,P(A_i)$$

For a parameter $\theta$ and data $y$:

$$\boxed{\,p(\theta\mid y)=\frac{p(y\mid\theta)\,p(\theta)}{p(y)}\,},\qquad p(y)=\int p(y\mid\theta)\,p(\theta)\,d\theta$$

#### The Components

| Component | Symbol | Meaning |
| --- | --- | --- |
| Prior | $p(\theta)$ | Beliefs about $\theta$ before seeing the data |
| Likelihood | $p(y\mid\theta)$ | Probability model for the data given $\theta$, viewed as a function of $\theta$ |
| Marginal likelihood (evidence) | $p(y)$ | Normalizing constant; probability of the data averaged over the prior |
| Posterior | $p(\theta\mid y)$ | Updated beliefs after observing the data |
| Posterior predictive | $p(\tilde y\mid y)$ | Distribution of new data given the observed data |

Because $p(y)$ does not depend on $\theta$, the posterior is known up to a constant: $p(\theta\mid y)\propto p(y\mid\theta)p(\theta)$. Most computational methods exploit this fact and never compute $p(y)$ directly.

#### Interpretations of Probability

| Perspective | Meaning of probability | Parameters |
| --- | --- | --- |
| Frequentist | Long-run relative frequency of events under repeated sampling | Fixed, unknown constants |
| Bayesian | Degree of belief (plausibility) conditional on information | Random variables with distributions |

The Bayesian approach does not require imagining repeated experiments, so it applies naturally to unique events (a single outbreak, one evolutionary history) as well as to repeatable experiments.

### Bayes' Theorem in Diagnostic Testing

Diagnostic problems are the clearest biological illustration, because the prior is the **prevalence**.

For a disease with prevalence $\pi$, sensitivity $Se=P(+\mid D)$, and specificity $Sp=P(-\mid\neg D)$:

$$PPV=P(D\mid+)=\frac{Se\cdot\pi}{Se\cdot\pi+(1-Sp)(1-\pi)}$$

**Example**

A screening test has sensitivity 0.95 and specificity 0.95. The disease prevalence is 1%.

$$PPV=\frac{0.95\times0.01}{0.95\times0.01+0.05\times0.99}=\frac{0.0095}{0.0095+0.0495}=\frac{0.0095}{0.0590}\approx0.161$$

Only about 16% of positive results indicate disease, because false positives from the large healthy majority outnumber true positives. This is the **base rate effect**. If prevalence is 20%, the same test gives $PPV=0.19/(0.19+0.04)\approx0.826$.

```python
def ppv(prev, se, sp):
    tp = se * prev
    fp = (1 - sp) * (1 - prev)
    return tp / (tp + fp)

for prev in (0.001, 0.01, 0.05, 0.20, 0.50):
    print(f"prevalence={prev:5.3f}  PPV={ppv(prev, 0.95, 0.95):.3f}")
```

**Output**



```
prevalence=0.001  PPV=0.019
prevalence=0.010  PPV=0.161
prevalence=0.050  PPV=0.500
prevalence=0.200  PPV=0.826
prevalence=0.500  PPV=0.950
```

### The Bayesian Workflow

```mermaid
flowchart TD
    A["Scientific question and data-generating process"] --> B["Specify likelihood and parameters"]
    B --> C["Choose priors; prior predictive check"]
    C --> D["Compute posterior: analytic, grid, MCMC, or VI"]
    D --> E{"Computation diagnostics pass?"}
    E -- "No" --> F["Reparameterize, tune sampler, or simplify model"]
    F --> D
    E -- "Yes" --> G["Posterior predictive checks and model criticism"]
    G --> H{"Model adequate?"}
    H -- "No" --> I["Revise likelihood, structure, or priors"]
    I --> C
    H -- "Yes" --> J["Summarize: posterior, intervals, predictions, decisions"]
    J --> K["Prior sensitivity analysis and reporting"]
```

### Updating Beliefs: A Visual Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif">
<rect width="760" height="360" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b1b1b">Prior, Likelihood, and Posterior (svg_diagram)</text>
<line x1="60" y1="300" x2="700" y2="300" stroke="#333333" stroke-width="2" />
<line x1="60" y1="300" x2="60" y2="50" stroke="#333333" stroke-width="2" />
<text x="380" y="338" text-anchor="middle" font-size="13" fill="#1b1b1b">Parameter value (theta), for example a proportion from 0 to 1</text>
<text transform="translate(24,175) rotate(-90)" text-anchor="middle" font-size="13" fill="#1b1b1b">Density (rescaled)</text>
<path d="M70,295 C150,270 220,200 300,180 C350,170 400,200 450,250 C520,290 600,296 690,298" fill="none" stroke="#2b6cb0" stroke-width="3" />
<path d="M70,299 C180,298 260,290 310,230 C350,160 380,110 410,100 C440,110 470,170 510,240 C560,290 620,298 690,299" fill="none" stroke="#b03a2e" stroke-width="3" stroke-dasharray="7,5" />
<path d="M70,299 C200,298 330,296 380,260 C420,210 450,140 480,90 C505,70 520,100 545,170 C575,250 620,290 690,298" fill="none" stroke="#1e6b3a" stroke-width="3" />
<line x1="480" y1="300" x2="480" y2="88" stroke="#1e6b3a" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="410" y1="300" x2="410" y2="98" stroke="#b03a2e" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="300" y1="300" x2="300" y2="180" stroke="#2b6cb0" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="90" y1="60" x2="120" y2="60" stroke="#2b6cb0" stroke-width="3" />
<text x="128" y="64" font-size="13" fill="#1b1b1b">Prior</text>
<line x1="190" y1="60" x2="220" y2="60" stroke="#b03a2e" stroke-width="3" stroke-dasharray="7,5" />
<text x="228" y="64" font-size="13" fill="#1b1b1b">Likelihood</text>
<line x1="320" y1="60" x2="350" y2="60" stroke="#1e6b3a" stroke-width="3" />
<text x="358" y="64" font-size="13" fill="#1b1b1b">Posterior</text>

<text x="380" y="352" text-anchor="middle" font-size="11" fill="`#1b1b1b`">Illustrative sketch: the posterior is a compromise between prior and likelihood, pulled toward the better-informed source.</text>

</svg>

### Priors

#### Role and Types

A prior expresses information about a parameter before (or apart from) the current data. It also regularizes estimation.

| Prior type | Description | Example |
| --- | --- | --- |
| Informative | Encodes substantive knowledge from earlier studies or mechanistic constraints | A mutation rate prior based on published estimates |
| Weakly informative | Rules out implausible values without imposing strong beliefs | Normal(0, 2.5) on a standardized logistic coefficient |
| Diffuse (vague) | Very wide; intended to let data dominate | Normal(0, 1000) |
| Reference or "objective" | Constructed by formal rules to have minimal influence | Jeffreys prior |
| Improper | Does not integrate to 1 | Flat prior on the whole real line |
| Conjugate | Prior and posterior belong to the same family | Beta prior with binomial likelihood |
| Hierarchical | Hyperparameters have their own priors | Group means drawn from a population distribution |
| Penalizing-complexity or shrinkage | Pulls parameters toward a simpler base model | Horseshoe, regularized horseshoe, PC priors |

Truly "non-informative" priors do not exist: every prior carries assumptions, and a flat prior on one scale is informative on another (for example, a flat prior on $\sigma$ is not flat on $\sigma^2$ or $\log\sigma$). Very diffuse priors can produce poor posteriors and unstable sampling, and they can distort Bayes factors severely.

#### Jeffreys Prior

The Jeffreys prior is proportional to the square root of the determinant of the Fisher information and is invariant under reparameterization. For a binomial proportion it is $\mathrm{Beta}(1/2,1/2)$. For a normal scale it is $p(\sigma)\propto1/\sigma$ (improper).

#### Prior Elicitation and Checking

- **Elicitation** converts expert knowledge to distributions. Common methods ask for quantiles (a plausible range and median), then fit a distribution.
- **Prior predictive checks** simulate data from the prior and ask whether they look biologically plausible (for example, whether simulated body masses are positive and within a sensible range).
- **Sensitivity analysis** refits the model under alternative reasonable priors and compares conclusions.
- Prior distributions should be justified and reported explicitly.

#### Prior Effective Sample Size

A $\mathrm{Beta}(a,b)$ prior for a proportion acts like $a+b$ prior observations ($a$ successes and $b$ failures). A $\mathrm{Beta}(1,1)$ prior is worth two observations, and $\mathrm{Beta}(20,80)$ is worth 100, which would dominate a small new experiment.

### Conjugate Models With Closed-Form Posteriors

#### Beta-Binomial (Proportions)

Data: $y$ successes in $n$ independent trials, $y\mid p\sim\mathrm{Binomial}(n,p)$. Prior: $p\sim\mathrm{Beta}(a,b)$.

$$p\mid y\sim\mathrm{Beta}(a+y,\ b+n-y)$$

Posterior mean: $\dfrac{a+y}{a+b+n}$, a weighted average of the prior mean $\dfrac{a}{a+b}$ and the sample proportion $\dfrac{y}{n}$:

$$E[p\mid y]=\underbrace{\frac{a+b}{a+b+n}}_{\text{prior weight}}\cdot\frac{a}{a+b}+\underbrace{\frac{n}{a+b+n}}_{\text{data weight}}\cdot\frac{y}{n}$$

**Example**

A prior study suggests that a resistance allele has frequency around 10%, so the prior is $\mathrm{Beta}(2,18)$ (mean 0.10, prior sample size 20). In a new sample, $y=12$ of $n=40$ isolates carry the allele.

$$p\mid y\sim\mathrm{Beta}(14,\ 46),\qquad E[p\mid y]=\frac{14}{60}=0.233$$

```python
from scipy import stats

a, b = 2, 18
y, n = 12, 40
post = stats.beta(a + y, b + n - y)

print("posterior: Beta(%d, %d)" % (a + y, b + n - y))
print("posterior mean = %.3f, sd = %.3f" % (post.mean(), post.std()))
lo, hi = post.ppf([0.025, 0.975])
print("95%% equal-tailed credible interval = (%.3f, %.3f)" % (lo, hi))
print("P(p > 0.20 | data) = %.3f" % post.sf(0.20))
print("sample proportion = %.3f; prior mean = %.3f" % (y / n, a / (a + b)))

flat = stats.beta(1 + y, 1 + n - y)
print("flat-prior posterior mean = %.3f, 95%% CrI = (%.3f, %.3f)" % ((flat.mean(),) + tuple(flat.ppf([0.025, 0.975]))))
```

**Output**



```
posterior: Beta(14, 46)
posterior mean = 0.233, sd = 0.054
95% equal-tailed credible interval = (0.133, 0.345)
P(p > 0.20 | data) = 0.757
sample proportion = 0.300; prior mean = 0.100
flat-prior posterior mean = 0.310, 95% CrI = (0.175, 0.460)
```

Values were computed from the stated formulas and are rounded; minor differences in the last decimal can arise between library versions. The informative prior pulls the posterior mean from the raw proportion of 0.30 down to 0.233, while a flat prior gives 0.310. The comparison shows prior sensitivity directly.

#### Gamma-Poisson (Rates and Counts)

Data: counts $y_i\sim\mathrm{Poisson}(\lambda t_i)$ with exposure $t_i$. Prior: $\lambda\sim\mathrm{Gamma}(\alpha,\beta)$ (shape $\alpha$, rate $\beta$).

$$\lambda\mid y\sim\mathrm{Gamma}\!\left(\alpha+\sum y_i,\ \beta+\sum t_i\right)$$

The posterior mean $\dfrac{\alpha+\sum y_i}{\beta+\sum t_i}$ interpolates between the prior mean $\alpha/\beta$ and the maximum likelihood rate $\sum y_i/\sum t_i$.

#### Normal-Normal (Mean With Known Variance)

Data: $y_i\sim\mathrm{Normal}(\mu,\sigma^2)$, $\sigma^2$ known. Prior: $\mu\sim\mathrm{Normal}(\mu_0,\tau_0^2)$. In terms of **precision** (inverse variance), $\kappa_0=1/\tau_0^2$ and $\kappa=n/\sigma^2$:

$$\kappa_n=\kappa_0+\frac{n}{\sigma^2},\qquad \mu_n=\frac{\kappa_0\mu_0+\dfrac{n}{\sigma^2}\bar y}{\kappa_n},\qquad \mu\mid y\sim\mathrm{Normal}\!\left(\mu_n,\ \frac{1}{\kappa_n}\right)$$

Precisions add, and the posterior mean is a precision-weighted average. With unknown variance, the Normal–Inverse-Gamma (or Normal–Inverse-$\chi^2$) conjugate family gives a Student-$t$ marginal posterior for $\mu$.

#### Dirichlet-Multinomial (Categories)

For category counts $\mathbf{y}=(y_1,\dots,y_K)$ with a $\mathrm{Dirichlet}(\boldsymbol\alpha)$ prior:

$$\mathbf{p}\mid\mathbf{y}\sim\mathrm{Dirichlet}(\boldsymbol\alpha+\mathbf{y})$$

This applies to genotype frequencies, species composition, and nucleotide or codon usage.

#### Summary of Common Conjugate Pairs

| Likelihood | Parameter | Conjugate prior | Posterior |
| --- | --- | --- | --- |
| Binomial($n,p$) | $p$ | Beta($a,b$) | Beta($a+y,\ b+n-y$) |
| Poisson($\lambda$) | $\lambda$ | Gamma($\alpha,\beta$) | Gamma($\alpha+\sum y,\ \beta+n$) |
| Exponential($\lambda$) | rate $\lambda$ | Gamma($\alpha,\beta$) | Gamma($\alpha+n,\ \beta+\sum y$) |
| Normal, known $\sigma^2$ | $\mu$ | Normal | Normal |
| Normal, known $\mu$ | $\sigma^2$ | Inverse-Gamma | Inverse-Gamma |
| Multinomial | $\mathbf{p}$ | Dirichlet | Dirichlet |

### Posterior Summaries and Intervals

| Summary | Definition | Comment |
| --- | --- | --- |
| Posterior mean | $E[\theta\mid y]$ | Minimizes expected squared error |
| Posterior median | 50th percentile | Minimizes expected absolute error; robust for skewed posteriors |
| MAP (mode) | $\arg\max_\theta p(\theta\mid y)$ | Not invariant to reparameterization; unrepresentative for skewed posteriors |
| Posterior SD | Spread of the posterior | Analogous to a standard error |
| Equal-tailed credible interval | Central $(1-\alpha)$ posterior mass using the $\alpha/2$ and $1-\alpha/2$ quantiles | Simple; invariant under monotone transformations |
| Highest posterior density (HPD) interval | Shortest interval containing $(1-\alpha)$ mass | Can be disconnected for multimodal posteriors; not invariant under transformation |
| Posterior probability of an event | e.g. $P(\theta>c\mid y)$ | Direct answer to "how probable is it that the effect exceeds $c$?" |
| ROPE probability | Mass inside a region of practical equivalence | Evaluates whether an effect is negligible |

#### Credible Versus Confidence Intervals

| Feature | Bayesian credible interval | Frequentist confidence interval |
| --- | --- | --- |
| Statement | Given the model, prior, and data, $\theta$ lies in the interval with probability $1-\alpha$ | The procedure captures the true parameter in a proportion $1-\alpha$ of repeated samples |
| Probability applies to | The parameter (a random variable) | The interval-generating procedure |
| Prior dependence | Yes | No |
| Numerical agreement | With weak priors and ample data, intervals are often very similar |  |

The two can differ substantially with small samples, informative priors, or near parameter boundaries.

### Posterior Prediction

The posterior predictive distribution for new data $\tilde y$ averages over parameter uncertainty:

$$p(\tilde y\mid y)=\int p(\tilde y\mid\theta)\,p(\theta\mid y)\,d\theta$$

It includes both **sampling variability** (inherent randomness in the data) and **parameter uncertainty**, so predictive intervals are wider than intervals for the mean.

For the beta-binomial example, the predictive probability that the next isolate carries the allele is the posterior mean, $E[p\mid y]=0.233$. The predictive distribution for $m$ new trials is **beta-binomial**.

**Posterior predictive checks** simulate replicated data $y^{rep}$ from the fitted model and compare a test statistic $T(y^{rep})$ with $T(y)$:

$$p_B=P\big(T(y^{rep})\ge T(y)\mid y\big)$$

Values near 0 or 1 reveal features (variance, maximum, number of zeros, skew) that the model fails to reproduce. These checks are for criticism, not formal hypothesis tests, and the posterior predictive p-value is not uniformly distributed under the model, so it should be interpreted descriptively.

### Computation

When the posterior has no closed form, it is approximated numerically.

| Method | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Analytic (conjugacy) | Exact formulas | Exact, instantaneous | Restricted model class |
| Grid approximation | Evaluate the unnormalized posterior on a grid | Simple, transparent | Infeasible beyond a few parameters |
| Laplace approximation | Normal approximation at the mode | Fast | Poor for skewed or multimodal posteriors |
| Rejection and importance sampling | Draw from a proposal and reweight | Simple | Inefficient in high dimension |
| MCMC (Metropolis-Hastings, Gibbs, HMC/NUTS) | Construct a Markov chain whose stationary distribution is the posterior | General and accurate when converged | Can be slow; needs diagnostics |
| Variational inference (VI) | Optimize a simple distribution to approximate the posterior | Fast, scalable | Usually underestimates posterior uncertainty; approximation error is hard to assess |
| Integrated nested Laplace approximation (INLA) | Deterministic approximations for latent Gaussian models | Very fast for spatial and time-series models | Limited to supported model classes |
| Approximate Bayesian computation (ABC) | Simulate from the model and accept parameters yielding data close to the observed | Works when the likelihood is intractable | Approximation depends on summary statistics and tolerance |
| Sequential Monte Carlo | Particle-based sequential updates | Good for state-space models and marginal likelihoods | Particle degeneracy |

#### Metropolis-Hastings

Given the current value $\theta$, propose $\theta^*\sim q(\theta^*\mid\theta)$ and accept with probability:

$$\alpha=\min\left\{1,\ \frac{p(y\mid\theta^*)p(\theta^*)\,q(\theta\mid\theta^*)}{p(y\mid\theta)p(\theta)\,q(\theta^*\mid\theta)}\right\}$$

Only the unnormalized posterior is needed. For a symmetric proposal the $q$ terms cancel (the Metropolis algorithm).

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(11)
y, n = 12, 40
a, b = 2, 18

def log_post(p):
    if p <= 0 or p >= 1:
        return -np.inf
    return stats.binom.logpmf(y, n, p) + stats.beta.logpdf(p, a, b)

n_iter, step = 20000, 0.08
chain = np.empty(n_iter)
p = 0.5
accepted = 0
for t in range(n_iter):
    prop = p + rng.normal(0, step)
    if np.log(rng.uniform()) < log_post(prop) - log_post(p):
        p = prop
        accepted += 1
    chain[t] = p

burn = 2000
draws = chain[burn:]
print("acceptance rate = %.2f" % (accepted / n_iter))
print("MCMC mean = %.3f, 95%% interval = (%.3f, %.3f)" %
      (draws.mean(), *np.percentile(draws, [2.5, 97.5])))
print("exact mean = 0.233, exact 95%% interval = (0.133, 0.345)")
```

**Output**

Values depend on the random seed and library version. A typical run produces an acceptance rate of roughly 0.4 to 0.6 and an MCMC mean within about 0.005 of the exact value 0.233, with an interval close to (0.13, 0.35). The comparison with the closed-form result confirms the sampler is working. The specific numbers are not reproduced here because they vary by run.

#### Hamiltonian Monte Carlo and NUTS

Hamiltonian Monte Carlo uses the gradient of the log posterior to propose distant, high-acceptance moves, which scales far better to high-dimensional continuous parameter spaces than random-walk Metropolis. The **No-U-Turn Sampler (NUTS)** adaptively selects trajectory length and is the default in Stan, PyMC, and NumPyro. It requires differentiable log densities, so discrete parameters must be marginalized out or handled by other samplers.

#### Convergence and Sampling Diagnostics

| Diagnostic | What it checks | Common guidance |
| --- | --- | --- |
| Trace plots | Chain mixing and stationarity ("hairy caterpillar" appearance) | Visual check across several chains |
| Rank-normalized split-$\hat R$ | Between- versus within-chain agreement | Values close to 1 (for example below 1.01) are desired |
| Effective sample size (bulk and tail ESS) | Number of independent draws equivalent to the autocorrelated chain | At least a few hundred per parameter (commonly 400 or more across chains) is recommended |
| Monte Carlo standard error | Simulation error in a posterior summary | Should be small relative to the posterior SD |
| Divergent transitions (HMC) | Regions of high curvature the sampler cannot explore | Any divergences signal potential bias; reparameterize or raise adaptation target |
| Tree depth saturation and E-BFMI | Sampler efficiency problems | Investigate when flagged |
| Autocorrelation plots | Dependence between successive draws | Rapid decay desired |

Run several chains from dispersed starting values, discard warm-up (burn-in) draws, and examine diagnostics before interpreting any summary. Passing diagnostics does not guarantee that the model itself is appropriate. Guidance thresholds are conventions that depend on the application.

### Hierarchical (Multilevel) Models

Hierarchical models treat group-level parameters as draws from a population distribution whose parameters are themselves estimated:

$$y_{ij}\sim\mathrm{Normal}(\theta_j,\sigma^2),\qquad \theta_j\sim\mathrm{Normal}(\mu,\tau^2),\qquad \mu,\tau,\sigma\sim\text{priors}$$

The group estimates are **partially pooled** toward the overall mean. In the normal model the posterior mean for group $j$ is approximately:

$$\hat\theta_j=B_j\,\bar y_j+(1-B_j)\,\hat\mu,\qquad B_j=\frac{n_j/\sigma^2}{n_j/\sigma^2+1/\tau^2}$$

| Strategy | Treatment of groups | Behavior |
| --- | --- | --- |
| Complete pooling | All groups share one parameter | Ignores real differences; low variance, possible bias |
| No pooling | Each group estimated independently | Noisy for small groups |
| Partial pooling (hierarchical) | Groups share a distribution | Small, noisy groups shrink strongly; large groups barely move |

Applications include repeated measures per animal, plants within plots, patients within clinics, species within communities, and genes within pathways. Hierarchical modeling also addresses **pseudoreplication** by modeling the clustering explicitly, and it controls multiplicity through shrinkage, because estimates for many groups borrow strength.

**Example: Eight Schools-Style Funnel**

When $\tau$ is small, group parameters collapse toward $\mu$, creating a funnel-shaped posterior geometry that causes divergences in HMC. A **non-centered parameterization** fixes this:

$$\theta_j=\mu+\tau\,\eta_j,\qquad \eta_j\sim\mathrm{Normal}(0,1)$$

### Bayesian Regression and Generalized Linear Models

Any regression or GLM can be made Bayesian by placing priors on the coefficients. For logistic regression:

$$y_i\sim\mathrm{Bernoulli}(p_i),\quad \mathrm{logit}(p_i)=\beta_0+\beta_1x_i,\quad \beta_k\sim\mathrm{Normal}(0,s^2)$$

Weakly informative priors on standardized predictors (for example $\mathrm{Normal}(0,1)$ to $\mathrm{Normal}(0,2.5)$) regularize the fit and solve problems such as **complete separation**, where maximum likelihood estimates diverge. Many Bayesian penalties correspond to familiar frequentist ones: a normal prior on coefficients is equivalent to ridge regression at the MAP, and a Laplace prior is equivalent to the lasso.

```python
import numpy as np
import pymc as pm
import arviz as az

rng = np.random.default_rng(3)
n = 80
x = rng.normal(size=n)
true_p = 1 / (1 + np.exp(-(-0.5 + 1.2 * x)))
y = rng.binomial(1, true_p)

with pm.Model() as model:
    b0 = pm.Normal("b0", 0, 2.5)
    b1 = pm.Normal("b1", 0, 2.5)
    p = pm.math.sigmoid(b0 + b1 * x)
    pm.Bernoulli("y", p=p, observed=y)
    idata = pm.sample(1000, tune=1000, chains=4, random_seed=3, progressbar=False)

print(az.summary(idata, var_names=["b0", "b1"], hdi_prob=0.94))
```

**Output**

The summary table lists each coefficient's posterior mean, SD, 94% HDI, Monte Carlo standard errors, bulk and tail ESS, and $\hat R$. Because the data are simulated with a random generator and the sampler is stochastic, the exact numbers vary by library version and platform, so no values are reproduced here. With 80 observations the posterior means should lie near the generating values (-0.5 and 1.2) with substantial uncertainty, and $\hat R$ should be close to 1. The `pymc` and `arviz` packages must be installed, and syntax can vary across major versions.

### Model Comparison and Selection

#### Bayes Factors

For two models $M_1$ and $M_0$, the Bayes factor is the ratio of marginal likelihoods:

$$BF_{10}=\frac{p(y\mid M_1)}{p(y\mid M_0)}=\frac{\int p(y\mid\theta_1,M_1)\,p(\theta_1\mid M_1)\,d\theta_1}{\int p(y\mid\theta_0,M_0)\,p(\theta_0\mid M_0)\,d\theta_0}$$

and it connects prior and posterior model odds:

$$\underbrace{\frac{P(M_1\mid y)}{P(M_0\mid y)}}_{\text{posterior odds}}=BF_{10}\times\underbrace{\frac{P(M_1)}{P(M_0)}}_{\text{prior odds}}$$

A commonly cited verbal scale (Jeffreys; Kass and Raftery) treats $BF$ from 3 to 10 as moderate evidence, 10 to 30 as strong, and above 100 as decisive, but these labels are conventions and not rules.

The marginal likelihood **depends strongly on the prior** of each model's parameters. Vague priors on the extra parameters of a complex model can drive $BF$ arbitrarily toward the simpler model (the Jeffreys–Lindley paradox). Therefore, Bayes factors require carefully justified priors, and improper priors are generally unusable for them.

**Example: Savage–Dickey Ratio**

For nested models where $M_0$ fixes $\theta=\theta_0$, and with compatible priors, the Bayes factor in favor of $M_0$ is the ratio of the posterior to prior density at the point value:

$$BF_{01}=\frac{p(\theta=\theta_0\mid y,M_1)}{p(\theta=\theta_0\mid M_1)}$$

#### Predictive Criteria

| Criterion | Idea | Comment |
| --- | --- | --- |
| WAIC | Penalized log predictive density using posterior variance | Approximates leave-one-out cross-validation; can be unreliable with influential points |
| PSIS-LOO | Pareto-smoothed importance sampling estimate of leave-one-out predictive accuracy | Provides diagnostics (Pareto $k$) for unreliable estimates; generally preferred |
| K-fold CV | Refit on data subsets | Most reliable but costly |
| DIC | Deviance with an effective-parameter penalty | Older; problematic for non-Gaussian posteriors and hierarchical models |
| Stacking | Optimize weights for combining models' predictive distributions | Useful for model averaging when the true model is not among the candidates |

Bayesian **model averaging** combines models by posterior probabilities, which accounts for model uncertainty but inherits sensitivity to priors.

### Bayesian Hypothesis Evaluation

- **Posterior probability of a direction or threshold**, for example $P(\beta>0\mid y)$, is intuitive and avoids dichotomous thresholds.
- **ROPE (region of practical equivalence):** define a range of effect sizes considered negligible and report the posterior mass inside it.
- **Point null hypotheses** (exactly zero effect) need a prior mass on the null (a spike-and-slab structure) or a Bayes factor, and are often less biologically meaningful than interval hypotheses.
- Posterior probabilities depend on the model and prior. A statement such as "$P(\text{effect}>0)=0.97$" describes belief given those assumptions, not an error rate.

### Decision Theory

A **loss function** $L(a,\theta)$ quantifies the cost of action $a$ when the truth is $\theta$. The optimal Bayesian action minimizes posterior expected loss:

$$a^*=\arg\min_a\int L(a,\theta)\,p(\theta\mid y)\,d\theta$$

| Loss function | Optimal point estimate |
| --- | --- |
| Squared error | Posterior mean |
| Absolute error | Posterior median |
| 0-1 loss | Posterior mode |

Decision-theoretic analysis supports conservation actions, treatment choices, adaptive trial designs, and resource allocation under uncertainty, because it combines posterior probabilities with costs and benefits.

### Biological Applications

| Field | Application | Bayesian element |
| --- | --- | --- |
| Clinical diagnostics | Interpreting test results | Prevalence as prior; posterior probability of disease |
| Population genetics | Allele frequency and demographic inference | Beta/Dirichlet priors; ABC for complex models |
| Phylogenetics | Tree and divergence-time inference (MrBayes, BEAST, RevBayes) | MCMC over tree space; priors on branch lengths and clock models |
| Genomics | Variant calling, differential expression, empirical Bayes shrinkage (limma, DESeq2 shrinkage) | Information sharing across thousands of genes |
| Ecology | Occupancy, abundance, and capture-recapture models | Hierarchical state-space models for imperfect detection |
| Pharmacology | Population pharmacokinetics | Hierarchical models for individual parameters |
| Epidemiology | Outbreak nowcasting, transmission modeling, disease mapping | Latent processes, spatial priors, propagated uncertainty |
| Neuroscience and behavior | Cognitive and perceptual models | Bayesian observer models; hierarchical estimation |
| Clinical trials | Adaptive designs, borrowing historical controls | Posterior probabilities used for interim decisions |
| Structural biology | Cryo-EM reconstruction, integrative structure modeling | Priors from physical constraints and prior structures |

**Empirical Bayes** estimates the prior's hyperparameters from the data themselves (for example, estimating the distribution of gene-wise variances across a transcriptome) and then applies Bayes' rule to each unit. It is a pragmatic compromise that ignores uncertainty in the hyperparameters, whereas a fully Bayesian model propagates it.

### Frequentist and Bayesian Perspectives Compared

| Aspect | Frequentist | Bayesian |
| --- | --- | --- |
| Probability | Long-run frequency | Degree of belief |
| Parameters | Fixed unknowns | Random variables |
| Prior information | Not formally incorporated | Explicitly incorporated through priors |
| Inference output | Point estimate, p-value, confidence interval | Full posterior distribution |
| Hypothesis question | "How surprising are these data if $H_0$ were true?" | "How probable is the hypothesis given the data (and prior)?" |
| Small samples | Asymptotic approximations may fail | Valid in principle, but prior matters |
| Complex hierarchical models | Possible but computationally demanding for exact inference | Natural; sampling-based |
| Stopping rules | Inference depends on the sampling plan | Posterior (given the model) depends on data, not the stopping rule, although frequentist error rates of the procedure still do |
| Subjectivity | Choice of model and test | Choice of model and prior (made explicit) |

The approaches often agree numerically when data are plentiful and priors are weak. Many practitioners use both, assessing Bayesian procedures by their frequentist calibration. Both are tools whose validity depends on the model.

### Worked Example: Comparing Two Treatments

An experiment tests whether a treatment reduces infection. Control: 24 infected of 40. Treated: 12 infected of 40. Use independent weakly informative $\mathrm{Beta}(1,1)$ priors for each infection probability.

Posteriors: $p_C\sim\mathrm{Beta}(25,17)$ and $p_T\sim\mathrm{Beta}(13,29)$.

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(2026)
S = 200000
pC = stats.beta(1 + 24, 1 + 16).rvs(S, random_state=rng)
pT = stats.beta(1 + 12, 1 + 28).rvs(S, random_state=rng)

rd = pT - pC                                   # risk difference
rr = pT / pC                                   # risk ratio
orr = (pT / (1 - pT)) / (pC / (1 - pC))        # odds ratio

def summ(name, v):
    lo, hi = np.percentile(v, [2.5, 97.5])
    print(f"{name}: mean={v.mean():.3f}, median={np.median(v):.3f}, 95% CrI=({lo:.3f}, {hi:.3f})")

summ("risk difference", rd)
summ("risk ratio     ", rr)
summ("odds ratio     ", orr)
print("P(treated risk < control risk) = %.4f" % np.mean(pT < pC))
print("P(risk reduction > 0.10)       = %.4f" % np.mean(pC - pT > 0.10))
```

**Output**

Results from Monte Carlo draws vary slightly with the seed. With 200,000 draws, expect a risk difference centered near -0.28 (about a 28-point reduction) with a 95% credible interval roughly from -0.48 to -0.08, a risk ratio near 0.52, and a posterior probability that the treated risk is lower of about 0.99. These approximate values follow from the posterior means ($25/42\approx0.595$ and $13/42\approx0.310$) and are not exact printed output.

**Interpretation:** Given the model and priors, the data support a substantial reduction in infection risk, and the analysis directly yields probabilities for scientifically meaningful statements (such as a reduction of more than 10 percentage points). Because only 40 animals are in each arm, the interval is wide, and the conclusion should be accompanied by a prior sensitivity analysis.

### Sequential Updating and Learning

Bayesian updating is **coherent and sequential**: the posterior after one batch of data serves as the prior for the next. For independent batches $y_1,y_2$, updating in sequence or all at once gives the same posterior:

$$p(\theta\mid y_1,y_2)\propto p(y_2\mid\theta)\,p(\theta\mid y_1)\propto p(y_2\mid\theta)\,p(y_1\mid\theta)\,p(\theta)$$

This property suits accumulating evidence, adaptive trials, and monitoring (for example surveillance data arriving daily). In the beta-binomial case, each new success increments $a$ by one and each failure increments $b$ by one.

### Asymptotics and Robustness to Priors

Under regularity conditions, the **Bernstein–von Mises theorem** states that as $n\to\infty$ the posterior becomes approximately normal, centered at the maximum likelihood estimate, with variance given by the inverse Fisher information. This explains why Bayesian and frequentist intervals converge in large samples, and why priors matter less as data accumulate. The theorem fails or is slow when the model is misspecified, the parameter is on a boundary, the number of parameters grows with $n$, or the prior assigns zero density to the truth (a prior with zero probability on a possible value can never be revised by data, known as **Cromwell's rule**: avoid assigning probabilities of exactly 0 or 1 to possible events).

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating a flat or very diffuse prior as "no assumptions" | Hidden bias, unstable sampling, distorted Bayes factors | Use weakly informative priors, check prior predictive distributions |
| Ignoring convergence diagnostics | Invalid posterior summaries | Check $\hat R$, ESS, divergences, trace plots across multiple chains |
| Skipping prior sensitivity analysis | Conclusions that depend on an unexamined assumption | Refit with alternative priors and report |
| Computing Bayes factors with vague priors | Arbitrary evidence in favor of the null | Use justified priors or predictive criteria (LOO) |
| Misreading a credible interval as a confidence interval, or vice versa | Conceptual errors | State the exact meaning in each framework |
| Confusing $P(\text{data}\mid H)$ with $P(H\mid\text{data})$ | Prosecutor's fallacy | Use Bayes' theorem explicitly with the prior or base rate |
| Neglecting the base rate | Overestimating the meaning of a positive test | Use prevalence as the prior |
| Using the posterior mode as the sole summary | Unrepresentative for skewed or multimodal posteriors | Report the full distribution or intervals |
| Treating variational approximations as exact | Underestimated uncertainty | Validate against MCMC when possible |
| Choosing priors after looking at results to get a desired answer | Biased, irreproducible analysis | Specify priors in advance; report all analyses |
| Pseudoreplication | Overconfident posterior | Use hierarchical models that respect experimental units |
| Overinterpreting a single posterior probability | Ignores model misspecification | Check the model with posterior predictive checks |
| Reusing data to build the prior and the posterior (double counting) | Overconfidence | Keep the prior independent of the current data, or use a full hierarchical model |

### Reporting Standards

A reproducible Bayesian analysis reports:

1. The **likelihood and model structure**, including how clustering and covariates enter.
2. All **priors**, with justification and prior predictive checks.
3. **Software, version, sampler, number of chains, warm-up and sampling iterations**, and random seeds.
4. **Diagnostics:** $\hat R$, ESS, divergences, and any corrective steps.
5. **Posterior summaries** with the interval type and level (equal-tailed or HPD, and its width), and the full posterior where informative.
6. **Posterior predictive checks** and model comparisons.
7. **Sensitivity analyses** for key priors and modeling choices.
8. Availability of data and code.

The Bayesian Analysis Reporting Guidelines (BARG; Kruschke, 2021) and the BayesWatch and ROBUST frameworks provide checklists.

### Review Questions

1. State Bayes' theorem for a parameter $\theta$ and data $y$, and name each term.
2. A test has sensitivity 0.99, specificity 0.98, and disease prevalence 0.5%. Compute the positive predictive value.
3. For a $\mathrm{Beta}(3,7)$ prior and an observation of 8 successes in 20 trials, give the posterior, its mean, and a description of how the mean compares to the prior mean and the sample proportion.
4. Explain the difference between a 95% credible interval and a 95% confidence interval.
5. Why does a posterior based on a very large sample usually look similar regardless of a moderately informative prior? Under what conditions does this fail?
6. What is the purpose of a prior predictive check, and what does a posterior predictive check test?
7. A trace plot shows chains that do not overlap, with $\hat R=1.3$. What does this indicate, and what should be done?
8. Explain partial pooling and why a small group's estimate shrinks more than a large group's estimate in a hierarchical model.
9. Why can a vague prior make a Bayes factor misleading?
10. Describe how Metropolis-Hastings produces draws from a posterior known only up to a constant.
11. In a Gamma-Poisson model with a $\mathrm{Gamma}(2,1)$ prior, counts of 3, 5, and 4 are observed over three unit-length intervals. Give the posterior distribution of the rate and its mean.

**Conclusion**

Bayesian inference provides a coherent way to combine prior knowledge with data and to express conclusions as probability distributions over parameters, predictions, and hypotheses. Its strengths are most evident in small-sample problems, hierarchical and multilevel structures, models with latent variables, and decision-making under uncertainty. These advantages depend on careful modeling: priors must be justified and tested for sensitivity, computation must be verified with convergence diagnostics, and the model must be checked against the data through posterior predictive checks. When reported transparently, Bayesian analyses give biologists an interpretable and flexible account of what the data do and do not support.

**Related Topics**

- Probability distributions and likelihood
- Maximum likelihood estimation and frequentist inference
- Markov chain Monte Carlo and Hamiltonian Monte Carlo
- Hierarchical and mixed-effects models
- Generalized linear models and Bayesian regression
- Model comparison with LOO, WAIC, and Bayes factors
- Approximate Bayesian computation for population genetics
- Bayesian phylogenetics
- Occupancy and capture-recapture models in ecology
- Bayesian adaptive clinical trial design
- Empirical Bayes and shrinkage estimation in genomics
- Decision theory and value of information
- Prior elicitation and sensitivity analysis