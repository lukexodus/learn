## Probability Theory Fundamentals


### Overview

Probability theory provides the formal language for reasoning under uncertainty — essential for machine learning models that must quantify confidence in predictions, and particularly central to predictive maintenance, where failures are inherently stochastic events and models must estimate the likelihood of degradation or breakdown within a given time horizon rather than deterministic outcomes.

### Sample Spaces, Events, and Axioms

**Key Points**

- The **sample space** $\Omega$ is the set of all possible outcomes of a random experiment (e.g., all possible sensor readings a machine could report at a given instant).
- An **event** $A$ is a subset of $\Omega$ (e.g., "vibration amplitude exceeds threshold").
- A **probability measure** $P$ assigns a number to each event satisfying the Kolmogorov axioms:

$$P(A) \geq 0 \quad \forall A \subseteq \Omega$$



$$P(\Omega) = 1$$



$$P\left(\bigcup_{i=1}^{\infty} A_i\right) = \sum_{i=1}^{\infty} P(A_i) \text{ for disjoint } A_i$$

**Basic Rules**

- Complement: $P(A^c) = 1 - P(A)$
- Union: $P(A \cup B) = P(A) + P(B) - P(A \cap B)$
- Conditional probability: $P(A|B) = \dfrac{P(A \cap B)}{P(B)}$, defined when $P(B) > 0$

### Independence and Conditional Probability

Events $A$ and $B$ are **independent** if $P(A \cap B) = P(A)P(B)$, equivalently $P(A|B) = P(A)$.

**Example**

Suppose in a fleet of pumps, 5% experience bearing failure ($P(F) = 0.05$) and 20% show elevated vibration readings ($P(V) = 0.20$), with $P(F \cap V) = 0.04$. Then:

$$P(F|V) = \frac{P(F \cap V)}{P(V)} = \frac{0.04}{0.20} = 0.20$$

This shows elevated vibration raises failure probability from a 5% base rate to 20% conditional probability — a substantial and non-independent relationship, since $P(F|V) \neq P(F)$.

### Bayes' Theorem

$$P(A|B) = \frac{P(B|A)P(A)}{P(B)}$$

Expanded using the law of total probability, where $P(B) = \sum_i P(B|A_i)P(A_i)$ over mutually exclusive $A_i$:

$$P(A|B) = \frac{P(B|A)P(A)}{P(B|A)P(A) + P(B|A^c)P(A^c)}$$

**Worked Example: Bayesian Fault Diagnosis**

Suppose a bearing fault occurs in 2% of machines ($P(F) = 0.02$). A vibration-based diagnostic test correctly flags a fault 95% of the time ($P(\text{Positive}|F) = 0.95$) but also has a 10% false positive rate on healthy machines ($P(\text{Positive}|F^c) = 0.10$).

Given a positive test result, the probability the machine actually has a fault:

$$P(F|\text{Positive}) = \frac{0.95 \times 0.02}{0.95 \times 0.02 + 0.10 \times 0.98} = \frac{0.019}{0.019 + 0.098} = \frac{0.019}{0.117} \approx 0.162$$

Despite a 95% sensitivity test, the low base rate of actual faults (2%) means a positive result only implies about a 16.2% true fault probability — a classic illustration of the base-rate fallacy, directly relevant to setting alert thresholds in predictive maintenance systems where false alarms carry real operational cost.

### Random Variables

A **random variable** $X$ maps outcomes in $\Omega$ to real numbers. It can be:

- **Discrete**: takes countable values (e.g., number of faults detected per week), described by a probability mass function (PMF) $P(X=x)$.
- **Continuous**: takes values in a continuum (e.g., exact bearing temperature), described by a probability density function (PDF) $f(x)$, where $P(a \le X \le b) = \int_a^b f(x)\,dx$.

The **cumulative distribution function (CDF)** for either type: $F(x) = P(X \le x)$.

### Expectation, Variance, and Moments

**Expectation (mean)**:

Discrete: $E[X] = \sum_x x \cdot P(X=x)$

Continuous: $E[X] = \int_{-\infty}^{\infty} x f(x)\,dx$

**Variance**: $\text{Var}(X) = E[(X-E[X])^2] = E[X^2] - (E[X])^2$

**Standard deviation**: $\sigma = \sqrt{\text{Var}(X)}$

**Properties**: $E[aX+b] = aE[X]+b$; $\text{Var}(aX+b) = a^2\text{Var}(X)$; for independent $X, Y$: $E[XY]=E[X]E[Y]$ and $\text{Var}(X+Y)=\text{Var}(X)+\text{Var}(Y)$.

**Covariance and Correlation**:

$$\text{Cov}(X,Y) = E[(X-E[X])(Y-E[Y])]$$



$$\rho_{X,Y} = \frac{\text{Cov}(X,Y)}{\sigma_X\sigma_Y}, \quad \rho \in [-1,1]$$

Correlation quantifies linear relationships between sensor pairs — e.g., a strong positive correlation between motor current draw and bearing temperature suggests shared underlying causes of degradation.

### Common Probability Distributions

**Discrete Distributions**

| Distribution | PMF | Use Case |
| --- | --- | --- |
| Bernoulli | $P(X=1)=p, P(X=0)=1-p$ | Binary fault/no-fault outcome per inspection |
| Binomial | $P(X=k) = \binom{n}{k}p^k(1-p)^{n-k}$ | Number of failed units out of $n$ inspected |
| Poisson | $P(X=k) = \dfrac{\lambda^k e^{-\lambda}}{k!}$ | Number of failure events per unit time interval |

**Continuous Distributions**

| Distribution | PDF | Use Case |
| --- | --- | --- |
| Uniform | $f(x) = \frac{1}{b-a}$ on $[a,b]$ | No prior knowledge of value range |
| Normal (Gaussian) | $f(x) = \frac{1}{\sigma\sqrt{2\pi}}e^{-\frac{(x-\mu)^2}{2\sigma^2}}$ | Sensor noise modeling; central limit approximations |
| Exponential | $f(x) = \lambda e^{-\lambda x}, x \ge 0$ | Time-between-failures modeling; memoryless waiting times |
| Weibull | $f(x) = \frac{k}{\lambda}\left(\frac{x}{\lambda}\right)^{k-1}e^{-(x/\lambda)^k}$ | Reliability engineering; component lifetime/failure-rate modeling |

[Fact] The Weibull distribution is the standard distribution used in reliability engineering because its shape parameter $k$ can represent decreasing ($k<1$), constant ($k=1$, reducing to the exponential distribution), or increasing ($k>1$) failure rates over time, directly modeling the "bathtub curve" of infant mortality, random failure, and wear-out phases in equipment lifecycles.

Below is an SVG diagram illustrating the Weibull "bathtub curve" of failure rate over equipment life:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 240">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Bathtub Curve: Failure Rate over Time (svg_diagram)</text>
<line x1="40" y1="200" x2="430" y2="200" stroke="#333" stroke-width="1" />
<line x1="40" y1="200" x2="40" y2="40" stroke="#333" stroke-width="1" />
<text x="200" y="225" font-family="sans-serif" font-size="11">Time (equipment age)</text>
<text x="10" y="120" font-family="sans-serif" font-size="11" transform="rotate(-90 15,120)">Failure rate</text>
<path d="M 40 80 Q 90 190 150 195 L 300 195 Q 370 190 430 70" fill="none" stroke="#4a90d9" stroke-width="2.5" />
<line x1="150" y1="200" x2="150" y2="40" stroke="#ccc" stroke-dasharray="3,3" />
<line x1="300" y1="200" x2="300" y2="40" stroke="#ccc" stroke-dasharray="3,3" />
<text x="55" y="60" font-family="sans-serif" font-size="10" fill="#c0691a">Infant mortality (k&lt;1)</text>
<text x="170" y="185" font-family="sans-serif" font-size="10" fill="#1e8449">Random failures (k=1)</text>
<text x="320" y="60" font-family="sans-serif" font-size="10" fill="#8e44ad">Wear-out (k&gt;1)</text>
</svg>

### The Central Limit Theorem

For i.i.d. random variables $X_1, \ldots, X_n$ with mean $\mu$ and finite variance $\sigma^2$, the sample mean $\bar{X}_n$ satisfies:

$$\sqrt{n}\left(\bar{X}_n - \mu\right) \xrightarrow{d} \mathcal{N}(0, \sigma^2) \text{ as } n \to \infty$$

This justifies treating aggregated sensor measurements (e.g., averaged vibration readings across many cycles) as approximately normally distributed even when the underlying individual readings are not, and underlies the validity of many statistical control charts (e.g., Shewhart charts) used in condition monitoring.

### Joint, Marginal, and Conditional Distributions

For two random variables $X, Y$ with joint density $f_{X,Y}(x,y)$:

**Marginal density**: $f_X(x) = \int f_{X,Y}(x,y)\,dy$

**Conditional density**: $f_{X|Y}(x|y) = \dfrac{f_{X,Y}(x,y)}{f_Y(y)}$

Multi-sensor predictive maintenance systems often model the joint distribution of several correlated readings (temperature, vibration, current) to detect anomalies as low-probability regions under the fitted joint density — the basis of multivariate Gaussian anomaly detection.

Below is a Mermaid diagram (fenced per specification) showing the probabilistic pipeline from raw sensor distribution to fault posterior probability:

```mermaid
flowchart LR
    A[Prior: P(Fault) from historical failure rate] --> D[Bayes Theorem]
    B[Likelihood: P(Sensor Reading | Fault) from fitted distribution] --> D
    C[Evidence: P(Sensor Reading) marginal] --> D
    D --> E[Posterior: P(Fault | Sensor Reading)]
    E --> F{Posterior > Threshold?}
    F -->|Yes| G[Trigger Maintenance Alert]
    F -->|No| H[Continue Monitoring]
```

### Law of Large Numbers

The (weak) Law of Large Numbers states that the sample mean converges in probability to the true expectation as sample size grows:

$$\bar{X}_n \xrightarrow{P} \mu \text{ as } n \to \infty$$

This justifies the practice of estimating failure rates or sensor baseline statistics from historical operational data, with the caveat that [Unverified] the rate of convergence and the reliability of small-sample estimates depend heavily on the underlying variance and any non-stationarity in real equipment degradation processes, which is a dataset-specific empirical question rather than a fixed guarantee.

### Common Pitfalls

- **Base-rate neglect**: ignoring the low prior probability of rare failure events leads to overestimating the reliability of positive diagnostic test results, as shown in the Bayesian fault diagnosis example above.
- **Confusing correlation with causation**: a high correlation between two sensor readings does not establish that one causes the other; both may be driven by a shared latent degradation process.
- **Assuming independence**: many statistical tests and simplified models assume independent observations, but consecutive sensor readings in time-series data are typically autocorrelated, violating this assumption and requiring specialized time-series statistical treatment.
- **Misapplying the Central Limit Theorem to small samples**: the normal approximation from the CLT becomes unreliable when $n$ is small or when the underlying distribution has heavy tails, both plausible in sparse failure-event data.

**Related Topics**

- Statistical Inference and Estimation Theory
- Bayesian Machine Learning and Probabilistic Models
- Reliability Engineering and Survival Analysis
- Time-Series Analysis for Sensor Data
- Anomaly Detection Using Probabilistic Models
- Hypothesis Testing and Statistical Process Control