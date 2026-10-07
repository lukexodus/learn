## Probability Theory and Random Variables


### Foundations: Sample Spaces and Axioms

A probabilistic model begins with a **sample space** $\Omega$ (the set of all possible outcomes) and events $A \subseteq \Omega$. A probability measure $P$ assigns each event a value satisfying the **Kolmogorov axioms**:

**Key Points**

- **Non-negativity**: $P(A) \geq 0$ for all events $A$.
- **Normalization**: $P(\Omega) = 1$.
- **Countable additivity**: for mutually exclusive events $A_1, A_2, \ldots$, $P(\bigcup_i A_i) = \sum_i P(A_i)$.
- **Conditional probability**: $P(A|B) = \frac{P(A \cap B)}{P(B)}$, defined when $P(B) > 0$ — quantifies belief about $A$ given that $B$ has occurred, central to sensor fusion (updating a robot's belief given a new measurement).
- **Independence**: $A$ and $B$ are independent iff $P(A \cap B) = P(A)P(B)$, equivalently $P(A|B) = P(A)$.
- **Bayes' theorem**: $P(A|B) = \frac{P(B|A)P(A)}{P(B)}$ — the algebraic backbone of Bayesian filtering, sensor fusion, and probabilistic robot localization (e.g., particle filters, Kalman filters).

**Example**

A robot's LIDAR sensor detects an obstacle with $P(\text{detect}|\text{obstacle}) = 0.95$ (true positive rate) and $P(\text{detect}|\text{no obstacle}) = 0.10$ (false positive rate). Given a prior $P(\text{obstacle}) = 0.3$, Bayes' theorem lets the robot compute the posterior probability of an obstacle actually being present after a detection event.

### Random Variables

A random variable $X$ is a function mapping outcomes in $\Omega$ to real numbers, allowing probabilistic reasoning to be handled with standard mathematical tools rather than raw set operations.

**Key Points**

- **Discrete random variables** take countable values, described by a **probability mass function (PMF)**: $p(x) = P(X=x)$, with $\sum_x p(x) = 1$.
- **Continuous random variables** take values in an interval, described by a **probability density function (PDF)**: $f(x) \geq 0$, with $\int_{-\infty}^{\infty} f(x)\,dx = 1$, and $P(a \leq X \leq b) = \int_a^b f(x)\,dx$. Note that for continuous variables, $P(X=x) = 0$ for any single point $x$; only probabilities over intervals are meaningful.
- **Cumulative distribution function (CDF)**: $F(x) = P(X \leq x)$, defined for both discrete and continuous variables, always non-decreasing and bounded in $[0,1]$.

### Expectation, Variance, and Moments

**Key Points**

- **Expectation (mean)**: $E[X] = \sum_x x\,p(x)$ (discrete) or $\int x f(x)\,dx$ (continuous) — the long-run average value.
- **Linearity of expectation**: $E[aX + bY] = aE[X] + bE[Y]$, which holds regardless of whether $X$ and $Y$ are independent — a frequently exploited simplification in analyzing sums of sensor noise or reward signals.
- **Variance**: $\text{Var}(X) = E[(X-E[X])^2] = E[X^2] - (E[X])^2$, measuring spread around the mean.
- **Standard deviation**: $\sigma = \sqrt{\text{Var}(X)}$, in the same units as $X$, often more interpretable than variance.
- **Covariance**: $\text{Cov}(X,Y) = E[(X-E[X])(Y-E[Y])]$, measuring joint variability; $\text{Cov}(X,Y)=0$ for independent variables (though the converse does not generally hold).
- **Higher moments**: skewness (asymmetry) and kurtosis (tail weight) characterize distribution shape beyond mean and variance.

### Key Probability Distributions in AI/Robotics

**Key Points**

- **Bernoulli/Binomial**: models binary outcomes (sensor trigger/no-trigger) and counts of successes over repeated trials.
- **Gaussian (Normal)**: $f(x) = \frac{1}{\sigma\sqrt{2\pi}}e^{-\frac{(x-\mu)^2}{2\sigma^2}}$. Ubiquitous in robotics for modeling sensor noise, state uncertainty in Kalman filters, and weight initialization/noise in neural networks, largely due to the **Central Limit Theorem**.
- **Multivariate Gaussian**: $f(x) = \frac{1}{\sqrt{(2\pi)^n|\Sigma|}}\exp\left(-\frac{1}{2}(x-\mu)^T\Sigma^{-1}(x-\mu)\right)$, parameterized by mean vector $\mu$ and covariance matrix $\Sigma$ — the core representation of state uncertainty in the Kalman filter and Gaussian Process models.
- **Poisson**: models counts of discrete events in fixed intervals (e.g., photon arrivals in low-light imaging sensors).
- **Uniform**: models complete uncertainty over a bounded range, often used for random initialization or exploration noise in reinforcement learning.
- **Categorical/Multinoulli**: generalizes Bernoulli to $k$ outcomes — the natural distribution for softmax outputs in classification neural networks.

### Central Limit Theorem

**Key Points**

- The CLT states that the sum (or average) of a large number of independent, identically distributed random variables with finite variance converges in distribution to a Gaussian, regardless of the shape of the original distribution.
- This underlies why Gaussian noise models are pervasive in physical sensor systems: aggregate measurement noise from many small independent error sources tends toward normality.
- It also justifies confidence interval estimation from finite sample means in empirical model evaluation.

### Joint, Marginal, and Conditional Distributions

**Key Points**

- **Joint distribution** $p(x,y)$ describes the probability of $X$ and $Y$ occurring together.
- **Marginalization**: $p(x) = \sum_y p(x,y)$ (discrete) or $\int p(x,y)\,dy$ (continuous) — "integrating out" a variable to obtain the distribution of the remaining one(s).
- **Conditional distribution**: $p(x|y) = \frac{p(x,y)}{p(y)}$.
- **Chain rule of probability**: $p(x_1,\ldots,x_n) = p(x_1)\prod_{i=2}^n p(x_i|x_1,\ldots,x_{i-1})$, the factorization underlying autoregressive sequence models and Bayesian network structure.

### Bayesian Inference and Estimation

**Key Points**

- **Prior** $p(\theta)$: belief about a parameter before observing data.
- **Likelihood** $p(D|\theta)$: probability of observed data $D$ given parameter $\theta$.
- **Posterior** $p(\theta|D) \propto p(D|\theta)p(\theta)$: updated belief after observing data, per Bayes' theorem.
- **Maximum Likelihood Estimation (MLE)**: $\hat\theta = \arg\max_\theta p(D|\theta)$, finds parameters that make the observed data most probable, ignoring any prior.
- **Maximum A Posteriori (MAP)**: $\hat\theta = \arg\max_\theta p(D|\theta)p(\theta)$, incorporates prior belief — equivalent to MLE with a regularization term when the prior is Gaussian (L2) or Laplacian (L1).
- In robotics, **Bayesian filters** (Kalman filter, particle filter) recursively apply prediction (using a motion model) and update (using a measurement model and Bayes' rule) steps to estimate robot state under uncertainty.

### Markov Chains and Sequential Processes

**Key Points**

- A **Markov process** satisfies the Markov property: $P(X_{t+1}|X_t, X_{t-1}, \ldots, X_0) = P(X_{t+1}|X_t)$ — the future depends only on the present state, not the full history.
- This assumption underlies **Hidden Markov Models** (used in speech/gesture recognition), **Markov Decision Processes** (the formal framework for reinforcement learning), and robot motion models where the next state depends only on the current state and control input.
- **Transition probabilities** $P(X_{t+1}=j|X_t=i)$ define a transition matrix; the stationary distribution (an eigenvector of that matrix with eigenvalue 1) describes long-run state occupancy.

### Diagram: Bayesian Filtering Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="250" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Bayesian Filtering Cycle (svg_diagram)</text>
<rect x="60" y="80" width="160" height="60" rx="8" fill="#eaf2fb" stroke="#2166ac" stroke-width="1.5" />
<text x="140" y="105" text-anchor="middle" font-size="13" fill="#2166ac">Prior belief</text>
<text x="140" y="122" text-anchor="middle" font-size="12" fill="#2166ac">p(x_t-1 | z_1:t-1)</text>
<rect x="280" y="80" width="160" height="60" rx="8" fill="#fbeaea" stroke="#b2182b" stroke-width="1.5" />
<text x="360" y="105" text-anchor="middle" font-size="13" fill="#b2182b">Prediction step</text>
<text x="360" y="122" text-anchor="middle" font-size="12" fill="#b2182b">motion model p(x_t|x_t-1)</text>
<rect x="280" y="190" width="160" height="60" rx="8" fill="#eafbea" stroke="#2b8a3e" stroke-width="1.5" />
<text x="360" y="215" text-anchor="middle" font-size="13" fill="#2b8a3e">Update step</text>
<text x="360" y="232" text-anchor="middle" font-size="12" fill="#2b8a3e">Bayes rule w/ measurement z_t</text>
<rect x="60" y="190" width="160" height="60" rx="8" fill="#eaf2fb" stroke="#2166ac" stroke-width="1.5" />
<text x="140" y="215" text-anchor="middle" font-size="13" fill="#2166ac">Posterior belief</text>
<text x="140" y="232" text-anchor="middle" font-size="12" fill="#2166ac">p(x_t | z_1:t)</text>
<line x1="220" y1="110" x2="280" y2="110" stroke="#555" stroke-width="2" marker-end="url(#af)" />
<line x1="360" y1="140" x2="360" y2="190" stroke="#555" stroke-width="2" marker-end="url(#af)" />
<line x1="280" y1="220" x2="220" y2="220" stroke="#555" stroke-width="2" marker-end="url(#af)" />
<line x1="140" y1="190" x2="140" y2="140" stroke="#555" stroke-width="2" marker-end="url(#af)" stroke-dasharray="4,3" />
<text x="145" y="165" font-size="11" fill="#555">next timestep</text>
</svg>

### Diagram: Distribution Relationships

```mermaid
flowchart TD
    A["Sample space and events"] --> B["Random variable X"]
    B --> C["Discrete: PMF p(x)"]
    B --> D["Continuous: PDF f(x)"]
    C --> E["CDF F(x) = P(X <= x)"]
    D --> E
    E --> F["Expectation E[X], Variance Var(X)"]
    F --> G["Joint p(x,y) -> Marginal p(x) via sum/integral"]
    G --> H["Conditional p(x|y) = p(x,y)/p(y)"]
    H --> I["Bayes rule: posterior proportional to likelihood times prior"]
```

### Computational Considerations

- Numerical underflow is common when multiplying many small probabilities (e.g., sequence likelihoods); computations are typically performed in log-space (log-likelihoods, log-sum-exp) to maintain numerical stability.
- Sampling-based methods (Monte Carlo, Markov Chain Monte Carlo, particle filters) approximate distributions that lack closed-form solutions, trading exactness for tractability in high-dimensional or non-Gaussian state spaces.
- [Unverified] Convergence rates and required sample counts for MCMC and particle filter methods are problem-specific and depend heavily on the dimensionality and multimodality of the target distribution.

**Related Topics**

- Kalman filters and Extended/Unscented Kalman filters for robot state estimation
- Particle filters and Monte Carlo localization
- Hidden Markov Models and the Viterbi algorithm
- Markov Decision Processes and reinforcement learning foundations
- Information theory: entropy, KL divergence, mutual information
- Gaussian Processes for regression and uncertainty quantification
- Maximum likelihood vs. Bayesian parameter estimation in machine learning
- Monte Carlo methods and importance sampling