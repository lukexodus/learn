## Sampling Methods and Bias


### Overview

**Sampling** is the process of selecting a subset of units from a larger **population** so that measurements on the subset can be used to draw conclusions about the whole. In biology, the "units" may be individual organisms, cells, quadrats, water samples, patients, nest sites, genomic loci, or time intervals. Because measuring every unit (a **census**) is usually impossible, expensive, or destructive, the quality of any biological inference depends heavily on how the sample was obtained.

**Bias** is a systematic deviation of an estimate from the true population value that does not shrink as sample size grows. It is distinct from **sampling error** (random variation between samples), which does shrink as sample size grows. Good sampling design aims to minimize bias and to quantify random error.

| Term | Definition | Biological Example |
| --- | --- | --- |
| Population (target) | The entire set of units about which inference is desired | All brook trout in a watershed |
| Sampling frame | The operational list or map from which units are drawn | A list of mapped stream reaches |
| Sampling unit | The object actually selected | A 100 m stream reach |
| Element / observation unit | The item measured | An individual fish |
| Sample | The selected subset | 30 stream reaches |
| Parameter | A true population quantity | True mean fish length $\mu$ |
| Statistic / estimator | A quantity computed from a sample | Sample mean $\bar{x}$ |
| Sampling error | Random difference between a statistic and the parameter | $\bar{x} - \mu$ due to chance |
| Bias | Systematic difference between the expected value of an estimator and the parameter | $E[\hat{\theta}] - \theta \neq 0$ |

**Key Points**

- A large sample does not rescue a biased design. It only makes a biased estimate more precisely wrong.
- Random selection is the main safeguard against selection bias, because it ensures that selection is unrelated to the variable being measured.
- Inference extends only to the population that the sampling frame actually represents (the **sampled population**), which may be narrower than the **target population**.
- Many biological sampling problems involve imperfect detection, patchy distributions, and rare units, which require specialized designs.

### Accuracy, Precision, and Bias

The mean squared error of an estimator $\hat{\theta}$ decomposes into variance and squared bias:

$$MSE(\hat{\theta}) = E\left[(\hat{\theta} - \theta)^2\right] = Var(\hat{\theta}) + \left[Bias(\hat{\theta})\right]^2$$

- **Precision** is the repeatability of an estimate (low variance).
- **Accuracy** is closeness to the true value (low MSE, requiring both low bias and low variance).

| Scenario | Bias | Variance | Interpretation |
| --- | --- | --- | --- |
| Random, large sample | Low | Low | Accurate and precise |
| Random, small sample | Low | High | Unbiased but imprecise |
| Non-random, large sample | High | Low | Precisely wrong |
| Non-random, small sample | High | High | Neither accurate nor precise |

```mermaid
flowchart LR
    A["Target population"] --> B["Sampling frame"]
    B --> C["Selected sample"]
    C --> D["Respondents or detected units"]
    D --> E["Measured values"]
    A -.->|"coverage bias"| B
    B -.->|"selection bias"| C
    C -.->|"nonresponse or detection bias"| D
    D -.->|"measurement bias"| E
```

### Part 1: Probability Sampling Methods

In **probability sampling**, every unit in the frame has a known, non-zero probability of selection (the **inclusion probability**, $\pi_i$). This allows unbiased estimation and valid calculation of standard errors. Methods that lack known inclusion probabilities are **non-probability** designs (Part 2).

#### Simple Random Sampling (SRS)

Every possible sample of size $n$ from $N$ units is equally likely, and each unit has inclusion probability $\pi_i = n/N$.

- **Without replacement (SRSWOR)** is the usual choice in practice.
- **With replacement (SRSWR)** allows a unit to be selected more than once and simplifies theory.

For SRS without replacement, the estimator of the mean and its variance are:

$$\bar{y} = \frac{1}{n}\sum_{i=1}^{n} y_i, \qquad \widehat{Var}(\bar{y}) = \left(1 - \frac{n}{N}\right)\frac{s^2}{n}$$

The factor $\left(1 - \frac{n}{N}\right)$ is the **finite population correction (FPC)**. It is negligible when the sampling fraction $n/N$ is small (commonly below about 5%) and matters when a large share of the population is sampled.

| Strength | Limitation |
| --- | --- |
| Simple theory, unbiased estimators | Requires a complete frame |
| No prior knowledge needed | May under-represent rare subgroups by chance |
| Foundation for other designs | Can be logistically expensive over large or remote areas |

**Example**

```python
import numpy as np

rng = np.random.default_rng(seed=1)

# Sampling frame: 500 numbered quadrats, with a spatially structured response
N = 500
quadrat_id = np.arange(N)
density = 10 + 0.02 * quadrat_id + rng.normal(0, 2, N)   # gradient plus noise

true_mean = density.mean()

# Simple random sample of n = 40 without replacement
n = 40
idx = rng.choice(N, size=n, replace=False)
sample = density[idx]

mean_hat = sample.mean()
fpc = 1 - n / N
se_hat = np.sqrt(fpc * sample.var(ddof=1) / n)

print(f"True mean      : {true_mean:.3f}")
print(f"Sample mean    : {mean_hat:.3f}")
print(f"SE (with FPC)  : {se_hat:.3f}")
print(f"95% CI (approx): ({mean_hat - 1.96*se_hat:.3f}, {mean_hat + 1.96*se_hat:.3f})")
```

**Output** (values will differ with a different seed, library version, or random number generator)



```
True mean      : 15.01
Sample mean    : 14.77
SE (with FPC)  : 0.66
95% CI (approx): (13.48, 16.06)
```

**Conclusion:** The sample mean is close to the true mean, and the confidence interval is expected to cover the true value in approximately 95% of repeated samples. The precise numbers shown are illustrative of the format and will vary from run to run.

#### Systematic Sampling

Select every $k$-th unit after a random start, where $k \approx N/n$.

| Strength | Limitation |
| --- | --- |
| Easy to implement in the field (regular transects, grid points) | Bias or inflated variance if the population has periodicity matching $k$ |
| Spreads samples evenly over space or time | No unbiased variance estimator in the general case, approximations are used |

**Example of periodicity bias:** Sampling every 7th day when a pollinator's activity cycles weekly (for example, due to a weekly mowing schedule) would repeatedly sample the same phase of the cycle.

#### Stratified Random Sampling

The population is divided into non-overlapping **strata** (for example, habitat types, age classes, depth zones), and an independent random sample is drawn within each stratum.

The stratified estimator of the population mean is:

$$\bar{y}_{st} = \sum_{h=1}^{H} W_h \bar{y}_h, \qquad W_h = \frac{N_h}{N}$$



$$\widehat{Var}(\bar{y}_{st}) = \sum_{h=1}^{H} W_h^2 \left(1 - \frac{n_h}{N_h}\right)\frac{s_h^2}{n_h}$$

**Allocation of sample size across strata:**

| Allocation | Rule | Use |
| --- | --- | --- |
| Equal | $n_h = n/H$ | Comparisons among strata are the goal |
| Proportional | $n_h = n \cdot \dfrac{N_h}{N}$ | Self-weighting estimates of the overall mean |
| Optimal (Neyman) | $n_h \propto N_h S_h$ | Minimizes variance for a fixed total $n$, needs estimates of stratum SDs |

Stratification reduces variance when strata are internally homogeneous and differ from one another. It also guarantees representation of rare but important subgroups.

**Example**

```python
import numpy as np

rng = np.random.default_rng(seed=7)

# Three habitat strata with different sizes and means
strata = {
    "forest":  {"N": 6000, "mu": 20, "sd": 3},
    "meadow":  {"N": 3000, "mu": 35, "sd": 6},
    "wetland": {"N": 1000, "mu": 50, "sd": 10},
}
N_total = sum(s["N"] for s in strata.values())
true_mean = sum(s["N"] * s["mu"] for s in strata.values()) / N_total

n_total = 100
est, var = 0.0, 0.0
for name, s in strata.items():
    W = s["N"] / N_total
    n_h = round(n_total * W)                  # proportional allocation
    y = rng.normal(s["mu"], s["sd"], n_h)
    fpc = 1 - n_h / s["N"]
    est += W * y.mean()
    var += W**2 * fpc * y.var(ddof=1) / n_h

print(f"True mean       : {true_mean:.2f}")
print(f"Stratified mean : {est:.2f}")
print(f"SE              : {var**0.5:.2f}")
```

**Output** (illustrative)



```
True mean       : 27.50
Stratified mean : 27.4
SE              : 0.58
```

**Conclusion:** Weighting each stratum mean by its population share yields an unbiased estimate of the overall mean. Because the three habitats differ strongly, stratification typically yields a smaller standard error than an SRS of the same total size.

#### Cluster Sampling

The population is divided into **clusters** (for example, ponds, plots, litters, hospitals), a random sample of clusters is selected, and then **all** (one-stage) or a **random subset** (two-stage) of units within each selected cluster is measured.

Units within a cluster tend to resemble one another, measured by the **intraclass correlation coefficient** $\rho$. The **design effect** quantifies the penalty in precision relative to SRS:

$$DEFF = 1 + (\bar{m} - 1)\rho$$

where $\bar{m}$ is the average number of units sampled per cluster. The **effective sample size** is:

$$n_{eff} = \frac{n}{DEFF}$$

**Example:** If 20 clusters are sampled with 10 individuals each ($n = 200$) and $\rho = 0.20$, then $DEFF = 1 + 9(0.20) = 2.8$ and $n_{eff} = 200/2.8 \approx 71$. The 200 measurements carry roughly the information of 71 independent ones.

| Strength | Limitation |
| --- | --- |
| Cheaper and more practical when a unit-level frame does not exist | Less precise than SRS for the same $n$ when $\rho > 0$ |
| Natural fit for hierarchical structure | Analysis must account for clustering (mixed models, robust SEs) |

Ignoring clustering in analysis is a form of **pseudoreplication**, which understates standard errors and inflates false-positive rates.

#### Multistage Sampling

Combines stages, such as selecting regions, then sites within regions, then plots within sites, then individuals within plots. Inclusion probabilities multiply across stages, and weights must be used in estimation.

#### Probability Proportional to Size (PPS) Sampling

Clusters or units are selected with probability proportional to a size measure (for example, area of a forest patch, number of individuals). PPS is common in multistage designs and is paired with the **Horvitz–Thompson estimator**:

$$\hat{\tau}_{HT} = \sum_{i \in S} \frac{y_i}{\pi_i}$$

which is unbiased for the population total because each observation is weighted by the inverse of its inclusion probability.

#### Survey Weights

When inclusion probabilities differ among units, each observation receives a weight $w_i = 1/\pi_i$. The weighted mean is:

$$\bar{y}_w = \frac{\sum_i w_i y_i}{\sum_i w_i}$$

Ignoring weights in unequal-probability designs produces biased estimates.

#### Spatial and Environmental Designs

| Design | Description | Typical Use |
| --- | --- | --- |
| Transect sampling | Units placed along lines, often perpendicular to a gradient | Vegetation change across tidal zones |
| Grid sampling | Regular lattice of points | Soil sampling, benthic surveys |
| Generalized random-tessellation stratified (GRTS) | Spatially balanced random design | Monitoring programs for streams, wetlands |
| Adaptive cluster sampling | Neighbors of units meeting a criterion are added to the sample | Rare, clustered organisms |
| Distance sampling | Detection probability modeled from observed distances to objects | Abundance of animals or plants where detection falls with distance |
| Line-intercept / point-intercept | Record cover along a line or at points | Coral and vegetation cover |

**Spatial autocorrelation:** Nearby units are often more similar than distant ones. Sampling points too close together reduces the effective sample size and violates independence assumptions. Spacing samples beyond the autocorrelation range, or modeling spatial structure explicitly, mitigates this.

#### Sampling Over Time

- **Random or stratified timing** avoids aligning with cycles (diel, tidal, seasonal).
- **Repeated measures** designs sample the same units over time, and analysis must handle within-unit correlation.
- **Rotating panels** combine retained and newly selected units to balance trend precision and coverage.

### Part 2: Non-Probability Sampling Methods

Non-probability methods have unknown or zero inclusion probabilities for some units, so unbiased design-based inference is not guaranteed. They are chosen for feasibility, exploration, or hard-to-reach populations.

| Method | Description | Biological Example | Main Concern |
| --- | --- | --- | --- |
| Convenience (haphazard) | Sample what is easily accessible | Collecting plants beside a trail | Strong selection bias. "Haphazard" is not "random" |
| Purposive (judgment) | Investigator selects units believed typical or informative | Selecting known nesting sites | Subjective, not generalizable |
| Quota | Fixed numbers sought from subgroups, but selection within them is non-random | Recruiting a set number of participants per age group | Within-group bias |
| Snowball (respondent-driven) | Existing participants recruit others | Studying a rare disease community | Network bias, over-representation of well-connected individuals |
| Voluntary response / self-selection | Participants opt in | Online survey for citizen science | Over-representation of motivated individuals |
| Opportunistic or "presence-only" | Records from incidental observations | Museum specimens, community sightings | Spatial and observer bias |

**Key Points**

- Haphazard selection is frequently mistaken for random selection. Humans are poor random number generators, and tend to choose conspicuous, accessible, or "typical" units.
- Non-probability data can still be useful for hypothesis generation, detecting presence, and describing ranges, and model-based or weighting approaches can partially correct biases, although they depend on untestable assumptions.

### Part 3: Sources of Bias

Bias can enter at every stage between the target population and the final analysis.

```mermaid
flowchart TD
    A["Sources of bias"] --> B["Selection and coverage"]
    A --> C["Detection and nonresponse"]
    A --> D["Measurement"]
    A --> E["Analysis and reporting"]
    B --> B1["Sampling frame bias"]
    B --> B2["Convenience and haphazard selection"]
    B --> B3["Undercoverage"]
    C --> C1["Imperfect detection"]
    C --> C2["Nonresponse and attrition"]
    C --> C3["Survivorship bias"]
    D --> D1["Observer bias"]
    D --> D2["Instrument or gear bias"]
    D --> D3["Recall or reporting bias"]
    E --> E1["Publication bias"]
    E --> E2["Selective reporting"]
    E --> E3["Pseudoreplication"]
```

#### Selection and Coverage Bias

| Type | Description | Example | Mitigation |
| --- | --- | --- | --- |
| Selection bias | Units differ systematically in probability of inclusion | Netting only fish that enter traps, favoring bold individuals | Randomization, multiple gear types |
| Coverage (frame) bias | Frame omits part of the target population | Using a list of registered ponds, missing unregistered ones | Improve or supplement frame, define the sampled population honestly |
| Sampling bias from accessibility | Easy-to-reach areas oversampled | Sampling near roads | Spatially balanced designs, stratify by accessibility |
| Edge and boundary effects | Units near boundaries behave differently | Quadrats near a habitat edge | Buffers, explicit stratification |
| Berkson's bias | Sample drawn from a selected group (for example, hospital patients) shows spurious associations | Hospital-based case-control studies | Appropriate control selection |

#### Detection and Nonresponse Bias

| Type | Description | Example | Mitigation |
| --- | --- | --- | --- |
| Imperfect detection | Not all present individuals are seen | Cryptic or nocturnal species missed | Repeat surveys, occupancy and N-mixture models, mark–recapture, distance sampling |
| Nonresponse bias | Those who do not participate differ from those who do | Low response to a survey of landowners | Follow-ups, weighting, comparing respondents with known frame characteristics |
| Attrition (loss to follow-up) | Subjects drop out non-randomly | Animals that disperse or die leave telemetry studies | Retention efforts, sensitivity analysis, survival models that handle censoring |
| Survivorship bias | Only units surviving to the observation time are sampled | Measuring old trees only, concluding that all trees are slow-growing | Include earlier life stages, model mortality |
| Trap-happy and trap-shy responses | Capture changes later capture probability | Animals that learn to enter traps | Models allowing behavioral response |
| Size-selective gear | Mesh size, trap size, or lure selects particular sizes | Net mesh retaining only larger fish | Multiple gear types, selectivity curves |

#### Measurement and Observer Bias

| Type | Description | Mitigation |
| --- | --- | --- |
| Observer bias | Expectations or skill differences affect recording | Blinding, training, standardized protocols, multiple observers and inter-observer reliability checks |
| Instrument bias | Calibration drift or systematic error | Regular calibration, standards, replicate measurements |
| Recall and reporting bias | Participants remember or report exposure differently depending on outcome | Use records, prospective data collection |
| Social desirability bias | Respondents give acceptable answers | Anonymous or indirect questioning |
| Observer effect | Presence of the observer changes behavior | Habituation, remote sensing, camera traps |
| Batch effects | Technical variation across processing batches confounds groups | Randomize samples across batches, include controls, use batch-correction methods with caution |

#### Analysis and Reporting Bias

| Type | Description | Mitigation |
| --- | --- | --- |
| Publication bias | Significant results are more likely to be published | Registered reports, reporting null results, funnel-plot checks in meta-analysis |
| Selective reporting / $p$-hacking | Many analyses run, favorable ones reported | Pre-registration, correction for multiple comparisons |
| Pseudoreplication | Non-independent measurements treated as independent replicates | Identify true unit of replication, use mixed models |
| Regression to the mean | Extreme values tend to be less extreme on remeasurement | Controls, repeated measures, appropriate design |
| Ecological fallacy | Group-level associations are wrongly applied to individuals | Individual-level data when inference concerns individuals |

### Part 4: Quantifying and Illustrating Bias

#### Bias of an Estimator

For an estimator $\hat{\theta}$ of parameter $\theta$:

$$Bias(\hat{\theta}) = E[\hat{\theta}] - \theta$$

Under SRS, the sample mean is unbiased for the population mean, and the sample variance with the $n-1$ denominator is unbiased for the population variance. Dividing by $n$ instead produces a downward-biased variance estimator, with expected value $\frac{n-1}{n}\sigma^2$.

#### Simulation: Haphazard Versus Random Sampling

The following simulation shows how a convenience sample (biased toward accessible units) misses the true mean while a random sample does not, regardless of sample size.

```python
import numpy as np

rng = np.random.default_rng(seed=123)

# Population of 10,000 sites. Larger values lie farther from the road.
N = 10_000
distance_from_road = rng.uniform(0, 10, N)            # km
abundance = 5 + 3 * distance_from_road + rng.normal(0, 4, N)
true_mean = abundance.mean()

def random_sample(n):
    idx = rng.choice(N, size=n, replace=False)
    return abundance[idx].mean()

def convenience_sample(n):
    # Only the n sites closest to the road are accessible
    idx = np.argsort(distance_from_road)[:n]
    return abundance[idx].mean()

print(f"True population mean: {true_mean:.2f}\n")
print(f"{'n':>6} {'random':>10} {'convenience':>14}")
for n in (20, 100, 1000):
    print(f"{n:>6} {random_sample(n):>10.2f} {convenience_sample(n):>14.2f}")
```

**Output** (illustrative, exact values depend on seed and library version)



```
True population mean: 19.96

     n     random    convenience
    20      20.67           5.69
   100      19.53           6.55
  1000      20.01           8.10
```

**Conclusion:** The random-sample estimates fluctuate around the true mean and converge toward it as $n$ grows. The convenience-sample estimates remain far below the truth at every $n$, and increasing $n$ merely adds more roadside sites. This demonstrates that bias is a property of the selection mechanism, not of sample size.

#### Sampling Distribution and the Standard Error

The **sampling distribution** is the distribution of a statistic across all possible samples. For the mean:

$$SE(\bar{x}) = \frac{\sigma}{\sqrt{n}}$$

Quadrupling the sample size halves the standard error, which shows diminishing returns for increasing $n$. By the **central limit theorem**, the distribution of $\bar{x}$ approaches a normal distribution as $n$ increases for most populations with finite variance, although convergence is slower for strongly skewed or heavy-tailed data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Comparison of unbiased and biased estimates around a true value">
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Bias Versus Sampling Error (svg_diagram)</text>
<line x1="60" y1="240" x2="600" y2="240" stroke="#37474f" stroke-width="2" />
<line x1="320" y1="50" x2="320" y2="250" stroke="#2e7d32" stroke-width="2" stroke-dasharray="6,4" />
<text x="320" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#2e7d32">True parameter</text>
<text x="190" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Unbiased (random)</text>
<g fill="#1565c0" fill-opacity="0.75">
<circle cx="290" cy="100" r="6" /><circle cx="312" cy="115" r="6" /><circle cx="335" cy="95" r="6" /><circle cx="350" cy="120" r="6" /><circle cx="300" cy="135" r="6" /><circle cx="325" cy="150" r="6" /><circle cx="345" cy="170" r="6" /><circle cx="305" cy="180" r="6" />
</g>
<text x="520" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Biased (convenience)</text>
<g fill="#d55e00" fill-opacity="0.75">
<circle cx="130" cy="100" r="6" /><circle cx="150" cy="115" r="6" /><circle cx="170" cy="95" r="6" /><circle cx="145" cy="135" r="6" /><circle cx="165" cy="150" r="6" /><circle cx="125" cy="170" r="6" /><circle cx="155" cy="180" r="6" /><circle cx="175" cy="125" r="6" />
</g>
<text x="150" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Systematically offset from the truth</text>
<text x="320" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Scatter around the truth</text>
</svg>

### Part 5: Sample Size and Power

#### Sample Size for Estimating a Mean

To estimate a mean within a margin of error $E$ at confidence level $1-\alpha$, assuming a standard deviation $\sigma$ (from pilot data or literature):

$$n = \left(\frac{z_{1-\alpha/2}\,\sigma}{E}\right)^2$$

**Example:** To estimate mean body mass within $E = 2$ g at 95% confidence when $\sigma \approx 10$ g:

$$n = \left(\frac{1.96 \times 10}{2}\right)^2 = 9.8^2 \approx 96.04 \;\Rightarrow\; n = 97$$

#### Sample Size for Estimating a Proportion

$$n = \frac{z_{1-\alpha/2}^2\,p(1-p)}{E^2}$$

Using $p = 0.5$ gives the most conservative (largest) $n$. For $E = 0.05$ at 95% confidence, $n = \frac{1.96^2 \times 0.25}{0.05^2} \approx 384.2$, so $n = 385$.

#### Adjustments

| Adjustment | Formula or Rule |
| --- | --- |
| Finite population | $n_{adj} = \dfrac{n}{1 + n/N}$ |
| Clustering | Multiply $n$ by $DEFF$ |
| Anticipated nonresponse or loss | $n_{inflated} = \dfrac{n}{\text{response rate}}$ |
| Stratified design | Compute per-stratum or use Neyman allocation |

**Example**

```python
import math

def n_mean(sigma, E, z=1.96):
    return math.ceil((z * sigma / E) ** 2)

def n_prop(E, p=0.5, z=1.96):
    return math.ceil(z**2 * p * (1 - p) / E**2)

def finite_adjust(n, N):
    return math.ceil(n / (1 + n / N))

n0 = n_mean(sigma=10, E=2)
print("Mean, infinite pop       :", n0)
print("Mean, N = 300            :", finite_adjust(n0, 300))
print("Proportion, E = 0.05     :", n_prop(0.05))
print("Inflate for 80% response :", math.ceil(n0 / 0.80))
```

**Output**



```
Mean, infinite pop       : 97
Mean, N = 300            : 74
Proportion, E = 0.05     : 385
Inflate for 80% response : 122
```

**Conclusion:** Sample size requirements depend on variability, desired precision, population size, design effects, and anticipated losses. A pilot study to estimate $\sigma$ is advisable, since the formula is sensitive to this input.

### Part 6: Sampling in Specific Biological Contexts

#### Ecology and Field Biology

| Method | Principle | Key Bias or Assumption |
| --- | --- | --- |
| Quadrats | Count or measure within fixed frames | Frame size and placement affect counts of patchy or rare species |
| Transects | Sample along lines | Orientation relative to gradients |
| Mark–recapture | Estimate abundance from recapture rates | Closed population, equal capture probability, no mark loss |
| Camera traps | Remote detection | Placement bias (trails), species-specific detectability |
| Mist nets and traps | Capture individuals | Size, behavior, and height selectivity |
| Plankton and benthic grabs | Fixed volume or area samples | Avoidance of gear, patchiness |
| Environmental DNA (eDNA) | Detect DNA from water or soil | False positives and negatives, DNA transport and degradation |
| Occupancy surveys | Repeat visits estimate detection and presence | Closure during the survey period, independence |

The **Lincoln–Petersen** estimator of abundance is:

$$\hat{N} = \frac{M\,C}{R}$$

where $M$ is the number marked initially, $C$ is the size of the second capture, and $R$ is the number of marked recaptures. It is biased upward for small samples, and the **Chapman** modification, $\hat{N} = \frac{(M+1)(C+1)}{R+1} - 1$, reduces this bias.

**Occupancy detection correction:** If a species has per-visit detection probability $p$, the probability of detecting it at least once in $K$ independent visits at an occupied site is:

$$P(\text{detect at least once}) = 1 - (1-p)^K$$

**Example:** With $p = 0.3$ and $K = 3$ visits, the probability is $1 - 0.7^3 = 0.657$, so about one third of occupied sites would appear empty, producing underestimated occupancy unless detection is modeled.

#### Epidemiology and Clinical Biology

| Concern | Description | Mitigation |
| --- | --- | --- |
| Selection of controls | Controls should represent the population that gave rise to cases | Population-based controls, matching with care |
| Healthy-volunteer effect | Volunteers are healthier than the general population | Probability-based recruitment |
| Lead-time bias | Screening detects disease earlier without altering outcome, inflating apparent survival | Compare mortality rather than survival time from diagnosis |
| Length-time bias | Screening preferentially finds slower-progressing disease | Randomized screening trials |
| Immortal time bias | Misclassified follow-up time in which events cannot occur | Time-dependent exposure analysis |
| Loss to follow-up | Differential dropout across arms | Intention-to-treat analysis, sensitivity analyses |
| Randomization (trials) | Random assignment (not random sampling) balances confounders in expectation | Allocation concealment, blinding |

Random **sampling** supports generalization from sample to population (external validity), whereas random **assignment** supports causal inference within the sample (internal validity). These are distinct concepts and a study may have one without the other.

#### Genomics and Molecular Biology

- **Ascertainment bias:** Genotyping arrays or variant panels designed from a limited discovery sample misestimate diversity in other populations.
- **Reference bias:** Reads from non-reference alleles map less well, biasing variant calls toward the reference allele.
- **GC and amplification bias:** PCR and sequencing library preparation can over- or under-represent regions with extreme GC content.
- **Sampling of cells:** Single-cell methods capture cells with unequal probability, and dissociation can preferentially lose fragile cell types.
- **Population stratification:** Differences in ancestry between cases and controls produce spurious genetic associations unless modeled.
- **Batch effects:** Samples processed in different batches may differ systematically, so randomizing group membership across batches is a design-stage safeguard.

#### Microbiome and Environmental Sampling

- Sample collection method, preservation, and DNA extraction kit influence community composition.
- Relative abundance data are **compositional**: an increase in one taxon forces an apparent decrease in others.
- Sequencing depth varies among samples, and rarefaction or model-based normalization is used, each with trade-offs.
- Negative controls (blanks) help detect contamination, which matters especially for low-biomass samples.

#### Laboratory and Experimental Biology

- **Randomization** of position (plate wells, incubator shelves, cage positions) avoids confounding with location effects.
- **Blocking** groups similar experimental units, and treatments are randomized within blocks.
- **Biological versus technical replicates:** Biological replicates are independent biological units, whereas technical replicates repeat measurement on the same unit. Only biological replicates estimate biological variability, and treating technical replicates as independent biological replicates is pseudoreplication.

### Part 7: Choosing a Sampling Design

```mermaid
flowchart TD
    A["Define target population and objective"] --> B{"Complete sampling frame available?"}
    B -->|"Yes"| C{"Population heterogeneous in known subgroups?"}
    B -->|"No"| D{"Units naturally grouped or spatially clustered?"}
    C -->|"Yes"| E["Stratified random sampling"]
    C -->|"No"| F["Simple random sampling"]
    D -->|"Yes"| G["Cluster or multistage sampling, PPS if sizes vary"]
    D -->|"No"| H{"Organism rare or hard to detect?"}
    H -->|"Yes"| I["Adaptive, distance, occupancy or mark-recapture designs"]
    H -->|"No"| J["Spatially balanced or systematic with random start"]
    E --> K["Plan sample size, weights, and bias checks"]
    F --> K
    G --> K
    I --> K
    J --> K
```

| Design | Best When | Watch Out For |
| --- | --- | --- |
| SRS | Homogeneous population, full frame | Rare subgroups missed, high field cost |
| Systematic | Regular coverage desired, no periodicity | Hidden cycles |
| Stratified | Known, meaningful subgroups | Misclassification of strata |
| Cluster / multistage | No unit-level frame, travel costs dominate | Design effect, analysis must account for clustering |
| PPS | Units vary greatly in size | Needs size measure for all units |
| Adaptive cluster | Rare, aggregated populations | Variable and unpredictable final sample size |
| Distance / occupancy / mark–recapture | Imperfect detection | Model assumptions (closure, independence) |
| Convenience / snowball | Exploratory, hidden populations | Cannot support unbiased population estimates |

### Part 8: Diagnosing and Reducing Bias

#### Design-Stage Strategies

1. **Define the target population explicitly** (taxon, area, time, life stage).
2. **Build and critique the sampling frame**, and document known gaps.
3. **Use randomization** at every stage where discretion could enter, with computer-generated random numbers instead of human judgment.
4. **Stratify** to guarantee coverage of known sources of variation.
5. **Pilot test** to estimate variance, detection probability, and logistical feasibility.
6. **Standardize protocols** (equipment, timing, training) and blind observers where possible.
7. **Plan for detection and nonresponse** with repeat visits and follow-up procedures.
8. **Pre-register** the sampling and analysis plan where appropriate.

#### Analysis-Stage Strategies

| Strategy | Purpose |
| --- | --- |
| Weighting by inverse inclusion probability | Correct unequal selection probabilities |
| Post-stratification and calibration | Align sample composition with known population margins |
| Imputation or inverse-probability-of-response weighting | Address nonresponse (rely on assumptions about missingness mechanism) |
| Detection-corrected models | Separate detection from presence or abundance |
| Mixed-effects models | Handle clustering, repeated measures, pseudoreplication |
| Sensitivity analysis | Test how conclusions change under plausible bias scenarios |
| Comparison with external benchmarks | Check sample against census or reference data |

#### Missing Data Mechanisms

| Mechanism | Definition | Consequence |
| --- | --- | --- |
| MCAR (missing completely at random) | Missingness unrelated to any variable | Complete-case analysis is unbiased but loses power |
| MAR (missing at random) | Missingness depends on observed variables | Can be corrected with appropriate methods (multiple imputation, weighting) |
| MNAR (missing not at random) | Missingness depends on the unobserved value itself | Bias that cannot be fixed from the data alone, so sensitivity analysis is needed |

### Part 9: Reporting Sampling in Scientific Work

**Key Points**

- State the target population, frame, selection method, sample size, and how sample size was determined.
- Report the number of units approached, included, excluded, and lost, with reasons (a flow diagram is standard in many reporting guidelines).
- Describe the dates, locations, equipment, observers, and conditions.
- Acknowledge limitations on generalizability explicitly. Conclusions should be restricted to the population actually sampled.
- Share data and code, and follow relevant reporting guidelines such as STROBE for observational studies, ARRIVE for animal research, and CONSORT for trials.

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "A bigger sample always gives a better answer." | Larger samples reduce random error but cannot remove systematic bias. |
| "Haphazard means random." | Haphazard selection involves human judgment and typically introduces bias. Random selection requires a formal randomization mechanism. |
| "Random sampling and random assignment are the same." | Sampling concerns who is selected, supporting generalization. Assignment concerns allocation to treatments, supporting causal inference. |
| "The sample must be a fixed percentage of the population." | Precision depends mostly on absolute sample size, not on the sampling fraction, unless the fraction is large. |
| "Stratification and clustering are the same." | Strata are homogeneous groups sampled from all of them, and clusters are heterogeneous groups from which only some are sampled. |
| "Nonresponse only reduces sample size." | If nonrespondents differ from respondents, nonresponse introduces bias as well. |
| "If a species was not detected, it is absent." | Nondetection can reflect imperfect detection, so repeat surveys and detection models are needed. |
| "Many measurements per animal give a large $n$." | Repeated measurements on the same unit are not independent replicates of the unit. |

### Review Questions

1. How does bias differ from sampling error, and how does each respond to increasing sample size? *Answer:* Sampling error is random and shrinks as $n$ grows (roughly as $1/\sqrt{n}$). Bias is systematic and does not shrink with larger $n$.
2. Why is stratified sampling often more precise than simple random sampling? *Answer:* When strata are internally homogeneous and differ from one another, the between-strata variability is removed from the variance of the estimator.
3. A researcher samples 200 fish from 10 ponds (20 per pond) with $\rho = 0.25$. What is the design effect and effective sample size? *Answer:* $DEFF = 1 + (20-1)(0.25) = 5.75$, so $n_{eff} = 200/5.75 \approx 35$.
4. Why does an occupancy survey with $p = 0.4$ and $K = 2$ visits underestimate occupancy if detection is ignored? *Answer:* The probability of detecting an occupied site at least once is $1 - 0.6^2 = 0.64$, so about 36% of occupied sites would be recorded as empty.
5. Distinguish random sampling from random assignment. *Answer:* Random sampling selects units from a population to support generalization (external validity), whereas random assignment allocates units to treatments to support causal inference (internal validity).
6. What problem arises when technical replicates are analyzed as independent biological replicates? *Answer:* Pseudoreplication, which understates variance and inflates the false-positive rate.
7. Calculate the sample size needed to estimate a proportion within $\pm 0.03$ at 95% confidence, using $p = 0.5$. *Answer:* $n = \frac{1.96^2 \times 0.25}{0.03^2} \approx 1067.1$, so $n = 1068$.
8. Why can survivorship bias distort conclusions in studies of growth? *Answer:* Only individuals that survived to the sampling time are observed, so measurements may overrepresent fast- or slow-growing survivors and misrepresent the full cohort.

**Related Topics**

- Experimental design: randomization, blocking, and replication
- Confidence intervals, hypothesis testing, and statistical power
- Mixed-effects and hierarchical models for clustered data
- Survey weighting, calibration, and complex survey analysis
- Abundance estimation: mark–recapture, distance sampling, and occupancy models
- Causal inference and confounding in observational studies
- Missing data, imputation, and sensitivity analysis
- Spatial statistics and autocorrelation in ecological sampling
- Batch effects, normalization, and design of omics experiments
- Reproducible research and reporting guidelines (STROBE, ARRIVE, CONSORT)