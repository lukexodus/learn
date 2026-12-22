## Statistics and Estimation Fundamentals


### Overview and Role in CPS

A Cyber-Physical System (CPS) learns about the physical world only through imperfect measurements. Statistics turns finite, noisy data into summaries, decisions, and uncertainty bounds. **Estimation theory** turns data into numerical values for unknown quantities: parameters of a model, the current state of a process, or a sensor's bias.

| CPS task | Statistical tool |
| --- | --- |
| Characterizing sensor data and finding outliers | Descriptive and robust statistics |
| Reporting a measurement with error bars | Confidence intervals, measurement uncertainty (GUM) |
| Deciding whether a change or fault is real | Hypothesis tests, power analysis, control charts |
| Calibrating sensors and digital twin parameters | Maximum likelihood, least squares, Bayesian estimation |
| Tracking hidden states from streaming data | Recursive least squares, Kalman filtering |
| Combining redundant sensors | Inverse-variance weighting, sensor fusion |
| Judging model and filter quality | Residual analysis, information criteria, cross-validation |

```mermaid
flowchart TD
    A["Raw sensor data"] --> B["Clean and summarize: robust statistics, outlier screening"]
    B --> C["Choose model structure"]
    C --> D["Estimate: MLE, least squares, Bayes, Kalman"]
    D --> E["Diagnose: residuals, whiteness, NIS/NEES"]
    E -->|"model inadequate"| C
    E -->|"adequate"| F["Quantify uncertainty: CI, covariance, bootstrap"]
    F --> G["Decide: alarm, recalibrate, control action"]
    G --> H["New data"]
    H --> B
```

### Descriptive Statistics

For samples $x_1,\dots,x_N$:

$$\bar x=\frac1N\sum_{i=1}^Nx_i,\qquad s^2=\frac1{N-1}\sum_{i=1}^N(x_i-\bar x)^2,\qquad s=\sqrt{s^2}$$

The divisor $N-1$ (Bessel's correction) makes $s^2$ an unbiased estimator of the population variance for i.i.d. data.

**Shape and location measures**

- **Median:** the middle value, insensitive to extreme readings.
- **Quantiles and interquartile range (IQR):** $\mathrm{IQR}=Q_3-Q_1$.
- **Skewness:** $\frac1N\sum\left(\frac{x_i-\bar x}{s}\right)^3$ measures asymmetry.
- **Excess kurtosis:** $\frac1N\sum\left(\frac{x_i-\bar x}{s}\right)^4-3$ measures tail weight (zero for a Gaussian).
- **Sample covariance matrix** for vector data: $\hat\Sigma=\frac1{N-1}\sum(x_i-\bar x)(x_i-\bar x)^\top$, and correlation $r_{jk}=\hat\Sigma_{jk}/(s_js_k)$.

**Robust statistics.** A single spike can distort the mean and standard deviation but barely moves the median. The **median absolute deviation** $\mathrm{MAD}=\mathrm{median}(\lvert x_i-\mathrm{median}(x)\rvert)$ gives a robust scale estimate $\hat\sigma\approx1.4826\,\mathrm{MAD}$ that is consistent with the standard deviation for Gaussian data. Common outlier screens:

- Tukey fences: flag values outside $[Q_1-1.5\,\mathrm{IQR},\ Q_3+1.5\,\mathrm{IQR}]$.
- Robust z-score: flag $\lvert x_i-\mathrm{median}\rvert/(1.4826\,\mathrm{MAD})>3$ to $3.5$ (a rule of thumb).
- The median is less efficient than the mean for Gaussian data (asymptotic relative efficiency $2/\pi\approx0.64$), which is the price for robustness.

**Example: A spike in a sensor log.** Readings: $9.9,\ 10.1,\ 10.0,\ 10.2,\ 9.8,\ 10.0,\ 10.1,\ 15.0$.

| Statistic | Value |
| --- | --- |
| Mean | 10.64 |
| Sample standard deviation | 1.77 |
| Median | 10.05 |
| MAD-based $\hat\sigma$ | 0.148 |
| Robust z-score of 15.0 | about 33 |

The mean and standard deviation are dominated by the spike, while median and MAD describe the healthy readings. The spike is unmistakably flagged.

**Streaming statistics.** Edge devices often cannot store all data. **Welford's algorithm** updates the mean and sum of squared deviations in a numerically stable single pass: for each new $x_k$, set $\delta=x_k-\bar x_{k-1}$, $\bar x_k=\bar x_{k-1}+\delta/k$, and $M_{2,k}=M_{2,k-1}+\delta\,(x_k-\bar x_k)$. Then $s^2=M_{2,N}/(N-1)$.

### Sampling Distributions and Confidence Intervals

An estimate computed from a random sample is itself random. Its distribution over repeated experiments is the **sampling distribution**.

For Gaussian data with unknown variance:

$$t=\frac{\bar x-\mu}{s/\sqrt N}\sim t_{N-1},\qquad \frac{(N-1)s^2}{\sigma^2}\sim\chi^2_{N-1}$$

where $t_{N-1}$ is Student's $t$ distribution with $N-1$ degrees of freedom and $\chi^2_{N-1}$ is the chi-square distribution. By the Central Limit Theorem, $\bar x$ is approximately Gaussian for large $N$ even when the data are not.

**Confidence interval for a mean** (level $1-\alpha$):

$$\bar x\pm t_{1-\alpha/2,\,N-1}\,\frac s{\sqrt N}$$

**Example.** $N=25$ readings with $\bar x=10.2$ and $s=0.5$. With $t_{0.975,24}\approx2.064$, the half-width is $2.064\times0.5/5=0.206$, giving the 95% interval $[9.994,\ 10.406]$.

**Interpretation.** A 95% confidence interval is produced by a procedure that covers the true parameter in 95% of repeated experiments. It does not state that the parameter lies in a specific computed interval with probability 0.95.

**Interval for a variance:** $\left[\dfrac{(N-1)s^2}{\chi^2_{1-\alpha/2,\,N-1}},\ \dfrac{(N-1)s^2}{\chi^2_{\alpha/2,\,N-1}}\right]$, which is valid for Gaussian data and sensitive to non-Gaussian tails.

**Sample size for a target precision.** To estimate a mean within margin $E$ using known (or estimated) $\sigma$: $N\ge(z_{1-\alpha/2}\,\sigma/E)^2$. For $\sigma=0.5$, $E=0.1$, and 95% confidence, $N\ge(1.96\times5)^2=96.04$, so 97 samples.

### Hypothesis Testing

A **hypothesis test** compares a null hypothesis $H_0$ (no effect, healthy) with an alternative $H_1$. A test statistic is computed and compared with a threshold chosen to bound the type I error.

- **Type I error ($\alpha$):** rejecting $H_0$ when true (false alarm).
- **Type II error ($\beta$):** failing to reject $H_0$ when $H_1$ is true (missed detection).
- **Power:** $1-\beta$.
- **p-value:** the probability, assuming $H_0$, of obtaining a statistic at least as extreme as the observed one. It is not the probability that $H_0$ is true.

**Common tests**

| Situation | Test |
| --- | --- |
| Mean of one sample vs. a reference | One-sample $t$ test |
| Two independent groups (for example two machines) | Two-sample (Welch) $t$ test |
| Before/after on the same units (controller change) | Paired $t$ test |
| Variance comparison | $F$ test (sensitive to non-Gaussianity) |
| Distribution shape | Kolmogorov-Smirnov, Shapiro-Wilk, chi-square goodness of fit |
| Non-Gaussian or ordinal data | Mann-Whitney $U$, Wilcoxon signed-rank |
| Several groups | Analysis of variance (ANOVA) |

**Sample size for a mean-shift test.** To detect a shift $\delta$ with significance $\alpha$ and power $1-\beta$ (two-sided, known $\sigma$):

$$N\approx\left(\frac{(z_{1-\alpha/2}+z_{1-\beta})\,\sigma}{\delta}\right)^2$$

For $\delta=0.2$, $\sigma=0.5$, $\alpha=0.05$, and power 0.8: $N\approx\left(\frac{2.80\times0.5}{0.2}\right)^2\approx49.1$, so 50 samples.

**Multiple testing.** Monitoring $m$ signals at level $\alpha$ each raises the chance of at least one false alarm to $1-(1-\alpha)^m$. Bonferroni correction uses $\alpha/m$ per test. Controlling the false discovery rate (Benjamini-Hochberg) is less conservative.

**Statistical process monitoring.** A Shewhart $\bar X$ chart flags subgroup means outside $\mu\pm3\sigma/\sqrt n$. For Gaussian data the false alarm rate is about 0.27% per point, an average run length of about 370 samples between false alarms. **CUSUM** ($S_k=\max(0,\,S_{k-1}+(x_k-\mu_0)-\kappa)$) and **EWMA** charts detect small persistent shifts faster than Shewhart charts.

### Estimation Theory

An **estimator** $\hat\theta=g(x_1,\dots,x_N)$ is a function of the data used to approximate an unknown parameter $\theta$.

#### Quality Criteria

- **Bias:** $b=\mathbb E[\hat\theta]-\theta$. An estimator is unbiased if $b=0$.
- **Variance:** $\mathrm{Var}(\hat\theta)$.
- **Mean squared error:** $\mathrm{MSE}=\mathrm{Var}(\hat\theta)+b^2$. A small bias can be worthwhile if it reduces variance (bias-variance tradeoff).
- **Consistency:** $\hat\theta\to\theta$ as $N\to\infty$.
- **Efficiency:** attaining the smallest possible variance among a class of estimators.
- **Sufficiency:** a statistic that captures all information in the data about $\theta$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 250" width="400" height="250" role="img">
<title>Bias-variance tradeoff versus model complexity (svg_diagram)</title>
<text x="200" y="16" text-anchor="middle" font-size="13" fill="currentColor">Bias-variance tradeoff (svg_diagram)</text>
<line x1="40" y1="220" x2="370" y2="220" stroke="currentColor" stroke-width="1" />
<line x1="40" y1="220" x2="40" y2="50" stroke="currentColor" stroke-width="1" />
<polyline fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,3" points="40,80 72,106.6 104,130.4 136,151.4 168,169.6 200,185 232,197.6 264,207.4 296,214.4 328,218.6 360,220" />
<polyline fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="2,3" points="40,220 72,218.6 104,214.4 136,207.4 168,197.6 200,185 232,169.6 264,151.4 296,130.4 328,106.6 360,80" />
<polyline fill="none" stroke="currentColor" stroke-width="2.5" points="40,80 72,105.2 104,124.8 136,138.8 168,147.2 200,150 232,147.2 264,138.8 296,124.8 328,105.2 360,80" />
<line x1="200" y1="150" x2="200" y2="220" stroke="currentColor" stroke-width="0.8" stroke-dasharray="3,3" />
<text x="48" y="72" font-size="11" fill="currentColor">bias squared</text>
<text x="290" y="72" font-size="11" fill="currentColor">variance</text>
<text x="200" y="140" text-anchor="middle" font-size="11" fill="currentColor">total error</text>
<text x="200" y="236" text-anchor="middle" font-size="11" fill="currentColor">model complexity (optimal near the minimum of total error)</text>
<text x="14" y="140" font-size="11" fill="currentColor" transform="rotate(-90 14,140)">error</text>
</svg>

#### Maximum Likelihood Estimation

The **likelihood** is the probability (density) of the observed data viewed as a function of $\theta$: $L(\theta)=\prod_if(x_i;\theta)$. The **maximum likelihood estimate (MLE)** maximizes it, usually via the log-likelihood $\ell(\theta)=\sum_i\ln f(x_i;\theta)$ by solving $\partial\ell/\partial\theta=0$.

**Examples**

- Gaussian mean: $\hat\mu=\bar x$. The Gaussian variance MLE is $\hat\sigma^2=\frac1N\sum(x_i-\bar x)^2$, which is biased low by the factor $(N-1)/N$.
- Exponential lifetimes with rate $\lambda$: $\hat\lambda=N/\sum x_i=1/\bar x$.
- Bernoulli success probability: $\hat p=k/N$ for $k$ successes in $N$ trials.
- Linear model with Gaussian noise: MLE equals least squares (below).

**Asymptotic properties.** Under regularity conditions, the MLE is consistent, asymptotically unbiased, asymptotically Gaussian, and asymptotically efficient: $\hat\theta\approx\mathcal N(\theta,\ I(\theta)^{-1})$, where $I(\theta)$ is the Fisher information.

#### Fisher Information and the Cramér-Rao Bound

The **Fisher information** measures how sharply the likelihood depends on $\theta$:

$$I(\theta)=-\mathbb E\left[\frac{\partial^2\ell}{\partial\theta^2}\right]$$

The **Cramér-Rao lower bound (CRLB)** states that any unbiased estimator (under regularity conditions) has $\mathrm{Var}(\hat\theta)\ge1/I(\theta)$. For vector parameters, $\mathrm{Cov}(\hat\theta)\succeq I(\theta)^{-1}$. For $N$ i.i.d. Gaussian samples with known $\sigma^2$, $I(\mu)=N/\sigma^2$, so the sample mean attains the bound $\sigma^2/N$. The CRLB provides a benchmark: if a practical estimator's variance is far above the bound, a better estimator may exist.

#### Method of Moments

Equate sample moments to theoretical moments and solve for parameters. It is simple and often used as an initial guess for iterative MLE, though it is generally less efficient.

#### Bayesian Estimation

Bayesian estimation treats $\theta$ as random with a prior $p(\theta)$ and updates via Bayes' rule:

$$p(\theta\mid x)\propto p(x\mid\theta)\,p(\theta)$$

Common point estimates: the posterior mean (minimum mean squared error, MMSE) and the **maximum a posteriori (MAP)** value. For a Gaussian prior and Gaussian noise, MAP equals regularized least squares.

**Gaussian-Gaussian conjugate update.** With prior $\theta\sim\mathcal N(\mu_0,\sigma_0^2)$ and $N$ measurements of variance $\sigma^2$ with mean $\bar x$:

$$\frac1{\sigma_{post}^2}=\frac1{\sigma_0^2}+\frac N{\sigma^2},\qquad \mu_{post}=\sigma_{post}^2\left(\frac{\mu_0}{\sigma_0^2}+\frac{N\bar x}{\sigma^2}\right)$$

Precisions (inverse variances) add. **Example:** prior $\mathcal N(0,\,4)$, noise variance 1, $N=4$, $\bar x=2$. Posterior precision $=0.25+4=4.25$, so $\sigma_{post}^2\approx0.235$ and $\mu_{post}=\frac{8}{4.25}\approx1.88$. The estimate is pulled slightly toward the prior mean and the posterior is narrower than either source alone.

### Linear Estimation and Least Squares

For the linear measurement model $y=H\theta+v$ with $y\in\mathbb R^N$, design matrix $H\in\mathbb R^{N\times p}$ (full column rank), and zero-mean noise $v$ with covariance $\sigma^2I$:

$$\hat\theta=\arg\min_\theta\lVert y-H\theta\rVert^2=(H^\top H)^{-1}H^\top y$$

The solution satisfies the **normal equations** $H^\top H\hat\theta=H^\top y$. Geometrically, $H\hat\theta$ is the orthogonal projection of $y$ onto the column space of $H$.

**Statistical properties**

- $\hat\theta$ is unbiased, with $\mathrm{Cov}(\hat\theta)=\sigma^2(H^\top H)^{-1}$.
- An unbiased noise variance estimate is $s^2=\mathrm{SSE}/(N-p)$ with $\mathrm{SSE}=\lVert y-H\hat\theta\rVert^2$.
- **Gauss-Markov theorem:** among linear unbiased estimators, least squares has minimum variance (BLUE) when the noise is uncorrelated with equal variances.
- **Weighted least squares** for noise covariance $R$: $\hat\theta=(H^\top R^{-1}H)^{-1}H^\top R^{-1}y$ is the BLUE for correlated or unequal noise, and equals the MLE for Gaussian noise.
- Under Gaussian noise, least squares attains the Cramér-Rao bound.

**Numerical practice.** Forming $H^\top H$ squares the condition number. Solvers based on QR or singular value decomposition (SVD) are more numerically stable. Nearly collinear columns produce large variances (poor identifiability). **Ridge regression** $\hat\theta=(H^\top H+\lambda I)^{-1}H^\top y$ trades a little bias for much lower variance.

**Example: Calibrating a linear sensor** $y=ax+b$ from four reference points.

| $x$ | 0 | 1 | 2 | 3 |
| --- | --- | --- | --- | --- |
| $y$ | 0.1 | 1.9 | 4.1 | 5.9 |

With $\sum x=6$, $\sum y=12$, $\sum x^2=14$, $\sum xy=27.8$ and $S_{xx}=\sum(x-\bar x)^2=5$:

$$\hat a=\frac{4(27.8)-6(12)}{4(14)-36}=1.96,\qquad \hat b=\frac{12-1.96\times6}{4}=0.06$$

Residuals are $0.04,\ -0.12,\ 0.12,\ -0.04$, so $\mathrm{SSE}=0.032$, $s^2=0.032/2=0.016$ ($s\approx0.126$), and $\mathrm{se}(\hat a)=\sqrt{s^2/S_{xx}}=\sqrt{0.0032}\approx0.057$.

**Recursive least squares (RLS).** For streaming data with regressor $\phi_k$ and forgetting factor $\lambda\in(0,1]$:

$$K_k=\frac{P_{k-1}\phi_k}{\lambda+\phi_k^\top P_{k-1}\phi_k},\quad \hat\theta_k=\hat\theta_{k-1}+K_k\left(y_k-\phi_k^\top\hat\theta_{k-1}\right),\quad P_k=\frac1\lambda\left(P_{k-1}-K_k\phi_k^\top P_{k-1}\right)$$

With $\lambda=1$ and a large initial $P_0$, RLS reproduces batch least squares. Choosing $\lambda<1$ discounts old data and tracks slowly drifting parameters (for example wear or temperature-dependent gain), at the cost of higher variance.

**Nonlinear least squares.** For models $y=h(\theta)+v$ (for example a digital twin simulator), minimize $\tfrac12\lVert r(\theta)\rVert^2$ with residual $r=y-h(\theta)$. **Gauss-Newton** iterates $\delta=-(J^\top J)^{-1}J^\top r$ where $J$ is the Jacobian (matrix of partial derivatives) of the residual, and **Levenberg-Marquardt** adds damping: $(J^\top J+\mu I)\delta=-J^\top r$. Results depend on initialization and can converge to local minima.

### State Estimation: The Kalman Filter

Many CPS quantities (position, temperature field, battery state of charge) are hidden **states** that evolve in time. The standard discrete-time model is

$$x_{k+1}=Ax_k+Bu_k+w_k,\ \ w_k\sim\mathcal N(0,Q);\qquad y_k=Hx_k+v_k,\ \ v_k\sim\mathcal N(0,R)$$

The **Kalman filter** is the recursive minimum-variance estimator for this linear model:

**Predict:**

$$\hat x_k^-=A\hat x_{k-1}+Bu_{k-1},\qquad P_k^-=AP_{k-1}A^\top+Q$$

**Update:**

$$K_k=P_k^-H^\top(HP_k^-H^\top+R)^{-1},\quad \hat x_k=\hat x_k^-+K_k\nu_k,\quad P_k=(I-K_kH)P_k^-,\quad \nu_k=y_k-H\hat x_k^-$$

The **innovation** $\nu_k$ has covariance $S_k=HP_k^-H^\top+R$. The filter is the best linear estimator in the mean-square sense for any noise distribution with these covariances, and the overall optimal estimator when the noise is Gaussian.

**Worked scalar step.** Prior $\hat x=0$, $P=1$, measurement $y=1$, $H=1$, $R=1$: $K=0.5$, $\hat x=0.5$, and $P=0.5$. The gain weighs the prediction against the sensor by their variances.

**Tuning and diagnosis**

- Large $Q$ or small $R$ makes the filter trust measurements and respond fast but noisily, while small $Q$ or large $R$ gives smooth but sluggish estimates.
- **Consistency checks:** innovations should be zero-mean and white, the normalized innovation squared $\nu_k^\top S_k^{-1}\nu_k$ should average $\dim(y)$ (chi-square distributed), and in simulation the normalized estimation error squared (NEES) should average $\dim(x)$.
- Numerically robust implementations use the Joseph form for the covariance update, $P=(I-KH)P^-(I-KH)^\top+KRK^\top$, or square-root factorizations.

**Nonlinear extensions** (the Jacobian $F=\partial f/\partial x$ and $H=\partial h/\partial x$ are evaluated at the current estimate for the Extended Kalman Filter (EKF)):

| Filter | Idea | Typical use |
| --- | --- | --- |
| EKF | Linearize $f,h$ about the estimate | Mildly nonlinear systems |
| Unscented Kalman Filter (UKF) | Propagate deterministic sigma points | Stronger nonlinearity, no Jacobians |
| Particle filter | Weighted random samples of the posterior | Multimodal or strongly non-Gaussian problems |

### Sensor Fusion and Measurement Uncertainty

**Inverse-variance weighting.** Independent unbiased measurements $z_i$ of the same quantity with variances $\sigma_i^2$ combine as

$$\hat x=\frac{\sum_iz_i/\sigma_i^2}{\sum_i1/\sigma_i^2},\qquad \mathrm{Var}(\hat x)=\frac1{\sum_i1/\sigma_i^2}$$

**Example.** Sensor 1: $z_1=10.0$, $\sigma_1^2=4$. Sensor 2: $z_2=9.0$, $\sigma_2^2=1$. Weights $0.25$ and $1$ give $\hat x=\frac{2.5+9}{1.25}=9.2$ with variance $0.8$, lower than either sensor alone. The result assumes unbiased, independent errors, and correlated errors require the full covariance form.

**Uncertainty evaluation (GUM approach).** The Guide to the Expression of Uncertainty in Measurement distinguishes:

- **Type A** uncertainty from statistical analysis of repeated observations, for example $u=s/\sqrt N$.
- **Type B** uncertainty from other information (calibration certificates, manufacturer specifications, resolution). For a uniform (rectangular) distribution with half-width $a$, $u=a/\sqrt3$. A digital display with resolution $\delta$ gives $u=\delta/(2\sqrt3)$.

For a result $y=f(x_1,\dots,x_n)$ with uncorrelated inputs, the combined standard uncertainty is

$$u_c(y)=\sqrt{\sum_i\left(\frac{\partial f}{\partial x_i}\right)^2u^2(x_i)}$$

An expanded uncertainty $U=k\,u_c$ with coverage factor $k=2$ corresponds to roughly 95% coverage when the output distribution is close to Gaussian. **Accuracy** (closeness to the true value, limited by bias) and **precision** (repeatability, limited by variance) are different properties, and calibration addresses bias while averaging addresses variance.

### Model Assessment and Selection

**Residual analysis.** Residuals $e_i=y_i-\hat y_i$ should look like uncorrelated noise with constant variance.

- Plot residuals against time, fitted values, and inputs, and look for trends or funnels.
- For $N$ residuals from white noise, sample autocorrelations should fall within about $\pm1.96/\sqrt N$ at 95% of lags. The Ljung-Box test checks whiteness across several lags jointly.
- Q-Q plots and the Shapiro-Wilk test assess Gaussianity.

**Goodness of fit.** The coefficient of determination is $R^2=1-\mathrm{SSE}/\mathrm{SST}$. It never decreases when parameters are added, so adjusted $R^2$ or information criteria are preferred for comparison.

**Information criteria** balance fit and complexity for $k$ parameters, $N$ samples, and maximized likelihood $\hat L$:

$$\mathrm{AIC}=2k-2\ln\hat L,\qquad \mathrm{BIC}=k\ln N-2\ln\hat L$$

Lower is better. BIC penalizes complexity more heavily for large $N$.

**Cross-validation.** Estimate out-of-sample error by holding out data. For time series, use forward-chaining (train on the past, test on the future) rather than random shuffling, because random splits leak temporal correlation and give optimistic errors.

**Identifiability.** A parameter is practically identifiable only if the data are informative about it. Signs of trouble include very large confidence intervals, an ill-conditioned $H^\top H$ (or $J^\top J$), and strongly correlated parameter estimates.

### Time-Series Statistics

For a stationary series (constant mean and autocovariance depending only on lag), the sample autocorrelation at lag $m$ is $r[m]=\frac{\sum_{k}(x_k-\bar x)(x_{k+m}-\bar x)}{\sum_k(x_k-\bar x)^2}$.

- For an AR(1) model $x_k=\phi x_{k-1}+w_k$, the Yule-Walker estimate is $\hat\phi=r[1]$.
- **Serial correlation reduces effective sample size.** For an AR(1) series with correlation $\phi$, the variance of the sample mean is inflated by about $(1+\phi)/(1-\phi)$ relative to the i.i.d. case, so standard errors and confidence intervals computed as if samples were independent are too optimistic.
- Trends and seasonality should be removed (differencing, detrending) before applying stationary-process tools.
- **Change-point detection** (CUSUM, likelihood ratio tests) locates the time at which the statistics of a signal shift, for example at the onset of a fault.

### Resampling: The Bootstrap

The **bootstrap** approximates the sampling distribution of an estimator when no formula is available. Resample the data with replacement $B$ times (typically 1,000 or more), compute the estimator on each resample, and use the spread of the results.

- **Percentile interval:** the 2.5th and 97.5th percentiles of the bootstrap estimates give an approximate 95% interval.
- It works for medians, ratios, and complex pipelines.
- For dependent data use a **block bootstrap** that resamples contiguous blocks to preserve correlation.
- It can perform poorly for very small samples and for extreme statistics such as the maximum.

### Applications in CPS and Industry 4.0

- **Sensor calibration:** least squares against reference standards, with parameter covariances to report calibration uncertainty.
- **Soft sensors and digital twin calibration:** nonlinear least squares or Bayesian calibration of model parameters from operating data, with identifiability checks.
- **Predictive maintenance:** health indicators (vibration RMS, temperature residuals) tracked with confidence bands and CUSUM change detection, with thresholds set from false alarm targets.
- **Controller A/B comparison:** paired tests on cycle-time or energy metrics, sized with a power analysis before the trial.
- **Multi-sensor fusion and state estimation:** inverse-variance combination for static quantities and Kalman-type filters for dynamic states.
- **Quality control:** capability indices and control charts with limits estimated from in-control data.
- **Data quality:** robust outlier screening at the edge before data reach analytics pipelines.

### Python Implementation

The code below fits a calibration line with parameter uncertainty, runs a recursive least squares estimator, computes a $t$-based confidence interval and a power-based sample size, screens outliers robustly, and evaluates fusion and Bayesian updates. Behavior and printed digits may vary with library versions.

```python
import numpy as np
from scipy import stats

# ---------- 1. Least squares calibration: y = a x + b ----------
x = np.array([0.0, 1.0, 2.0, 3.0])
y = np.array([0.1, 1.9, 4.1, 5.9])
H = np.column_stack([x, np.ones_like(x)])
theta, *_ = np.linalg.lstsq(H, y, rcond=None)
resid = y - H @ theta
dof = len(y) - H.shape[1]
s2 = resid @ resid / dof
cov = s2 * np.linalg.inv(H.T @ H)
print("slope, intercept:", np.round(theta, 4))
print("s =", round(float(np.sqrt(s2)), 4), " se(slope) =", round(float(np.sqrt(cov[0, 0])), 4))

# ---------- 2. Recursive least squares (same data) ----------
th = np.zeros(2)
P = 1e6 * np.eye(2)
lam = 1.0
for xi, yi in zip(x, y):
    phi = np.array([xi, 1.0])
    K = P @ phi / (lam + phi @ P @ phi)
    th = th + K * (yi - phi @ th)
    P = (P - np.outer(K, phi @ P)) / lam
print("RLS estimate:", np.round(th, 4))

# ---------- 3. t-based 95% confidence interval ----------
n, xbar, s = 25, 10.2, 0.5
tcrit = stats.t.ppf(0.975, n - 1)
half = tcrit * s / np.sqrt(n)
print(f"t = {tcrit:.3f}, CI = [{xbar - half:.3f}, {xbar + half:.3f}]")

# ---------- 4. Sample size for detecting a 0.2 shift ----------
za, zb = stats.norm.ppf(0.975), stats.norm.ppf(0.80)
n_req = ((za + zb) * 0.5 / 0.2) ** 2
print("required N =", int(np.ceil(n_req)))

# ---------- 5. Robust outlier screening ----------
data = np.array([9.9, 10.1, 10.0, 10.2, 9.8, 10.0, 10.1, 15.0])
med = np.median(data)
mad_sigma = stats.median_abs_deviation(data, scale="normal")
print(f"mean={data.mean():.4f}, median={med:.2f}, "
      f"MAD-sigma={mad_sigma:.4f}, std={data.std(ddof=1):.3f}")
print("robust z of 15.0:", round(float((15.0 - med) / mad_sigma), 1))

# ---------- 6. Inverse-variance fusion and Gaussian posterior ----------
var = np.array([4.0, 1.0]); z = np.array([10.0, 9.0])
w = 1 / var
print("fused:", round(float((w * z).sum() / w.sum()), 3), " var:", round(float(1 / w.sum()), 3))

prior_var, noise_var, N, xb = 4.0, 1.0, 4, 2.0
prec = 1 / prior_var + N / noise_var
print("posterior mean:", round((N * xb / noise_var) / prec, 4), " var:", round(1 / prec, 4))
```

**Output**

Expected values are approximate:

```text
slope, intercept: [1.96 0.06]
s = 0.1265  se(slope) = 0.0566
RLS estimate: [1.96 0.06]
t = 2.064, CI = [9.994, 10.406]
required N = 50
mean=10.6375, median=10.05, MAD-sigma=0.1483, std=1.767
robust z of 15.0: 33.4
fused: 9.2  var: 0.8
posterior mean: 1.8824  var: 0.2353
```

### Common Pitfalls

- **Treating a p-value as the probability that the hypothesis is true**, or treating "not significant" as proof of no effect (the test may simply lack power).
- **Reporting only means without uncertainty**, or interpreting a confidence interval as a probability statement about a fixed interval.
- **Assuming i.i.d. samples** for time-correlated sensor data, which understates standard errors.
- **Relying on the mean and standard deviation** for data with outliers or heavy tails. Use robust statistics or a heavy-tailed noise model.
- **Ignoring bias.** Averaging reduces random error but does not remove systematic error such as offset or drift.
- **Fitting too many parameters** for the data, causing overfitting and poor identifiability.
- **Random shuffling cross-validation** on time series.
- **Mis-specified noise covariances** in Kalman filtering, giving overconfident or sluggish estimates. Check innovations for whiteness and consistency.
- **Forming normal equations** for ill-conditioned problems instead of using QR or SVD.
- **Using the biased variance estimator** (divisor $N$) where an unbiased one (divisor $N-1$) is intended, or the reverse for MLE.
- **Multiple comparisons** without correction when monitoring many signals.
- **Extrapolating fitted models** outside the range of the calibration data.
- **Confusing the sensor resolution with accuracy**: a display with more digits is not necessarily more accurate.

**Key Points**

- Descriptive and robust statistics summarize data and screen outliers, and MAD-based scale estimates resist contamination.
- Estimates are random. Confidence intervals, standard errors, and the bootstrap quantify that randomness, and standard errors shrink as $1/\sqrt N$ for independent data.
- Estimators are judged by bias, variance, MSE, consistency, and efficiency. The Cramér-Rao bound gives a variance benchmark for unbiased estimators.
- Maximum likelihood is the general-purpose estimation method. Under Gaussian noise it equals least squares, and it is asymptotically efficient.
- Bayesian estimation combines prior knowledge with data, and for Gaussian models precisions add.
- Least squares has closed-form solutions and covariances. Weighted least squares is the BLUE for known noise covariance, and RLS supports streaming and drifting parameters.
- The Kalman filter recursively estimates dynamic states, and its innovations provide built-in consistency and fault-detection checks.
- Sensor fusion by inverse-variance weighting lowers variance, but only if errors are independent and unbiased.
- Hypothesis tests and control charts convert statistical evidence into decisions, and power analysis sets the data needed.
- Model diagnostics, information criteria, and time-aware validation guard against overfitting and misspecification.

**Conclusion**

Statistics and estimation supply the quantitative link between noisy measurements and trustworthy decisions in CPS. Choosing the right estimator (least squares, maximum likelihood, Bayesian, or Kalman), quantifying its uncertainty, and testing its assumptions are what make calibrated sensors, reliable digital twins, credible fault alarms, and well-founded control changes possible. Every estimate should travel with an uncertainty statement and a check that the model assumptions actually hold.

**Related Topics**

- Nonlinear and non-Gaussian filtering (EKF, UKF, particle filters, smoothing)
- System identification (ARX and state-space models, subspace methods, experiment design)
- Bayesian inference and probabilistic programming (MCMC, variational inference)
- Statistical learning and anomaly detection for condition monitoring
- Remaining useful life estimation and survival analysis
- Design of experiments (factorial designs, optimal input design)
- Multivariate statistical process monitoring (PCA, Hotelling's T-squared)
- Robust estimation (M-estimators, RANSAC) and outlier-resistant filtering
- Metrology and calibration standards (GUM, traceability, Allan variance)
- Distributed and decentralized estimation across sensor networks
- Statistical model checking and verification of stochastic CPS