## Reliability Statistics and Distributions


### Overview

Reliability engineering asks: *what is the probability that a component, robot, or automated cell performs its required function for a specified time, number of cycles, or distance under stated conditions?* The answer drives maintenance intervals, redundancy design, warranty terms, spare-part inventories, and release decisions for robotic products.

Life data are unusual statistical data. They are positive and skewed, and they are almost always **censored**: when the analysis is performed, many units have not failed yet. Reliability statistics therefore combines lifetime probability distributions, censoring-aware estimation, system-level models that combine component reliabilities, and test planning that demonstrates reliability targets with limited hardware.

**Key Points**

- Every lifetime model is fully characterized by any one of the reliability function $R(t)$, the hazard function $h(t)$, or the density $f(t)$.
- The shape of the hazard function (decreasing, constant, increasing) tells you about the physical failure mechanism and drives maintenance strategy.
- Ignoring censored units biases estimates badly, usually toward shorter lives.
- Repairable systems (robots that are fixed and returned to service) need point-process models, not simple lifetime distributions.
- Reliability targets are demonstrated with statistical confidence, and the sample size and test time needed can be large.

---

### Core Concepts

#### Fundamental Functions

Let $T\ge 0$ be the time (or cycles, or distance) to failure of a non-repairable item.

| Function | Definition | Meaning |
| --- | --- | --- |
| CDF $F(t)$ | $P(T\le t)$ | Probability of failure by time $t$ |
| Reliability $R(t)$ | $P(T>t)=1-F(t)$ | Probability of surviving beyond $t$ |
| Density $f(t)$ | $dF/dt$ | Failure density |
| Hazard $h(t)$ | $\lim_{\Delta t\to0}\frac{P(t<T\le t+\Delta t\mid T>t)}{\Delta t}=\frac{f(t)}{R(t)}$ | Instantaneous failure rate given survival to $t$ |
| Cumulative hazard $H(t)$ | $\int_0^t h(u)\,du$ | Accumulated hazard |

The functions are linked by:

$$R(t)=\exp\!\big(-H(t)\big),\qquad h(t)=-\frac{d}{dt}\ln R(t)$$

and the mean time to failure is:

$$\text{MTTF}=\int_0^\infty R(t)\,dt$$

#### Common Metrics

- **MTTF:** mean time to failure of non-repairable items.
- **MTBF:** mean operating time between failures of a repairable item. For a constant failure rate $\lambda$, $\text{MTBF}=1/\lambda$.
- **MTTR:** mean time to repair.
- **FIT:** one failure per $10^9$ device-hours, so $\text{MTBF}=10^9/\text{FIT}$ hours.
- **$B_p$ life** (also written $L_p$): the age by which a fraction $p$ of the population has failed. $B_{10}$ is the age at which 10% have failed, i.e., $R=0.90$.
- **Availability:** the fraction of time a repairable item is in an operable state.

For a constant hazard, $R(\text{MTBF})=e^{-1}\approx0.368$. An MTBF of 10,000 h does **not** mean units last 10,000 h; about 63% of units fail before reaching their MTBF. MTBF is a rate statement, not a service-life statement.

#### The Bathtub Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 310" width="660" height="310" role="img" aria-label="Bathtub curve of hazard rate versus time showing infant mortality, useful life, and wear-out regions">
<text x="330" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Bathtub Hazard Curve (svg_diagram)</text>
<line x1="60" y1="240" x2="600" y2="240" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="240" x2="60" y2="50" stroke="currentColor" stroke-width="1.5" />
<line x1="151.8" y1="240" x2="151.8" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<line x1="448.8" y1="240" x2="448.8" y2="60" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<polyline fill="none" stroke="#d9534f" stroke-width="2.5" points="60.0,129.8 69.0,171.2 78.0,187.6 87.0,196.4 96.0,202.0 105.0,205.9 114.0,208.7 123.0,210.9 132.0,212.6 141.0,214.0 150.0,215.1 159.0,216.1 168.0,216.9 177.0,217.6 186.0,218.2 195.0,218.7 204.0,219.2 213.0,219.5 222.0,219.8 231.0,220.1 240.0,220.3 249.0,220.4 258.0,220.5 267.0,220.5 276.0,220.4 285.0,220.2 294.0,220.0 303.0,219.7 312.0,219.3 321.0,218.8 330.0,218.2 339.0,217.5 348.0,216.7 357.0,215.7 366.0,214.5 375.0,213.2 384.0,211.8 393.0,210.1 402.0,208.2 411.0,206.1 420.0,203.8 429.0,201.2 438.0,198.3 447.0,195.1 456.0,191.6 465.0,187.8 474.0,183.5 483.0,178.9 492.0,173.9 501.0,168.4 510.0,162.5 519.0,156.0 528.0,149.1 537.0,141.5 546.0,133.4 555.0,124.6 564.0,115.2 573.0,105.0 582.0,94.2 591.0,82.5 600.0,70.0" />
<text x="330" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Composite hazard h(t) = sum of competing mechanisms</text>
<text x="105.9" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Infant mortality</text>
<text x="105.9" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">beta &lt; 1</text>
<text x="300.3" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Useful life</text>
<text x="300.3" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">beta approx 1 (random failures)</text>
<text x="524.4" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Wear-out</text>
<text x="524.4" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">beta &gt; 1 (fatigue, ageing)</text>
<text x="330" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Age (time, cycles, or distance)</text>
<text x="22" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(-90 22 150)">Hazard rate h(t)</text>
</svg>

The bathtub shape is a *composite*: early defects (manufacturing or assembly faults screened by burn-in), a floor of random failures, and wear-out mechanisms (gear wear, cable flex fatigue, battery ageing). Individual robot components rarely show all three phases, so identify the dominant mechanism per component and per failure mode.

---

### Lifetime Distributions

#### Continuous Models

| Distribution | $R(t)$ | Hazard $h(t)$ | Mean | Typical use |
| --- | --- | --- | --- | --- |
| Exponential ($\lambda$) | $e^{-\lambda t}$ | $\lambda$ (constant) | $1/\lambda$ | Random failures, electronics in useful life |
| Weibull ($\beta,\eta$) | $\exp\!\big[-(t/\eta)^\beta\big]$ | $\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}$ | $\eta\,\Gamma(1+1/\beta)$ | Mechanical wear, fatigue, general life data |
| Lognormal ($\mu,\sigma$) | $1-\Phi\!\left(\frac{\ln t-\mu}{\sigma}\right)$ | Rises, then falls | $e^{\mu+\sigma^2/2}$ | Degradation, crack growth, repair times |
| Gamma / Erlang ($k,\lambda$) | $Q(k,\lambda t)$ (regularized upper incomplete gamma) | Increasing if $k>1$, decreasing if $k<1$ | $k/\lambda$ | Cold-standby chains, shock accumulation |
| Normal ($\mu,\sigma$) | $1-\Phi\!\left(\frac{t-\mu}{\sigma}\right)$ | Increasing | $\mu$ | Only when $\mu\gg\sigma$ (negligible mass below 0) |

For integer $k$ (Erlang), $R(t)=e^{-\lambda t}\sum_{j=0}^{k-1}\frac{(\lambda t)^j}{j!}$.

#### Discrete Models

- **Binomial:** number of failures in $n$ independent demands (grasp attempts, door cycles, emergency-stop actuations) with per-demand failure probability $p$.
- **Poisson:** count of failures or events in an exposure window (hours, kilometers) at rate $\lambda$: $P(N=k)=e^{-\lambda E}(\lambda E)^k/k!$.
- **Geometric:** number of demands until the first failure.

#### The Weibull Distribution in Depth

The Weibull is the workhorse of life data analysis because its shape parameter $\beta$ spans all three bathtub phases.

- $\beta<1$: decreasing hazard (infant mortality, defective batches).
- $\beta=1$: constant hazard; reduces to the exponential distribution.
- $\beta>1$: increasing hazard (wear-out). $\beta=2$ is the Rayleigh distribution (linearly increasing hazard). Values around 3 to 4 give a nearly symmetric life distribution.
- The scale $\eta$ is the **characteristic life**: $R(\eta)=e^{-1}\approx0.368$ for *every* $\beta$.
- $B_p$ life: $B_p=\eta\,[-\ln(1-p)]^{1/\beta}$.
- A location (failure-free) parameter $\gamma$ gives the three-parameter form $R(t)=\exp[-((t-\gamma)/\eta)^\beta]$ for $t>\gamma$. Only use it with physical justification for a minimum life; it is numerically fragile to estimate.

Taking logs twice linearizes the CDF, which is the basis of Weibull probability plots:

$$\ln\!\big[-\ln(1-F(t))\big]=\beta\ln t-\beta\ln\eta$$

#### Competing Risks and Mixtures

- **Competing failure modes** (any mode ends the life): with independent modes, $R(t)=\prod_i R_i(t)$ and $h(t)=\sum_i h_i(t)$. A component that can fail by early defect, random shock, or wear-out has a bathtub hazard.
- **Subpopulation mixtures** (for example, a defective supplier lot mixed with good units): $R(t)=\sum_j p_j R_j(t)$, with mixing weights $p_j$.
- Fitting one Weibull to a mixture or to multiple failure modes produces a misleading shape parameter; analyze by failure mode when mode data exist.

```mermaid
flowchart TD
    A["Life data available"] --> B{"Failure mechanism known?"}
    B -->|"Wear-out or fatigue"| C["Weibull with beta above 1, or lognormal"]
    B -->|"Random external shocks"| D["Exponential, constant hazard"]
    B -->|"Early defects"| E["Weibull with beta below 1, or a mixture"]
    B -->|"Unknown"| F["Fit candidate models by MLE with censoring"]
    C --> F
    D --> F
    E --> F
    F --> G["Compare AIC or BIC, probability plots, engineering plausibility"]
    G --> H{"Candidates nested?"}
    H -->|"Yes, e.g. exponential inside Weibull"| I["Likelihood ratio test on beta equals 1"]
    H -->|"No, e.g. Weibull vs lognormal"| J["Use AIC, BIC, and plots"]
    I --> K["Select model, quantify uncertainty by bootstrap"]
    J --> K
```

---

### Censored and Incomplete Data

| Type | Description | Robotics example |
| --- | --- | --- |
| Right censoring | Unit survives past the last observation | Robots still running at analysis time; test stopped at fixed time (Type I) or after $r$ failures (Type II) |
| Left censoring | Failure occurred before first inspection | Fault found at first scheduled inspection |
| Interval censoring | Failure known only to lie between inspections | Wear detected at periodic maintenance checks |
| Truncation | Units only observable if they survive to some age | Field data from units that entered service late or are only recorded after a service event |

The likelihood combines every observation type; using $F$ (failed), $RC$ (right censored), $LC$ (left censored), and $IC$ (interval censored $[l_i,u_i]$):

$$L(\theta)=\prod_{i\in F}f(t_i;\theta)\prod_{i\in RC}R(t_i;\theta)\prod_{i\in LC}F(t_i;\theta)\prod_{i\in IC}\big[F(u_i;\theta)-F(l_i;\theta)\big]$$

Discarding censored units (analyzing failures only) keeps only the shortest-lived units and biases estimated lives downward; see the worked example below.

#### Nonparametric Estimation

The **Kaplan–Meier** estimator needs no distributional assumption. With $d_i$ failures and $n_i$ units at risk at ordered failure time $t_i$:

$$\hat S(t)=\prod_{t_i\le t}\left(1-\frac{d_i}{n_i}\right)$$

Greenwood's formula gives its variance:

$$\widehat{\text{Var}}\big[\hat S(t)\big]=\hat S(t)^2\sum_{t_i\le t}\frac{d_i}{n_i(n_i-d_i)}$$

The **Nelson–Aalen** estimator of cumulative hazard is $\hat H(t)=\sum_{t_i\le t}d_i/n_i$.

---

### Parameter Estimation and Model Checking

#### Maximum Likelihood Estimation (MLE)

MLE maximizes $\ln L(\theta)$ and handles all censoring types. Its large-sample properties (consistency, asymptotic normality, invariance under reparameterization) are well established, but with small samples the estimates can be biased and normal-approximation intervals unreliable. Prefer likelihood-ratio or bootstrap intervals for small samples.

**Exponential with right censoring** has a closed form. With $r$ failures and total time on test $T=\sum_i t_i$ (failed and censored units together):

$$\hat\lambda=\frac{r}{T},\qquad \widehat{\text{MTBF}}=\frac{T}{r}$$

Since $2T/\theta\sim\chi^2$ with degrees of freedom depending on the test type ($\theta$ is the true MTBF), exact confidence limits follow. Let $\chi^2_{p,\nu}$ be the lower-tail $p$-quantile of a chi-square distribution with $\nu$ degrees of freedom:

| Test type | Two-sided $(1-\alpha)$ interval for MTBF |
| --- | --- |
| Time-terminated (fixed duration, $r$ failures) | $\left(\dfrac{2T}{\chi^2_{1-\alpha/2,\,2r+2}},\ \dfrac{2T}{\chi^2_{\alpha/2,\,2r}}\right)$ |
| Failure-terminated (stop at $r$-th failure) | $\left(\dfrac{2T}{\chi^2_{1-\alpha/2,\,2r}},\ \dfrac{2T}{\chi^2_{\alpha/2,\,2r}}\right)$ |
| Zero failures | One-sided lower bound only: $\dfrac{2T}{\chi^2_{1-\alpha,\,2}}=\dfrac{T}{-\ln\alpha}$ |

These require a constant hazard and units that are as good as new after replacement or repair.

**Weibull** has no closed-form MLE; solve numerically (Newton or Nelder–Mead on $\ln\beta,\ln\eta$ keeps parameters positive).

#### Median Rank Regression (MRR)

Order failures $t_{(1)}\le\dots\le t_{(r)}$, assign Bernard's approximate median ranks $F_i\approx\frac{i-0.3}{n+0.4}$, and regress $\ln[-\ln(1-F_i)]$ on $\ln t_{(i)}$. The slope estimates $\beta$. With censoring, ranks must be adjusted (for example, Johnson's method). MRR is quick and gives a visual fit check, but MLE is generally preferred for censored data.

#### Weibayes

If prior engineering knowledge fixes $\beta$ (for example, from a previous design or a physical wear model), the scale can be estimated even with zero failures. The lower confidence bound on $\eta$ is:

$$\eta_L=\left(\frac{2\sum_{i=1}^{n}t_i^{\beta}}{\chi^2_{C,\,2r+2}}\right)^{1/\beta}$$

where $C$ is the confidence level and $r$ the number of failures. The result is only as good as the assumed $\beta$.

#### Model Selection and Goodness of Fit

- **Probability plots:** points should follow a straight line on the distribution's scale; look for curvature (wrong family), dog-legs (mixture or multiple modes), and outliers.
- **Likelihood ratio test (LRT)** for nested models, for example exponential ($\beta=1$) within Weibull: $2(\ell_{\text{full}}-\ell_{\text{reduced}})\sim\chi^2_1$ asymptotically.
- **AIC / BIC** for non-nested comparison: $\text{AIC}=2k-2\ell$, $\text{BIC}=k\ln n-2\ell$, with $k$ parameters. Lower is better.
- **Goodness-of-fit tests** (Anderson–Darling, Kolmogorov–Smirnov) have critical values that depend on the distribution and on censoring; use tables or simulation appropriate to your setting.
- **Extrapolation warning:** extrapolating a fitted tail far beyond the observed range (for example, estimating $B_1$ life from a test that only observed the first 20% of failures) is dominated by model assumptions.

---

### Repairable Systems

A repaired robot is not "born again." Lifetime distributions describe time to *first* failure; the sequence of failures over time is a **point process**.

- **Renewal process:** repairs restore the item to as-good-as-new; inter-failure times are i.i.d. If they are exponential, the process is a **homogeneous Poisson process (HPP)**. For large $t$, $E[N(t)]\approx t/\text{MTBF}$.
- **Non-homogeneous Poisson process (NHPP)** with intensity (rate of occurrence of failures, ROCOF) $u(t)$ models minimal repair (as-bad-as-old). The **power-law (Crow–AMSAA) model** has mean function and intensity:

$$\Lambda(t)=\left(\frac{t}{\eta}\right)^{\beta},\qquad u(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}$$

Here $\beta>1$ indicates deterioration (failures becoming more frequent), $\beta<1$ improvement (reliability growth), $\beta=1$ an HPP.

For a time-terminated observation to $T$ with $n$ failures at $t_1,\dots,t_n$:

$$\hat\beta=\frac{n}{\sum_i\ln(T/t_i)},\quad \hat\beta_{\text{unbiased}}=\frac{n-1}{\sum_i\ln(T/t_i)},\quad \hat\eta=\frac{T}{n^{1/\hat\beta}}$$

The **Laplace trend test** checks $H_0$: HPP (no trend). Under $H_0$ the statistic below is approximately standard normal; large positive values indicate deterioration:

$$U=\frac{\bar t-T/2}{T/\sqrt{12n}}$$

**Pitfall:** the NHPP intensity $u(t)$ has the same algebraic form as the Weibull hazard $h(t)$, but they mean different things. The hazard describes the first failure of a non-repairable item; $u(t)$ describes the failure rate of a repaired system as a whole. Applying Weibull lifetime analysis to a chronological list of failure times of one repairable robot is a common error.

#### Availability

Availability combines reliability and maintainability. For a single unit with exponential up-times (rate $\lambda$) and exponential repair times (rate $\mu=1/\text{MTTR}$):

$$A_{ss}=\frac{\text{MTBF}}{\text{MTBF}+\text{MTTR}}=\frac{\mu}{\lambda+\mu},\qquad A(t)=\frac{\mu}{\lambda+\mu}+\frac{\lambda}{\lambda+\mu}e^{-(\lambda+\mu)t}$$

Operational availability additionally includes logistic and administrative delays (waiting for spare parts or technicians), which often dominate actual downtime.

---

### System Reliability Modeling

#### Reliability Block Diagram (RBD) Formulas

Assuming statistically independent component failures:

| Structure | System reliability |
| --- | --- |
| Series (all must work) | $R_s=\prod_i R_i$ |
| Parallel (one suffices) | $R_p=1-\prod_i(1-R_i)$ |
| $k$-out-of-$n$ (identical, reliability $R$) | $\sum_{i=k}^{n}\binom{n}{i}R^i(1-R)^{n-i}$ |
| Two-unit cold standby, exponential, perfect switch | $e^{-\lambda t}(1+\lambda t)$ |
| Same with switching success probability $p_s$ | $e^{-\lambda t}(1+p_s\lambda t)$ |

Series systems are only as good as their weakest links; a series of many components at 0.99 each degrades quickly. Redundancy helps most on the least reliable functions.

#### Common-Cause Failures

Redundancy's benefit is limited by failures that defeat all redundant channels at once (shared power supply, software bug, environmental exposure). The **beta-factor model** splits a component's rate $\lambda$ into an independent part $(1-\beta_c)\lambda$ and a common-cause part $\beta_c\lambda$. For a parallel pair over time $t$:

$$R_{\text{pair}}(t)=\Big[1-\big(1-e^{-(1-\beta_c)\lambda t}\big)^2\Big]\,e^{-\beta_c\lambda t}$$

#### Fault Trees and Importance Measures

Fault tree analysis (FTA) works top-down from an undesired top event. For independent basic events, an OR gate has probability $1-\prod(1-p_i)$ and an AND gate $\prod p_i$. FMEA/FMECA enumerates failure modes bottom-up and feeds the basic-event rates.

The **Birnbaum importance** of component $i$ measures how much system reliability changes with that component's reliability:

$$I_B(i)=\frac{\partial R_{sys}}{\partial R_i}=R_{sys}(R_i=1)-R_{sys}(R_i=0)$$

Rank components by importance to focus design effort and redundancy.

```mermaid
flowchart LR
    S(("In")) --> C["Controller R=0.995"]
    C --> A["Arm R=0.985"]
    A --> G["Gripper R=0.980"]
    G --> V1["Camera 1 R=0.97"]
    G --> V2["Camera 2 R=0.97"]
    G --> V3["Camera 3 R=0.97"]
    V1 --> VOTE["2-of-3 voter"]
    V2 --> VOTE
    V3 --> VOTE
    VOTE --> P1["Power supply A R=0.99"]
    VOTE --> P2["Power supply B R=0.99"]
    P1 --> E(("Out"))
    P2 --> E
```

---

### Reliability Demonstration and Test Planning

#### Success-Run Testing (Binomial)

To demonstrate reliability $R$ at confidence $C$ with **zero** failures in $n$ independent trials:

$$R^{\,n}=1-C\quad\Longrightarrow\quad n=\frac{\ln(1-C)}{\ln R}$$

If the tested units run for $L$ times the mission duration and lifetimes are Weibull with known $\beta$, each unit's survival probability over the test is $R^{L^\beta}$ and the requirement becomes:

$$n=\frac{\ln(1-C)}{L^{\beta}\ln R}$$

Longer tests reduce the number of units needed, but the assumed $\beta$ must be defensible.

#### Exponential Demonstration Tests

To demonstrate $\text{MTBF}\ge\theta_L$ at confidence $C$ while allowing up to $r$ failures, the total time on test must satisfy:

$$T=\theta_L\cdot\frac{\chi^2_{C,\,2r+2}}{2}$$

Allowing failures costs additional test time but raises the chance of passing a test of a truly adequate design.

#### Accelerated Life Testing (ALT)

ALT applies elevated stress to shorten test time and extrapolates to use conditions through an **acceleration factor** $AF=\text{life}_{use}/\text{life}_{stress}$.

- **Arrhenius (temperature):** $AF=\exp\!\left[\dfrac{E_a}{k_B}\left(\dfrac{1}{T_{use}}-\dfrac{1}{T_{stress}}\right)\right]$, temperatures in kelvin, $k_B=8.617\times10^{-5}$ eV/K, $E_a$ the activation energy in eV.
- **Inverse power law (voltage, load):** $AF=(S_{stress}/S_{use})^{n}$.
- **Coffin–Manson (thermal cycling fatigue):** $AF=(\Delta T_{stress}/\Delta T_{use})^{m}$.

ALT is valid only if the stress does not introduce new failure mechanisms and the life–stress relationship holds over the extrapolation range. The parameters ($E_a$, $n$, $m$) must come from data or literature for the specific mechanism; a generic value is a risk.

---

### Robotics and Automation Applications

- **Choose the right usage measure:** joints and grippers age with cycles, motion distance, or torque-weighted revolutions, not calendar time. Analyze life in the measure that drives the mechanism, and convert using duty-cycle profiles.
- **Bearings and gear stages:** the basic rating life of a rolling bearing at 90% survival, in millions of revolutions, is $L_{10}=(C/P)^{p}$, with dynamic load rating $C$, equivalent dynamic load $P$, and exponent $p=3$ for ball and $10/3$ for roller bearings. Converting to hours: $L_{10h}=\dfrac{10^6\,L_{10}}{60\,n}$ with speed $n$ in rpm. Joint bearings often oscillate through limited angles or run at low speed, where this formula does not apply directly; use the manufacturer's method for such conditions.
- **Cables, connectors, and dress packs:** flex-cycle fatigue is typically a wear-out mechanism suited to Weibull analysis in cycles.
- **Mobile robot missions:** mission success probability combines component reliability with environmental events. Rates such as human interventions or safety stops per kilometer are Poisson-type quantities; use exact Poisson intervals (below).
- **Degradation-based reliability:** when a measurable health indicator (backlash, vibration level, battery capacity) drifts toward a failure threshold, model the degradation path. For a Wiener process with drift $v>0$, the first-passage time to threshold $D$ is inverse Gaussian with mean $D/v$. This often gives more information than waiting for failures.
- **Functional safety:** safety standards such as ISO 13849-1 and IEC 61508 express safety-function reliability with metrics like probability of dangerous failure per hour (PFH). They prescribe their own calculation methods and architectural constraints; consult the standards rather than substituting the generic formulas here.
- **AI and perception subsystems:** per-demand failure (mis-detection, planning failure) is often modeled as binomial with rate $p$; demonstrating very small $p$ needs very large trial counts, as the success-run formula shows.

```mermaid
flowchart TD
    F["Field logs, test rigs, maintenance records"] --> Q["Data cleaning: usage measure, failure mode, censoring flags"]
    Q --> M["Per-mode life analysis: Kaplan-Meier, Weibull or lognormal MLE"]
    Q --> R["Repairable analysis: NHPP trend test, ROCOF"]
    M --> S["System model: RBD, fault tree, Monte Carlo"]
    R --> S
    S --> A["Outputs: reliability at mission time, availability, B10 life"]
    A --> D{"Meets target at required confidence?"}
    D -->|"Yes"| G["Release, monitor field data"]
    D -->|"No"| H["Redesign, add redundancy, adjust maintenance, or extend test"]
    H --> F
```

---

### Worked Examples

All snippets share one random generator created in Example 1 and are meant to run **in order in the same session**. Random draws depend on the NumPy version and call order, so exact numbers may vary across versions. Outputs shown were produced with NumPy 2.4.4 and SciPy 1.17.1.

#### Example 1: Weibull Shapes, Hazard, and B10 Life

Compare a decreasing, constant, and increasing hazard with the same characteristic life $\eta=5000$ h.

```python
import numpy as np
from scipy import stats, optimize, special

rng = np.random.default_rng(2024)

def weibull_R(t, beta, eta): return np.exp(-(t / eta) ** beta)
def weibull_h(t, beta, eta): return (beta / eta) * (t / eta) ** (beta - 1)

eta = 5000.0
t = np.array([100.0, 500.0, 1000.0, 5000.0])
for beta in (0.6, 1.0, 2.5):
    R = weibull_R(t, beta, eta)
    h = weibull_h(t, beta, eta) * 1000
    mean = eta * special.gamma(1 + 1 / beta)
    b10 = eta * (-np.log(0.9)) ** (1 / beta)
    print("beta=%.1f R(t)=%s h(t)/1000h=%s MTTF=%.0f B10=%.0f" % (beta, np.round(R, 4), np.round(h, 4), mean, b10))
print("Exponential R(MTBF) = %.4f" % np.exp(-1))
```

**Output**

```text
beta=0.6 R(t)=[0.9088 0.7779 0.6834 0.3679] h(t)/1000h=[0.5738 0.3014 0.2284 0.12  ] MTTF=7523 B10=118
beta=1.0 R(t)=[0.9802 0.9048 0.8187 0.3679] h(t)/1000h=[0.2 0.2 0.2 0.2] MTTF=5000 B10=527
beta=2.5 R(t)=[0.9999 0.9968 0.9823 0.3679] h(t)/1000h=[0.0014 0.0158 0.0447 0.5   ] MTTF=4436 B10=2033
Exponential R(MTBF) = 0.3679
```

Interpretation: reliability at $t=\eta$ is 0.3679 for every $\beta$, yet the early-life behavior differs sharply. With $\beta=0.6$, 9% of units fail within 100 h (infant mortality) while the MTTF is the largest; with $\beta=2.5$ almost nothing fails early but $B_{10}$ is 2033 h and the hazard climbs steeply. An MTTF number alone hides these differences.

#### Example 2: Exponential MTBF with Confidence Limits

Eight robots run 2000 h each with repair (total time on test 16,000 h), with 5 failures observed.

```python
T_total, r, alpha = 16000.0, 5, 0.10
mtbf_hat = T_total / r
lo = 2 * T_total / stats.chi2.ppf(1 - alpha / 2, 2 * r + 2)
hi = 2 * T_total / stats.chi2.ppf(alpha / 2, 2 * r)
lo1 = 2 * T_total / stats.chi2.ppf(0.95, 2 * r + 2)
print("MTBF_hat=%.0f h, 90%% two-sided CI = (%.0f, %.0f), 95%% one-sided lower = %.0f" % (mtbf_hat, lo, hi, lo1))
print("lambda_hat = %.2e per h" % (r / T_total))
```

**Output**

```text
MTBF_hat=3200 h, 90% two-sided CI = (1522, 8121), 95% one-sided lower = 1522
lambda_hat = 3.13e-04 per h
```

Interpretation: five failures leave the MTBF uncertain by more than a factor of five. The 95% lower confidence bound (1522 h) is what can be claimed with that confidence, not the point estimate of 3200 h. The 90% two-sided lower limit and the 95% one-sided lower bound coincide because both use the same chi-square quantile. This analysis assumes a constant hazard and independent failures.

#### Example 3: Weibull MLE with Censoring, Model Comparison, and Bootstrap

Simulate 40 gearboxes from a Weibull with $\beta=2.2$ and $\eta=8000$ h, with the test stopped at 6000 h. Compare the correct censored MLE against a naive failures-only fit, test $\beta=1$, and compare candidate models.

```python
n_units, beta_true, eta_true, t_c = 40, 2.2, 8000.0, 6000.0
life = eta_true * rng.weibull(beta_true, n_units)
time = np.minimum(life, t_c)
event = (life <= t_c).astype(int)
print("units=%d failures=%d censored=%d" % (n_units, event.sum(), n_units - event.sum()))

def nll(params, t, d):
    b, e = np.exp(params[0]), np.exp(params[1])
    z = (t / e) ** b
    ll = np.sum(d * (np.log(b / e) + (b - 1) * np.log(t / e))) - np.sum(z)
    return -ll

def fit_weibull(t, d):
    x0 = [np.log(1.5), np.log(np.mean(t) * 1.2)]
    res = optimize.minimize(nll, x0, args=(t, d), method="Nelder-Mead",
                            options={"xatol": 1e-8, "fatol": 1e-10, "maxiter": 4000})
    return np.exp(res.x), -res.fun

(beta_hat, eta_hat), ll_w = fit_weibull(time, event)
b10_hat = eta_hat * (-np.log(0.9)) ** (1 / beta_hat)
mttf_hat = eta_hat * special.gamma(1 + 1 / beta_hat)
print("Weibull MLE: beta=%.3f eta=%.0f B10=%.0f MTTF=%.0f loglik=%.3f" % (beta_hat, eta_hat, b10_hat, mttf_hat, ll_w))

(beta_naive, eta_naive), _ = fit_weibull(time[event == 1], np.ones(event.sum()))
print("Naive (failures only): beta=%.3f eta=%.0f" % (beta_naive, eta_naive))

r_f = event.sum()
lam = r_f / time.sum()
ll_e = r_f * np.log(lam) - lam * time.sum()
lrt = 2 * (ll_w - ll_e)
print("Exponential MLE mean life = %.0f, loglik=%.3f" % (1 / lam, ll_e))
print("LRT beta=1: stat=%.3f p=%.2e" % (lrt, stats.chi2.sf(lrt, 1)))

def nll_ln(params, t, d):
    mu, s = params[0], np.exp(params[1])
    ll = (np.sum(d * stats.lognorm.logpdf(t, s=s, scale=np.exp(mu)))
          + np.sum((1 - d) * stats.lognorm.logsf(t, s=s, scale=np.exp(mu))))
    return -ll
res_ln = optimize.minimize(nll_ln, [np.log(np.mean(time)), np.log(0.5)], args=(time, event),
                           method="Nelder-Mead", options={"xatol": 1e-8, "fatol": 1e-10, "maxiter": 4000})
ll_ln = -res_ln.fun
aic = {"Exponential": 2 * 1 - 2 * ll_e, "Weibull": 2 * 2 - 2 * ll_w, "Lognormal": 2 * 2 - 2 * ll_ln}
print("AIC:", {k: round(float(v), 2) for k, v in aic.items()})

B = 500
b10s, betas = np.empty(B), np.empty(B)
for i in range(B):
    idx = rng.integers(0, n_units, n_units)
    (bb, ee), _ = fit_weibull(time[idx], event[idx])
    betas[i] = bb
    b10s[i] = ee * (-np.log(0.9)) ** (1 / bb)
print("Bootstrap 95%% CI beta = (%.3f, %.3f)" % tuple(np.percentile(betas, [2.5, 97.5])))
print("Bootstrap 95%% CI B10  = (%.0f, %.0f)" % tuple(np.percentile(b10s, [2.5, 97.5])))
```

**Output**

```text
units=40 failures=24 censored=16
Weibull MLE: beta=2.376 eta=6291 B10=2440 MTTF=5576 loglik=-231.691
Naive (failures only): beta=3.116 eta=4426
Exponential MLE mean life = 7981, loglik=-239.635
LRT beta=1: stat=15.887 p=6.72e-05
AIC: {'Exponential': 481.27, 'Weibull': 467.38, 'Lognormal': 472.9}
Bootstrap 95% CI beta = (1.549, 3.708)
Bootstrap 95% CI B10  = (1549, 3458)
```

Interpretation:

- The naive failures-only fit is badly biased: $\hat\eta=4426$ h versus 6291 h from the censored MLE, and $\hat\beta$ is inflated to 3.12. Discarding the 16 survivors removes exactly the long-lived units.
- The exponential model is rejected ($p\approx7\times10^{-5}$) and has the worst AIC, consistent with wear-out behavior. Forcing a constant hazard would give a mean life of 7981 h, well away from the Weibull estimate.
- Weibull has the lowest AIC (467.4) compared with lognormal (472.9).
- Generating values were $\beta=2.2$, $\eta=8000$ h, giving a true $B_{10}\approx2876$ h. The bootstrap interval for $B_{10}$ (1549 to 3458 h) contains it and for $\beta$ (1.55 to 3.71) contains 2.2. The estimated $\hat\eta=6291$ h is lower than 8000 h because this simulated sample happened to include more early failures (24) than the roughly 16 expected. That is ordinary sampling variability, and the width of the intervals reflects it.

#### Example 4: Kaplan–Meier Versus the Fitted Weibull

Nonparametric survival estimates from the same data, with Greenwood standard errors.

```python
def kaplan_meier(t, d):
    order = np.argsort(t)
    t, d = t[order], d[order]
    S, gsum, rows = 1.0, 0.0, []
    for ti in np.unique(t[d == 1]):
        n_risk = np.sum(t >= ti)
        d_i = np.sum((t == ti) & (d == 1))
        S *= 1 - d_i / n_risk
        gsum += d_i / (n_risk * (n_risk - d_i)) if n_risk > d_i else np.inf
        rows.append((ti, S, S * np.sqrt(gsum)))
    return np.array(rows)

km = kaplan_meier(time, event)
for q in (2000, 4000, 5000, 5900):
    k = km[km[:, 0] <= q][-1]
    print("t=%d S_KM=%.4f (SE %.4f)  Weibull R=%.4f" % (q, k[1], k[2], weibull_R(q, beta_hat, eta_hat)))
```

**Output**

```text
t=2000 S_KM=0.9750 (SE 0.0247)  Weibull R=0.9364
t=4000 S_KM=0.7250 (SE 0.0706)  Weibull R=0.7111
t=5000 S_KM=0.6250 (SE 0.0765)  Weibull R=0.5603
t=5900 S_KM=0.4250 (SE 0.0782)  Weibull R=0.4238
```

The parametric curve tracks the nonparametric estimate to within roughly one standard error at these times (largest gap at 5000 h: 0.065 against SE 0.077), supporting the Weibull assumption over the observed range. A parametric model is what you need to extrapolate beyond the test window; Kaplan–Meier cannot go past the last observation.

#### Example 5: Trend in a Repairable Robot (Power-Law NHPP)

Simulate failure times of one repaired system over $T=3000$ h with true $\beta=1.5$, then estimate the power-law parameters and apply the Laplace trend test.

```python
T, beta_n, eta_n = 3000.0, 1.5, 400.0
n_f = rng.poisson((T / eta_n) ** beta_n)
tf = np.sort(T * rng.random(n_f) ** (1 / beta_n))
s = np.sum(np.log(T / tf))
beta_mle = n_f / s
beta_unb = (n_f - 1) / s
eta_mle = T / n_f ** (1 / beta_mle)
U = (tf.mean() - T / 2) / (T * np.sqrt(1 / (12 * n_f)))
print("failures=%d beta_mle=%.3f beta_unbiased=%.3f eta=%.1f" % (n_f, beta_mle, beta_unb, eta_mle))
print("Laplace U=%.3f two-sided p=%.4f" % (U, 2 * stats.norm.sf(abs(U))))
rocof_T = beta_mle * n_f / T
print("Instantaneous ROCOF at T = %.5f per h (MTBF_inst = %.1f h)" % (rocof_T, 1 / rocof_T))
```

**Output**

```text
failures=23 beta_mle=1.306 beta_unbiased=1.249 eta=271.9
Laplace U=1.589 two-sided p=0.1120
Instantaneous ROCOF at T = 0.01001 per h (MTBF_inst = 99.9 h)
```

Interpretation: the estimates point toward deterioration ($\hat\beta>1$), but the Laplace test does not reject a constant failure rate at the 5% level ($p=0.112$), even though the data were generated with $\beta=1.5$. With only 23 failures the trend test has limited power. The instantaneous MTBF at the end of observation (about 100 h) is what a maintenance planner should use, not the overall average $T/n\approx130$ h.

#### Example 6: Reliability Demonstration Test Plans

```python
def success_run_n(R, C, L=1.0, beta=1.0):
    return np.log(1 - C) / (L ** beta * np.log(R))

for Rr, Cc in [(0.90, 0.90), (0.95, 0.90), (0.99, 0.95), (0.999, 0.95)]:
    x = success_run_n(Rr, Cc)
    print("R=%.3f C=%.2f -> n=%.2f -> %d" % (Rr, Cc, x, int(np.ceil(x))))
x = success_run_n(0.99, 0.95, L=2.0, beta=2.0)
print("R=0.99 C=0.95 with test = 2x mission, beta=2 -> n=%.2f -> %d" % (x, int(np.ceil(x))))
for rf in (0, 1, 2):
    Ttest = 5000 * stats.chi2.ppf(0.90, 2 * rf + 2) / 2
    print("MTBF>=5000 h at 90%% confidence, %d failures allowed: total test time = %.0f h" % (rf, Ttest))
```

**Output**

```text
R=0.900 C=0.90 -> n=21.85 -> 22
R=0.950 C=0.90 -> n=44.89 -> 45
R=0.990 C=0.95 -> n=298.07 -> 299
R=0.999 C=0.95 -> n=2994.23 -> 2995
R=0.99 C=0.95 with test = 2x mission, beta=2 -> n=74.52 -> 75
MTBF>=5000 h at 90% confidence, 0 failures allowed: total test time = 11513 h
MTBF>=5000 h at 90% confidence, 1 failures allowed: total test time = 19449 h
MTBF>=5000 h at 90% confidence, 2 failures allowed: total test time = 26612 h
```

Interpretation: demonstrating 99.9% reliability at 95% confidence needs almost 3000 failure-free trials, which is impractical for physical hardware and motivates test extension (75 units instead of 299 when testing at twice mission length with a justified $\beta=2$), accelerated testing, or model-based analysis. Allowing one failure raises the required test time from 11,513 h to 19,449 h.

#### Example 7: System Reliability, Common Cause, and Availability

```python
def parallel(*Rs): return 1 - np.prod([1 - r for r in Rs])
def k_of_n(k, n, R): return sum(special.comb(n, i) * R**i * (1 - R) ** (n - i) for i in range(k, n + 1))

R_ctrl, R_arm, R_grip = 0.995, 0.985, 0.980
R_vis = k_of_n(2, 3, 0.97)
R_pwr = parallel(0.99, 0.99)
R_sys = R_ctrl * R_arm * R_grip * R_vis * R_pwr
print("2oo3 vision=%.5f dual power=%.5f system=%.5f" % (R_vis, R_pwr, R_sys))

lam_c, t_m, beta_f = 1e-4, 1000.0, 0.1
R1 = np.exp(-lam_c * t_m)
R_ind = 1 - (1 - R1) ** 2
R_ccf = (1 - (1 - np.exp(-(1 - beta_f) * lam_c * t_m)) ** 2) * np.exp(-beta_f * lam_c * t_m)
print("Single=%.5f Dual independent=%.5f Dual with beta-factor 0.1=%.5f" % (R1, R_ind, R_ccf))

lam_r, mu_r = 1 / 3200, 1 / 8
A_ss = mu_r / (lam_r + mu_r)
A_24 = A_ss + lam_r / (lam_r + mu_r) * np.exp(-(lam_r + mu_r) * 24)
print("Steady-state A=%.5f A(24h)=%.5f downtime=%.1f h/yr" % (A_ss, A_24, 8760 * (1 - A_ss)))
```

**Output**

```text
2oo3 vision=0.99735 dual power=0.99990 system=0.95784
Single=0.90484 Dual independent=0.99094 Dual with beta-factor 0.1=0.98272
Steady-state A=0.99751 A(24h)=0.99763 downtime=21.8 h/yr
```

Interpretation:

- Redundancy makes vision (0.99735) and power (0.99990) nearly transparent, so the mission reliability of 0.958 is limited by the non-redundant series elements, mainly the gripper (0.980) and arm (0.985). Spend reliability effort there.
- A 10% common-cause fraction raises the dual-supply unreliability from about 0.0091 to 0.0173, nearly doubling it. Independence assumptions overstate redundancy benefits.
- With MTBF of 3200 h and MTTR of 8 h, steady-state availability is 0.99751, about 22 h of downtime per year. Halving MTTR helps availability as much as doubling MTBF.

#### Example 8: Monte Carlo Check of a 2-of-3 Structure

```python
lam_m, t_mc, N = 1e-3, 500.0, 200000
Rc = np.exp(-lam_m * t_mc)
analytic = 3 * Rc**2 - 2 * Rc**3
sim_life = rng.exponential(1 / lam_m, size=(N, 3))
sim = np.mean((sim_life > t_mc).sum(axis=1) >= 2)
print("Analytic=%.4f Simulated=%.4f (SE %.4f)" % (analytic, sim, np.sqrt(sim * (1 - sim) / N)))
```

**Output**

```text
Analytic=0.6574 Simulated=0.6597 (SE 0.0011)
```

The simulation agrees with the closed form to within about two standard errors. Always report the simulation standard error; Monte Carlo is the fallback when structures involve repair, dependencies, or non-exponential lives that have no closed-form solution.

#### Example 9: Acceleration Factor, Event-Rate Interval, and Bearing Life

```python
kB, Ea, Tu, Ts = 8.617333262e-5, 0.7, 40 + 273.15, 85 + 273.15
AF = np.exp(Ea / kB * (1 / Tu - 1 / Ts))
print("Arrhenius AF=%.1f; test hours for 43800 h use = %.0f" % (AF, 43800 / AF))

kk, expo = 7, 420.0
lo_p = stats.chi2.ppf(0.025, 2 * kk) / 2
hi_p = stats.chi2.ppf(0.975, 2 * kk + 2) / 2
print("Interventions: rate=%.3f per 100 km, 95%% CI=(%.3f, %.3f)" % (100 * kk / expo, 100 * lo_p / expo, 100 * hi_p / expo))

C_, P_, p_ = 25.0, 5.0, 3
L10 = (C_ / P_) ** p_
n_rpm = 20.0
print("L10=%.0f million rev; L10h at %.0f rpm = %.0f h" % (L10, n_rpm, 1e6 * L10 / (60 * n_rpm)))
```

**Output**

```text
Arrhenius AF=26.0; test hours for 43800 h use = 1683
Interventions: rate=1.667 per 100 km, 95% CI=(0.670, 3.434)
L10=125 million rev; L10h at 20 rpm = 104167 h
```

Interpretation:

- With an assumed activation energy of 0.7 eV, testing at 85 °C instead of 40 °C accelerates a thermally driven mechanism by about 26, so five years of continuous use would be emulated in roughly 1683 h. The result is only as valid as the assumed $E_a$ and the single-mechanism assumption.
- Seven interventions in 420 km give a rate of 1.67 per 100 km, but the exact 95% Poisson interval (0.67 to 3.43) spans a factor of five. Small event counts carry large uncertainty.
- The bearing example gives a basic rating life of 125 million revolutions, about 104,000 h at a constant 20 rpm; treat this as an illustration of the formula, since real joint duty cycles differ (see the oscillation caveat above).

---

### Common Pitfalls

- **Treating MTBF as a lifetime guarantee**, or as meaningful without a stated usage measure, operating conditions, and confidence bound.
- **Ignoring censoring** or dropping survivors, which biases estimates toward short lives.
- **Assuming a constant hazard by default.** Mechanical wear typically has $\beta>1$; test the assumption before using exponential formulas or MTBF arithmetic.
- **Fitting one distribution to mixed failure modes** or mixed populations, producing meaningless shape parameters.
- **Applying lifetime distributions to repairable-system failure sequences** instead of point-process models.
- **Assuming independence** in RBDs and ignoring common-cause failures, shared environments, and maintenance errors.
- **Extrapolating tails or accelerated-test results** beyond the data and the validated life–stress relationship.
- **Reporting point estimates without confidence bounds**, particularly with fewer than about ten failures.
- **Mixing calendar time and usage measures** across units with different duty cycles.
- **Over-trusting handbook failure rates** (for example, from prediction standards) as measured field reliability. They are generic estimates and can differ substantially from observed performance.

---

**Conclusion**

Reliability statistics turns failure data and engineering models into quantified statements about survival, failure rates, and availability. The essential skills are to choose a lifetime model consistent with the physical failure mechanism, estimate it correctly from censored data with honest uncertainty, propagate component reliabilities through system structures including common-cause effects, and plan tests that demonstrate targets with feasible sample sizes. In robotics, where hardware trials are costly and field data are heterogeneous and censored, these tools are what make design, maintenance, and release decisions defensible.

**Related Topics**

- Bayesian reliability analysis and prior elicitation for scarce failure data
- Degradation modeling: Wiener, gamma, and inverse Gaussian processes
- Cox proportional hazards and regression models for life data with covariates
- Markov models and Petri nets for repairable and maintained systems
- Fault tree analysis, minimal cut sets, and FMEA/FMECA
- Reliability growth models (Duane, Crow–AMSAA projection)
- Prognostics and health management (remaining useful life estimation)
- Preventive and condition-based maintenance optimization
- Accelerated life testing design and stress–strength interference
- Functional safety metrics (PFH, diagnostic coverage, safe failure fraction)