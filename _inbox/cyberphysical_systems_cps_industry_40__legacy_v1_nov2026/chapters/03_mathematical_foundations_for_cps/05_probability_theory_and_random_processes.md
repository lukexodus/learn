## Probability Theory and Random Processes

<syllabot_broad_topic/>

### Overview and Role in CPS

Cyber-Physical Systems (CPS) operate in uncertain environments. Sensors are noisy, components fail at random times, network packets arrive irregularly, workloads fluctuate, and physical models are only approximately known. Probability theory supplies the formal language for quantifying this uncertainty, and random processes extend it to quantities that evolve in time.

| CPS task | Probabilistic tool |
| --- | --- |
| Sensor noise modeling and fusion | Gaussian random variables, covariance, Bayesian updating |
| State estimation (Kalman filtering) | Conditional Gaussians, recursive Bayesian estimation |
| Predictive maintenance and reliability | Lifetime distributions, hazard rates, Weibull models |
| Fault detection and quality control | Hypothesis testing, control charts, CUSUM |
| Uncertainty propagation in digital twins | Delta method, Monte Carlo simulation |
| Machine availability and queues | Markov chains, Poisson processes, queueing models |
| Noise in dynamical models | White noise, stochastic differential equations, power spectral density |

```mermaid
flowchart TD
    A["Probability spaces and axioms"] --> B["Random variables and distributions"]
    B --> C["Expectation, covariance, Gaussian models"]
    C --> D["Limit theorems and inequalities"]
    B --> E["Random processes: stationarity, PSD, Markov, Poisson"]
    E --> F["Stochastic differential equations and noise models"]
    C --> G["Estimation: MLE, Bayes, Kalman filter"]
    F --> G
    E --> H["Reliability and queueing"]
    D --> I["Monte Carlo and uncertainty quantification"]
    G --> J["CPS: sensor fusion, digital twins, fault detection"]
    H --> J
    I --> J
```

### Probability Foundations

#### Axioms

A **probability space** $(\Omega,\mathcal F,P)$ consists of a sample space $\Omega$ (all possible outcomes), a collection of events $\mathcal F$, and a probability measure $P$ satisfying Kolmogorov's axioms:

1. $P(A)\ge0$ for every event $A$.
2. $P(\Omega)=1$.
3. For mutually exclusive events, $P\left(\bigcup_iA_i\right)=\sum_iP(A_i)$ (countable additivity).

Useful consequences: $P(A^c)=1-P(A)$ and $P(A\cup B)=P(A)+P(B)-P(A\cap B)$.

#### Conditional Probability, Independence, and Bayes' Theorem

$$P(A\mid B)=\frac{P(A\cap B)}{P(B)},\qquad P(B)>0$$

Events are **independent** if $P(A\cap B)=P(A)P(B)$. The **law of total probability** for a partition $\{B_i\}$ is $P(A)=\sum_iP(A\mid B_i)P(B_i)$, and **Bayes' theorem** reverses conditioning:

$$P(B_i\mid A)=\frac{P(A\mid B_i)\,P(B_i)}{\sum_jP(A\mid B_j)\,P(B_j)}$$

**Example: Alarm from a fault detector.** Suppose 1% of machines have a developing fault ($P(F)=0.01$). The detector raises an alarm with probability 0.95 when a fault exists and with probability 0.05 when there is none.

$$P(F\mid\text{alarm})=\frac{0.95\times0.01}{0.95\times0.01+0.05\times0.99}=\frac{0.0095}{0.0590}\approx0.161$$

Only about 16% of alarms correspond to real faults, because the fault is rare. This **base-rate effect** strongly influences alarm design and maintenance policy.

### Random Variables and Distributions

A **random variable** $X$ maps outcomes to numbers. It is described by its **cumulative distribution function** $F_X(x)=P(X\le x)$ and by either a **probability mass function** (discrete) or a **probability density function** $f_X(x)=F_X'(x)$ (continuous).

**Expectation, variance, and covariance**

$$\mathbb E[X]=\int x\,f_X(x)\,dx,\qquad \mathrm{Var}(X)=\mathbb E\left[(X-\mathbb E[X])^2\right]=\mathbb E[X^2]-(\mathbb E[X])^2$$



$$\mathrm{Cov}(X,Y)=\mathbb E[(X-\mu_X)(Y-\mu_Y)],\qquad \rho_{XY}=\frac{\mathrm{Cov}(X,Y)}{\sigma_X\sigma_Y}\in[-1,1]$$

Expectation is linear: $\mathbb E[aX+bY]=a\mathbb E[X]+b\mathbb E[Y]$. Variance of a sum is $\mathrm{Var}(X+Y)=\mathrm{Var}(X)+\mathrm{Var}(Y)+2\,\mathrm{Cov}(X,Y)$. Independent variables are uncorrelated, but uncorrelated variables need not be independent (Gaussian variables that are jointly Gaussian are the exception).

#### Common Distributions

| Distribution | Support | Parameters | Mean | Variance | Typical CPS use |
| --- | --- | --- | --- | --- | --- |
| Bernoulli | $\{0,1\}$ | $p$ | $p$ | $p(1-p)$ | Pass/fail, packet lost or received |
| Binomial | $0,\dots,n$ | $n,p$ | $np$ | $np(1-p)$ | Defective units in a batch |
| Poisson | $0,1,2,\dots$ | $\lambda$ | $\lambda$ | $\lambda$ | Event counts in a fixed interval |
| Uniform | $[a,b]$ | $a,b$ | $\frac{a+b}2$ | $\frac{(b-a)^2}{12}$ | Quantization error, random delays |
| Exponential | $[0,\infty)$ | $\lambda$ | $1/\lambda$ | $1/\lambda^2$ | Time between random failures |
| Gaussian | $\mathbb R$ | $\mu,\sigma^2$ | $\mu$ | $\sigma^2$ | Sensor noise, aggregated errors |
| Weibull | $[0,\infty)$ | shape $\beta$, scale $\eta$ | $\eta\,\Gamma(1+1/\beta)$ | see references | Wear-out and lifetime modeling |

The Gaussian density is

$$f_X(x)=\frac1{\sqrt{2\pi}\sigma}\exp\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 250" width="400" height="250" role="img">
<title>Gaussian density with 1, 2, and 3 sigma bands (svg_diagram)</title>
<text x="200" y="16" text-anchor="middle" font-size="13" fill="currentColor">Gaussian density and sigma bands (svg_diagram)</text>
<line x1="30" y1="200" x2="370" y2="200" stroke="currentColor" stroke-width="1" />
<polyline fill="none" stroke="currentColor" stroke-width="2" points="40,200 60,199.7 80,198.4 100,193.9 120,181.1 140,154.5 160,115.1 180,76.4 200,60 220,76.4 240,115.1 260,154.5 280,181.1 300,193.9 320,198.4 340,199.7 360,200" />
<line x1="160" y1="200" x2="160" y2="115" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<line x1="240" y1="200" x2="240" y2="115" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<line x1="120" y1="200" x2="120" y2="181" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<line x1="280" y1="200" x2="280" y2="181" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<line x1="80" y1="200" x2="80" y2="198" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<line x1="320" y1="200" x2="320" y2="198" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3" />
<text x="200" y="216" text-anchor="middle" font-size="10" fill="currentColor">mean</text>
<text x="160" y="216" text-anchor="middle" font-size="10" fill="currentColor">-1s</text>
<text x="240" y="216" text-anchor="middle" font-size="10" fill="currentColor">+1s</text>
<text x="120" y="216" text-anchor="middle" font-size="10" fill="currentColor">-2s</text>
<text x="280" y="216" text-anchor="middle" font-size="10" fill="currentColor">+2s</text>
<text x="80" y="216" text-anchor="middle" font-size="10" fill="currentColor">-3s</text>
<text x="320" y="216" text-anchor="middle" font-size="10" fill="currentColor">+3s</text>
<text x="200" y="236" text-anchor="middle" font-size="11" fill="currentColor">within 1s: 68.3% within 2s: 95.4% within 3s: 99.7%</text>
</svg>

#### Multivariate Gaussian

For a vector $x\in\mathbb R^n$ with mean $\mu$ and covariance matrix $\Sigma\succ0$ (symmetric positive definite):

$$f(x)=\frac1{(2\pi)^{n/2}\det(\Sigma)^{1/2}}\exp\left(-\tfrac12(x-\mu)^\top\Sigma^{-1}(x-\mu)\right)$$

Two properties make the Gaussian central to CPS estimation:

- **Linear transformation:** if $y=Ax+b$ then $y\sim\mathcal N(A\mu+b,\ A\Sigma A^\top)$.
- **Conditioning stays Gaussian:** for jointly Gaussian $(x,y)$ with block mean and covariance, the conditional distribution is

$$x\mid y\sim\mathcal N\left(\mu_x+\Sigma_{xy}\Sigma_{yy}^{-1}(y-\mu_y),\ \ \Sigma_{xx}-\Sigma_{xy}\Sigma_{yy}^{-1}\Sigma_{yx}\right)$$

This formula is the algebraic core of the Kalman filter update.

### Functions of Random Variables and Uncertainty Propagation

If $Y=g(X)$ for a scalar monotone $g$, then $f_Y(y)=f_X(g^{-1}(y))\left|\frac{d g^{-1}}{dy}\right|$.

**First-order (delta method) propagation.** For a smooth function $g$ and small uncertainty, linearizing about the mean gives

$$\mathrm{Var}(g(X))\approx g'(\mu)^2\sigma^2,\qquad \Sigma_Y\approx J\,\Sigma_X\,J^\top$$

where $J=\partial g/\partial x$ is the **Jacobian** (the matrix of first partial derivatives of $g$) evaluated at $\mu$.

**Example: Electrical power from noisy measurements.** $P=V^2/R$ with $V\sim(10\ \text{V},\ \sigma_V=0.1\ \text{V})$ and $R\sim(100\ \Omega,\ \sigma_R=1\ \Omega)$, independent. Then $\partial P/\partial V=2V/R=0.2$ and $\partial P/\partial R=-V^2/R^2=-0.01$, so

$$\sigma_P\approx\sqrt{(0.2\times0.1)^2+(0.01\times1)^2}=\sqrt{0.0004+0.0001}\approx0.0224\ \text{W}$$

around the nominal $P=1$ W. The approximation degrades when uncertainty is large or $g$ is strongly nonlinear. Monte Carlo simulation (below) is the check.

**Quantization noise.** An ADC with $n$ bits over full-scale range $FS$ has step size $\Delta=FS/2^n$. If the rounding error is modeled as uniform on $[-\Delta/2,\Delta/2]$, its standard deviation is $\Delta/\sqrt{12}$. For a 12-bit converter over 0 to 5 V, $\Delta\approx1.22$ mV and $\sigma_q\approx0.35$ mV. The commonly quoted signal-to-noise ratio for a full-scale sine wave is about $6.02n+1.76$ dB.

### Limit Theorems and Inequalities

**Law of Large Numbers (LLN).** For independent, identically distributed (i.i.d.) samples with finite mean $\mu$, the sample mean $\bar X_N=\frac1N\sum X_i$ converges to $\mu$ (almost surely for the strong law). Averaging reduces noise.

**Central Limit Theorem (CLT).** For i.i.d. samples with finite variance $\sigma^2$:

$$\frac{\bar X_N-\mu}{\sigma/\sqrt N}\ \xrightarrow{d}\ \mathcal N(0,1)$$

The standard error of the mean decreases as $\sigma/\sqrt N$, so a 10-fold reduction in noise needs 100 times more samples. The CLT explains why aggregated disturbances often look Gaussian.

**Inequalities** that hold without assuming a distribution:

- Markov: $P(X\ge a)\le\mathbb E[X]/a$ for $X\ge0$, $a>0$.
- Chebyshev: $P(\lvert X-\mu\rvert\ge k\sigma)\le1/k^2$. A value more than $3\sigma$ from the mean has probability at most $1/9\approx11\%$ for any distribution, versus 0.27% for a Gaussian.
- Hoeffding: for independent samples bounded in $[a,b]$, $P(\bar X_N-\mu\ge t)\le\exp\left(-\frac{2Nt^2}{(b-a)^2}\right)$.

### Estimation Theory

An **estimator** $\hat\theta(x_1,\dots,x_N)$ is a function of data. Its quality is measured by bias $\mathbb E[\hat\theta]-\theta$, variance, and mean squared error $\mathrm{MSE}=\mathrm{Var}+\mathrm{bias}^2$.

**Maximum likelihood estimation (MLE)** picks $\theta$ maximizing the likelihood $L(\theta)=\prod_if(x_i;\theta)$ (in practice, its logarithm).

- Gaussian noise with unknown mean: the MLE is the sample mean.
- Exponential lifetimes with rate $\lambda$: $\hat\lambda=N/\sum x_i=1/\bar x$.
- Linear model $y=H\theta+v$ with $v\sim\mathcal N(0,\sigma^2I)$: MLE is **least squares**, $\hat\theta=(H^\top H)^{-1}H^\top y$.
- The sample variance with denominator $N-1$ (Bessel's correction) is unbiased for i.i.d. data, while the denominator $N$ gives the MLE for Gaussian data.

**Cramér-Rao bound.** For an unbiased estimator under regularity conditions, $\mathrm{Var}(\hat\theta)\ge1/I(\theta)$, where $I(\theta)$ is the Fisher information. For $N$ Gaussian samples with known variance, the sample mean attains the bound $\sigma^2/N$.

**Bayesian estimation.** Combine a prior $p(\theta)$ with data via $p(\theta\mid y)\propto p(y\mid\theta)\,p(\theta)$. The maximum a posteriori (MAP) estimate maximizes the posterior. For Gaussian priors and Gaussian noise, MAP equals regularized (ridge) least squares.

**Confidence intervals.** For large $N$, an approximate 95% interval for a mean is $\bar x\pm1.96\,s/\sqrt N$, with $s$ the sample standard deviation. The interval is a statement about the procedure's long-run coverage, not about the probability that a specific interval contains $\theta$.

### Reliability and Lifetime Modeling

Let $T$ be a component's time to failure with density $f(t)$. Then:

$$R(t)=P(T>t),\qquad h(t)=\frac{f(t)}{R(t)},\qquad R(t)=\exp\left(-\int_0^th(s)\,ds\right)$$

The **hazard rate** $h(t)$ is the instantaneous failure rate given survival to time $t$.

- **Exponential:** $h(t)=\lambda$ (constant), $R(t)=e^{-\lambda t}$, memoryless. Suitable for random failures with no aging.
- **Weibull:** $R(t)=\exp\left[-(t/\eta)^\beta\right]$, $h(t)=\frac\beta\eta\left(\frac t\eta\right)^{\beta-1}$. Shape $\beta<1$ models infant mortality, $\beta=1$ random failures, and $\beta>1$ wear-out.

**Example.** A bearing with Weibull parameters $\beta=2$, $\eta=1000$ h has $R(500)=e^{-0.25}\approx0.779$, and mean time to failure $\eta\,\Gamma(1.5)\approx886$ h.

**System reliability** for independent components:

- Series (all must work): $R_s=\prod_iR_i$. Three components with $R_i=0.99$ give $R_s\approx0.970$.
- Parallel (at least one must work): $R_p=1-\prod_i(1-R_i)$. Two components with $R_i=0.9$ give $R_p=0.99$.

**Availability** for repairable equipment is $A=\text{MTBF}/(\text{MTBF}+\text{MTTR})$, where MTBF is mean time between failures and MTTR is mean time to repair.

### Random Processes

A **random process** (stochastic process) $\{X(t)\}$ is a family of random variables indexed by time. Each realization is a *sample path*, and the collection of all possible paths is the *ensemble*.

**Second-order description**

- Mean function: $m_X(t)=\mathbb E[X(t)]$
- Autocorrelation: $R_X(t_1,t_2)=\mathbb E[X(t_1)X(t_2)]$
- Autocovariance: $C_X(t_1,t_2)=R_X(t_1,t_2)-m_X(t_1)m_X(t_2)$

#### Stationarity and Ergodicity

A process is **strictly stationary** if its joint distributions are unchanged by time shifts. It is **wide-sense stationary (WSS)** if the mean is constant and $R_X(t_1,t_2)=R_X(\tau)$ depends only on $\tau=t_1-t_2$. A WSS process is **ergodic** (in the mean and autocorrelation) if time averages over a single long record converge to ensemble averages, which lets one recorded trajectory estimate statistics such as $\hat R[m]=\frac1N\sum_kx[k]\,x[k+m]$.

#### Power Spectral Density

The **Wiener-Khinchin theorem** states that the power spectral density (PSD) of a WSS process is the Fourier transform of its autocorrelation, where the Fourier transform decomposes a function into frequency components:

$$S_X(\omega)=\int_{-\infty}^{\infty}R_X(\tau)\,e^{-j\omega\tau}\,d\tau,\qquad \mathbb E[X^2]=R_X(0)=\frac1{2\pi}\int S_X(\omega)\,d\omega$$

If a WSS input passes through a stable LTI system with transfer function $H(s)$ (the ratio of output to input Laplace transforms), the output PSD is

$$S_Y(\omega)=\lvert H(j\omega)\rvert^2\,S_X(\omega)$$

**White noise** has flat PSD $S(\omega)=\sigma^2$ and autocorrelation $R(\tau)=\sigma^2\delta(\tau)$. Continuous white noise is an idealization with infinite power, but it is a useful model when the noise bandwidth is much larger than the system bandwidth.

**Example: White noise through a first-order lag.** With $H(s)=1/(\tau s+1)$ and white input of PSD $\sigma^2$, the output variance is

$$\frac1{2\pi}\int_{-\infty}^{\infty}\frac{\sigma^2}{1+\omega^2\tau^2}\,d\omega=\frac{\sigma^2}{2\tau}$$

Filtering colors the noise and reduces its total power as $\tau$ grows.

#### Key Process Models

**Gaussian process.** All finite collections of samples are jointly Gaussian, so the mean and autocovariance determine everything.

**Discrete-time white noise and AR(1).** For $x[k]=\phi\,x[k-1]+w[k]$ with white $w[k]\sim(0,\sigma_w^2)$ and $\lvert\phi\rvert<1$, the stationary variance is $\sigma_w^2/(1-\phi^2)$ and the autocorrelation is proportional to $\phi^{\lvert m\rvert}$. For $\phi=0.9$ and $\sigma_w=1$, the variance is $1/0.19\approx5.26$. Autoregressive models represent slowly varying disturbances and sensor drift.

**Random walk and Wiener process.** The Wiener process $W(t)$ has $W(0)=0$, independent increments, and $W(t)-W(s)\sim\mathcal N(0,t-s)$ for $t>s$. Its variance grows linearly, so it is not stationary. It models integrated white noise, such as gyroscope angle error.

**Ornstein-Uhlenbeck (OU) process.** The mean-reverting SDE $dX=-\theta X\,dt+\sigma\,dW$ ($\theta>0$) has stationary variance $\sigma^2/(2\theta)$ and autocorrelation $\frac{\sigma^2}{2\theta}e^{-\theta\lvert\tau\rvert}$. It models correlated (colored) noise and bounded drift.

**Poisson process.** Events occur at rate $\lambda$ with independent increments. The count in an interval of length $t$ is Poisson with mean $\lambda t$, and inter-arrival times are i.i.d. exponential with mean $1/\lambda$. For faults arriving at $\lambda=0.2$ per day, the probability of no fault in 5 days is $e^{-1}\approx0.368$.

#### Markov Chains

A **discrete-time Markov chain** satisfies the Markov property: the next state depends only on the current state. It is described by a transition matrix $P$ with $P_{ij}=P(X_{k+1}=j\mid X_k=i)$. A **stationary distribution** $\pi$ satisfies $\pi P=\pi$ with $\sum_i\pi_i=1$, and an irreducible, aperiodic finite chain converges to it from any start.

**Example: Machine Up/Down states.** With

$$P=\begin{bmatrix}0.95&0.05\\0.40&0.60\end{bmatrix}$$

balance gives $0.05\,\pi_{up}=0.40\,\pi_{down}$, so $\pi_{up}=8/9\approx0.889$ and $\pi_{down}\approx0.111$. The long-run availability is about 88.9%.

**Continuous-time Markov chains** use a generator matrix $Q$ (rates), and the M/M/1 queue is the standard example. Jobs arrive as a Poisson process at rate $\lambda$ and one server has exponential service rate $\mu$. With utilization $\rho=\lambda/\mu<1$:

$$L=\frac{\rho}{1-\rho},\qquad W=\frac1{\mu-\lambda},\qquad L=\lambda W\ \text{(Little's law)}$$

For $\lambda=8$ and $\mu=10$ per unit time, $\rho=0.8$, $L=4$ jobs in the system on average, and $W=0.5$ time units.

### Stochastic Dynamical Models

Physical models with random disturbances take the form of a **stochastic differential equation (SDE)**:

$$dx=f(x,u)\,dt+G\,dW$$

The **Euler-Maruyama** scheme simulates it: $x_{k+1}=x_k+f(x_k,u_k)\,T+G\sqrt T\,\xi_k$ with $\xi_k\sim\mathcal N(0,I)$. The $\sqrt T$ scaling reflects that Wiener increments have variance proportional to the step. For a simple integrator driven by continuous white noise of intensity $q$, the sampled process noise variance is $q\,T$.

The standard discrete-time state-space model used for estimation is

$$x_{k+1}=Ax_k+Bu_k+w_k,\quad w_k\sim\mathcal N(0,Q);\qquad y_k=Hx_k+v_k,\quad v_k\sim\mathcal N(0,R)$$

Process noise $w$ captures unmodeled dynamics and disturbances, and measurement noise $v$ captures sensor error.

**Sensor error characterization.** Real sensors show white noise, bias, and slowly wandering drift. The **Allan variance** (computed from averages over windows of increasing length) separates these contributions, and it is a common way to characterize inertial sensors.

### State Estimation and the Kalman Filter

The **Bayesian filter** recursively computes the posterior $p(x_k\mid y_{1:k})$ by alternating a prediction through the dynamics and an update with the measurement likelihood. For linear dynamics and Gaussian noise the posterior stays Gaussian and the recursion reduces to the **Kalman filter**.

**Predict:**

$$\hat x_k^-=A\hat x_{k-1}+Bu_{k-1},\qquad P_k^-=AP_{k-1}A^\top+Q$$

**Update:**

$$K_k=P_k^-H^\top\left(HP_k^-H^\top+R\right)^{-1},\quad \hat x_k=\hat x_k^-+K_k\left(y_k-H\hat x_k^-\right),\quad P_k=(I-K_kH)P_k^-$$

The term $\nu_k=y_k-H\hat x_k^-$ is the **innovation**, with covariance $S_k=HP_k^-H^\top+R$. If the model is correct, innovations are zero-mean and white.

**Worked scalar example.** Prior $\hat x=0$, $P=1$, measurement $y=1$ with $H=1$, $R=1$: $K=1/(1+1)=0.5$, $\hat x=0.5$, and $P=0.5$. The gain balances trust between the prediction and the sensor by their variances.

**Steady state for a random walk.** For $x_{k+1}=x_k+w_k$ with $Q=0.01$ and $R=1$, the prior variance $p$ satisfies $p=\frac{p}{p+1}+0.01$, giving $p\approx0.105$, a steady-state gain $K=p/(p+1)\approx0.095$, and posterior variance $P\approx0.095$. The filter smooths heavily, because process noise is small relative to measurement noise.

**Extensions.** The Extended Kalman Filter (EKF) linearizes nonlinear $f$ and $h$ with Jacobians. The Unscented Kalman Filter (UKF) propagates deterministic sigma points instead. Particle filters represent the posterior by weighted samples and handle strongly non-Gaussian cases at higher computational cost.

**Fault detection with innovations.** The normalized innovation squared $\nu_k^\top S_k^{-1}\nu_k$ follows a chi-square distribution with $\dim(y)$ degrees of freedom when the model holds. Exceedance of a chi-square threshold flags a sensor fault or model mismatch.

### Hypothesis Testing, Anomaly Detection, and Quality Control

A **hypothesis test** decides between a null $H_0$ (normal) and an alternative $H_1$ (fault). Two errors trade off: the false alarm probability (type I, $\alpha$) and missed detection probability (type II, $\beta$). The **Neyman-Pearson lemma** shows that, for a fixed $\alpha$, the likelihood-ratio test maximizes detection probability. A **receiver operating characteristic (ROC)** curve plots detection probability against false alarm probability across thresholds.

**Control charts.** A Shewhart chart flags a measurement outside $\mu\pm3\sigma$. For Gaussian data the false-alarm probability per sample is about 0.27%. **CUSUM** accumulates deviations, $S_k=\max(0,\ S_{k-1}+(x_k-\mu_0)-\kappa)$, and alarms when $S_k>h$, which detects small persistent shifts faster than Shewhart charts. **EWMA** charts use the smoothed statistic $z_k=\lambda x_k+(1-\lambda)z_{k-1}$.

**Process capability.** With specification limits LSL and USL:

$$C_p=\frac{USL-LSL}{6\sigma},\qquad C_{pk}=\min\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

**Example.** With $USL=10.3$, $LSL=9.7$, $\sigma=0.05$, and mean $\mu=10.05$: $C_p=0.6/0.3=2.0$ and $C_{pk}=\min(1.67,\ 2.33)=1.67$. The process is capable but off-center.

### Monte Carlo Methods

**Monte Carlo simulation** estimates $\mathbb E[g(X)]$ by averaging $g$ over random samples $X_i$ from the input distribution. By the CLT the standard error is $\sigma_g/\sqrt N$, independent of the input dimension, which makes it attractive for high-dimensional digital twin uncertainty studies.

- **Uncertainty quantification:** sample uncertain parameters, run the simulator, and summarize output percentiles.
- **Rare events** (very small failure probabilities) need variance-reduction techniques such as importance sampling, because plain Monte Carlo needs roughly $100/p$ samples for 10% relative error on probability $p$.
- **Markov chain Monte Carlo (MCMC)** draws samples from posterior distributions known only up to a constant, used for Bayesian calibration of twin parameters.

### Information Measures

The entropy $H(X)=-\sum_xp(x)\log p(x)$ quantifies uncertainty. The **Kullback-Leibler divergence** $D_{KL}(p\Vert q)=\sum_xp(x)\log\frac{p(x)}{q(x)}\ge0$ measures how one distribution differs from another, and it is used for drift detection when comparing live sensor distributions against a baseline.

### Python Implementation

The code below propagates uncertainty by Monte Carlo, runs a scalar Kalman filter, simulates an AR(1) process, finds a Markov chain's stationary distribution, and evaluates a Weibull lifetime model. Random outputs vary with seeds, and library behavior may vary by version.

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(42)

# ---------- 1. Monte Carlo propagation: P = V^2 / R ----------
N = 200_000
V = rng.normal(10.0, 0.1, N)
R = rng.normal(100.0, 1.0, N)
P = V**2 / R
print(f"P mean = {P.mean():.4f} W, std = {P.std(ddof=1):.4f} W")

# ---------- 2. Scalar Kalman filter (random walk state) ----------
Q, Rn, steps = 0.01, 1.0, 500
x_true, xhat, Pk = 0.0, 0.0, 1.0
errs = []
for _ in range(steps):
    x_true += rng.normal(0, np.sqrt(Q))          # true state evolves
    y = x_true + rng.normal(0, np.sqrt(Rn))      # noisy measurement
    Pm = Pk + Q                                  # predict
    K = Pm / (Pm + Rn)                           # gain
    xhat = xhat + K * (y - xhat)                 # update (xhat prior = previous xhat)
    Pk = (1 - K) * Pm
    errs.append(x_true - xhat)
print(f"steady K = {K:.4f}, P = {Pk:.4f}, RMSE = {np.sqrt(np.mean(np.square(errs[100:]))):.3f}")

# ---------- 3. AR(1): variance and lag-1 autocorrelation ----------
phi, n = 0.9, 200_000
w = rng.normal(0, 1.0, n)
x = np.zeros(n)
for k in range(1, n):
    x[k] = phi * x[k - 1] + w[k]
print(f"AR(1) var = {x.var():.2f} (theory {1/(1-phi**2):.2f}), "
      f"lag-1 corr = {np.corrcoef(x[:-1], x[1:])[0, 1]:.3f}")

# ---------- 4. Markov chain stationary distribution ----------
Pm_chain = np.array([[0.95, 0.05],
                     [0.40, 0.60]])
vals, vecs = np.linalg.eig(Pm_chain.T)
pi = np.real(vecs[:, np.argmax(np.real(vals))])
pi = pi / pi.sum()
print("stationary distribution:", np.round(pi, 4))

# ---------- 5. Weibull lifetime: beta=2, eta=1000 h ----------
wb = stats.weibull_min(c=2.0, scale=1000.0)
print(f"R(500) = {wb.sf(500):.4f}, MTTF = {wb.mean():.1f} h")
```

**Output**

Expected values are approximate (Monte Carlo and filter outputs depend on the seed):

```text
P mean = 1.0002 W, std = 0.0224 W
steady K = 0.0951, P = 0.0951, RMSE = ~0.31
AR(1) var = ~5.26 (theory 5.26), lag-1 corr = ~0.900
stationary distribution: [0.8889 0.1111]
R(500) = 0.7788, MTTF = 886.2 h
```

### Common Pitfalls

- **Ignoring base rates** when interpreting alarms, which leads to overtrust in detectors with low prevalence conditions.
- **Assuming Gaussianity** without checking. Heavy tails (outliers, impulsive noise) invalidate $3\sigma$ intervals and make Kalman filters fragile, and robust or heavy-tailed noise models may be needed.
- **Confusing uncorrelated with independent**, except in the jointly Gaussian case.
- **Treating measurement noise as white** when it is temporally correlated. Unmodeled correlation makes filter covariances too optimistic.
- **Mis-tuning $Q$ and $R$** in a Kalman filter. Too small $Q$ makes the filter ignore real changes, and too large $Q$ passes noise through. Check innovation whiteness and consistency.
- **Applying stationarity-based tools** (PSD, autocorrelation) to processes with trends or regime changes.
- **Misusing the delta method** far from the linearization point, or for large uncertainties.
- **Interpreting a confidence interval** as the probability that the parameter lies in a specific computed interval.
- **Forgetting units and time scaling** when converting continuous noise intensity to discrete variance (factor of $T$ or $1/T$ depending on the quantity).
- **Assuming independent component failures** in reliability calculations when common-cause failures exist, which overstates redundancy benefits.
- **Under-sampling in Monte Carlo** for rare events, giving misleading zero-failure estimates.

**Key Points**

- Probability spaces, conditioning, and Bayes' theorem give a rigorous way to update beliefs from evidence, including the base-rate effect in fault alarms.
- Random variables are characterized by distributions, means, variances, and covariances. The multivariable Gaussian is closed under linear maps and conditioning, which underlies the Kalman filter.
- Uncertainty propagates through models via $\Sigma_Y\approx J\Sigma_XJ^\top$ for small errors or by Monte Carlo when nonlinearity or large uncertainty matters.
- The LLN and CLT justify averaging, and the standard error falls as $1/\sqrt N$.
- Estimation methods (MLE, least squares, Bayesian MAP) connect data to model parameters, with the Cramér-Rao bound giving a performance benchmark.
- Reliability uses survival and hazard functions. Weibull shape distinguishes infant mortality, random failure, and wear-out.
- Random processes are described by mean and autocorrelation. For WSS processes, the PSD is the Fourier transform of the autocorrelation and $S_Y=\lvert H\rvert^2S_X$ for LTI filtering.
- Markov chains, Poisson processes, and queueing models describe availability, arrivals, and congestion in CPS.
- SDEs and discrete stochastic state-space models feed Kalman-type filters, whose innovations also support fault detection.
- Control charts, CUSUM, and hypothesis tests turn probabilistic models into decision rules for quality and anomaly detection.

**Conclusion**

Probability theory and random processes let a CPS engineer treat noise, variability, and failure as quantities that can be modeled, propagated, estimated, and monitored. Together with a solid grasp of stationarity, spectra, Markov structure, and Bayesian filtering, these tools support sensor fusion, digital twin calibration and uncertainty quantification, predictive maintenance, and statistically sound alarm and quality-control decisions. Their assumptions (independence, Gaussianity, stationarity, model correctness) should be tested against data rather than taken for granted.

**Related Topics**

- Linear algebra for covariance matrices, positive definiteness, and Cholesky and eigen-decompositions
- Kalman filter variants and nonlinear filtering (EKF, UKF, particle filters, smoothing)
- Stochastic calculus (Itô integral, Itô's lemma, Fokker-Planck equation)
- Statistical learning for anomaly detection and remaining-useful-life prediction
- System identification and parameter estimation under noise
- Queueing networks and stochastic scheduling for production systems
- Reliability engineering (fault trees, FMEA, Markov reliability models, common-cause failures)
- Stochastic optimal control and chance-constrained model predictive control
- Bayesian networks and probabilistic graphical models for diagnosis
- Statistical process control beyond univariate charts (multivariate T-squared, PCA-based monitoring)
- Extreme value theory for rare-event and safety analysis