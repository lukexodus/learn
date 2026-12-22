## Experimental Design and Controls


### Overview

Experimental design is the planning of a study so that the data collected can answer a specific question with known reliability. A well-designed biological experiment isolates the effect of one factor, the **independent variable**, on a measured outcome, the **dependent variable**, while preventing other influences from producing misleading results. **Controls** are the comparison conditions that make this isolation possible.

**Key Points**

- An experiment tests a **hypothesis** by manipulating a factor and measuring a response. Observational studies measure without manipulating.
- **Controls** establish what happens without the treatment (negative control), confirm the system can respond (positive control), and account for side effects of the procedure itself (vehicle, sham, or procedural controls).
- Sound design rests on three classical principles from R. A. Fisher: **replication**, **randomization**, and **blocking** (local control of known nuisance variation).
- **Blinding** and **allocation concealment** limit observer and selection bias.
- The **experimental unit** (the smallest entity independently assigned a treatment) determines the true sample size. Mistaking measurements for units is **pseudoreplication**.
- Statistical power, effect size, and sample size should be planned before data collection, not after.
- Reproducibility depends on pre-specified analysis, transparent reporting, and honest distinction between confirmatory and exploratory results.

### Core Vocabulary

| Term | Definition |
| --- | --- |
| Hypothesis | A tentative, testable explanation for an observation |
| Prediction | A specific, measurable outcome expected if the hypothesis is true |
| Independent variable (factor) | The variable the investigator manipulates or categorizes |
| Level | A specific value or category of a factor (for example 0, 5, and 10 mg/L) |
| Dependent variable (response) | The variable measured as the outcome |
| Experimental unit | The smallest entity to which a treatment is independently assigned |
| Observational unit | The entity on which a measurement is taken (may be smaller than the experimental unit) |
| Treatment | A specific combination of factor levels applied to units |
| Control group | A group that receives the comparison condition rather than the test treatment |
| Controlled (constant) variable | A variable deliberately held the same across all groups |
| Confounding variable | A variable associated with both the treatment and the outcome that can create a false or distorted effect |
| Replicate | An independent repetition of a treatment on a separate experimental unit |
| Bias | A systematic deviation of results from the truth |
| Noise (random error) | Unsystematic variation that obscures a true effect |

### From Hypothesis to Prediction

A scientific hypothesis must be **testable** and **falsifiable**: some conceivable observation would count against it.

Statistical testing uses paired formal hypotheses:

- **Null hypothesis** $H_0$: there is no effect (for example $\mu_{treatment}=\mu_{control}$).
- **Alternative hypothesis** $H_1$: there is an effect (for example $\mu_{treatment}\neq\mu_{control}$, or a directional version).

A **p-value** is the probability, assuming $H_0$ is true, of obtaining data at least as extreme as those observed. It is not the probability that $H_0$ is true.

**Example**

- Observation: Bean seedlings near a compost heap grow taller.
- Hypothesis: Nitrogen in compost increases seedling growth.
- Prediction: Seedlings given nitrogen-containing solution will have greater dry biomass after 28 days than seedlings given nitrogen-free solution, all else equal.
- Null hypothesis: Mean dry biomass is the same in both groups.

### Variables

| Variable type | Role | Biological example |
| --- | --- | --- |
| Independent | Manipulated factor | Drug concentration, temperature, light regime |
| Dependent | Measured outcome | Colony count, enzyme activity, biomass, heart rate |
| Controlled (constant) | Held equal to prevent interference | Medium composition, pH, incubation time, seed lot |
| Confounding | Linked to both factor and outcome | Bench position that gets more light |
| Extraneous | Other sources of variation | Ambient noise, operator differences |
| Blocking factor | Known nuisance variable grouped deliberately | Incubator shelf, litter, day of experiment |
| Covariate | Measured variable adjusted for statistically | Initial body mass |

**Operational definitions** specify exactly how a variable is measured, for example "dry biomass: shoots dried at 60 °C to constant mass, weighed to 0.01 g." Vague definitions make results impossible to compare or replicate.

### Types of Studies

| Study type | Description | Causal strength |
| --- | --- | --- |
| Controlled laboratory experiment | Investigator manipulates factors and randomizes assignment | Strongest, but may lack realism |
| Field experiment | Manipulation in natural settings (plot treatments, exclosures) | Strong, with more uncontrolled variation |
| Natural experiment | A manipulation occurs without the investigator (a storm, policy change) | Moderate, depends on assignment being as-if random |
| Cohort study | Groups followed over time by exposure | Weaker, confounding is a major concern |
| Case-control study | Compares people or organisms with and without an outcome, looking back at exposure | Weaker |
| Cross-sectional survey | Single snapshot | Weakest for causation |
| In silico experiment | Simulation or computational model | Depends on model validity |

Manipulation and random assignment are what allow causal conclusions: they break the link between the treatment and any confounder.

### Anatomy of a Controlled Experiment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="Arial, Helvetica, sans-serif">
<rect width="760" height="460" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b1b1b">Anatomy of a Controlled Experiment (svg_diagram)</text>
<rect x="230" y="50" width="300" height="44" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="380" y="77" text-anchor="middle" font-size="13" fill="#1b1b1b">Pool of experimental units (n = 24)</text>
<line x1="380" y1="94" x2="380" y2="124" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<rect x="230" y="124" width="300" height="40" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="380" y="149" text-anchor="middle" font-size="13" fill="#1b1b1b">Random assignment (blocked, concealed)</text>
<line x1="330" y1="164" x2="150" y2="214" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<line x1="380" y1="164" x2="380" y2="214" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<line x1="430" y1="164" x2="610" y2="214" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<rect x="40" y="214" width="220" height="76" rx="6" fill="#cfe3f7" stroke="#333333" />
<text x="150" y="238" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b1b1b">Negative control</text>
<text x="150" y="258" text-anchor="middle" font-size="13" fill="#1b1b1b">vehicle / water only</text>
<text x="150" y="276" text-anchor="middle" font-size="13" fill="#1b1b1b">Expect: no effect</text>
<rect x="270" y="214" width="220" height="76" rx="6" fill="#fbe3b9" stroke="#333333" />
<text x="380" y="238" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b1b1b">Treatment</text>
<text x="380" y="258" text-anchor="middle" font-size="13" fill="#1b1b1b">test factor, one or more levels</text>
<text x="380" y="276" text-anchor="middle" font-size="13" fill="#1b1b1b">Test: hypothesized effect</text>
<rect x="500" y="214" width="220" height="76" rx="6" fill="#cde8c4" stroke="#333333" />
<text x="610" y="238" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b1b1b">Positive control</text>
<text x="610" y="258" text-anchor="middle" font-size="13" fill="#1b1b1b">known active standard</text>
<text x="610" y="276" text-anchor="middle" font-size="13" fill="#1b1b1b">Expect: known effect</text>
<line x1="150" y1="290" x2="150" y2="326" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<line x1="380" y1="290" x2="380" y2="326" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<line x1="610" y1="290" x2="610" y2="326" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<rect x="40" y="326" width="680" height="40" rx="6" fill="#e2d6f3" stroke="#333333" />
<text x="380" y="351" text-anchor="middle" font-size="13" fill="#1b1b1b">Identical conditions; blinded measurement of the dependent variable</text>
<line x1="380" y1="366" x2="380" y2="396" stroke="#333333" stroke-width="2" marker-end="url(#arwDesign)" />
<rect x="230" y="396" width="300" height="40" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="380" y="421" text-anchor="middle" font-size="13" fill="#1b1b1b">Statistical comparison and inference</text>
</svg>

### Controls

#### Control Group Versus Controlled Variables

These two ideas are often confused:

- A **control group** is a set of units receiving the comparison condition (no treatment, vehicle, or standard treatment).
- **Controlled variables** are conditions kept constant across all groups so that only the factor of interest differs.

An experiment needs both.

#### Types of Controls

| Control | Purpose | Biological example |
| --- | --- | --- |
| Negative control | Shows what happens when no effect is expected; detects false positives and contamination | Plate with sterile broth only; no-template PCR reaction |
| Positive control | Confirms the system can detect an effect when one exists | Known antibiotic in a disk diffusion assay; sample with known target in PCR |
| Untreated (baseline) control | Establishes natural behavior without intervention | Plants receiving no supplement |
| Vehicle control | Tests the solvent or carrier alone | DMSO at the same final concentration as in treated cells |
| Placebo control | Inert substance given in place of a drug in studies with human or animal subjects | Sugar pill; saline injection |
| Sham control | Procedure performed without the active step | Sham surgery (incision without the lesion) |
| Procedural control | Accounts for handling effects | Mock-injected animals, mock-transfected cells |
| Loading control | Confirms equal sample loading in blotting | Housekeeping protein or total-protein stain on a Western blot |
| No-RT control | Detects genomic DNA contamination in RT-PCR | Reaction without reverse transcriptase |
| Isotype / secondary-only control | Detects nonspecific antibody binding | Immunostaining with irrelevant antibody of same isotype |
| Genetic controls | Isolate the effect of a genetic change | Wild-type or isogenic strain, empty vector, scrambled siRNA, non-targeting guide RNA |
| Rescue control | Shows that restoring the gene restores the phenotype | Re-expressing a gene in a knockout line |
| Blank | Zeroes an instrument for background signal | Cuvette with buffer only in spectrophotometry |
| Standards / calibration curve | Convert signal to quantity | Known protein concentrations in a Bradford assay |
| Time-matched control | Separates treatment effects from time effects | Control cultures sampled at the same time points |
| Historical control | Compares to earlier data | Weaker, because conditions often differ |

Housekeeping genes and proteins used as internal references should be validated for stability under the experimental conditions, because their expression can change with treatment.

#### Interpreting Control Outcomes

| Negative control | Positive control | Interpretation |
| --- | --- | --- |
| No signal | Signal | Assay works; treatment results can be trusted |
| Signal | Signal | Contamination or nonspecific background; results unreliable |
| No signal | No signal | Assay failed or reagents degraded; a negative treatment result is uninformative |
| Signal | No signal | Serious problem (mislabeling, systematic error); repeat |

**Example**

A disk diffusion assay tests whether plant extract X inhibits *Escherichia coli*.

- Treatment disk: filter paper soaked in extract X dissolved in ethanol.
- Negative control: filter paper with ethanol only (vehicle control).
- Positive control: disk with a standard antibiotic of known activity against the strain.
- Controlled variables: agar depth, inoculum density, incubation temperature and time, disk size and volume applied.
- Outcome measured: diameter of the zone of inhibition in millimeters.

If the ethanol-only disk shows a clear zone, the solvent itself is inhibitory and the extract's effect cannot be assigned to X.

### Replication and the Experimental Unit

#### Biological and Technical Replicates

| Replicate type | What is repeated | What it estimates |
| --- | --- | --- |
| Biological replicate | Independent organisms, cultures, or samples | Variation among individuals; supports inference to the population |
| Technical replicate | Repeated measurement of the same sample | Measurement precision only |

Averaging technical replicates does not increase the number of independent biological observations.

#### Pseudoreplication

Pseudoreplication occurs when observations are treated as independent replicates although they are not independent with respect to the treatment (Hurlbert, 1984, described it in ecological field experiments). Common cases:

- Treating many cells from one culture dish as independent when the treatment was applied to the dish.
- Treating several plants in one pot as replicates when the fertilizer solution was applied to the pot.
- Treating repeated measurements on one animal as independent animals.

The correct unit of analysis is the experimental unit. Where nested structure is real, use appropriate models (nested ANOVA, mixed-effects models) that treat the unit (dish, pot, animal) as a random effect.

### Randomization

Randomization assigns units to treatments by chance. Its purposes are to prevent systematic differences between groups and to make the standard statistical assumptions about error valid.

| Scheme | Description | When used |
| --- | --- | --- |
| Complete randomization | Each unit assigned by random draw | Homogeneous units, larger samples |
| Block randomization | Units randomized within small blocks so arm sizes stay balanced | Sequential enrollment, small samples |
| Stratified randomization | Randomize separately within strata (sex, age, site) | Known prognostic factors |
| Randomized complete block | Block on a nuisance variable; every treatment appears once in each block | Field plots, incubator shelves, batches |
| Cluster randomization | Groups (cages, schools, plots) are randomized | Treatment applied to groups |

Haphazard choice ("grab whatever animal is next") is not randomization, because human choice introduces bias.

```python
import random
from collections import Counter

def block_randomize(unit_ids, arms=("Control", "Treatment"), block_size=4, seed=2026):
    assert block_size % len(arms) == 0
    rng = random.Random(seed)
    assignment = {}
    for start in range(0, len(unit_ids), block_size):
        block = unit_ids[start:start + block_size]
        labels = list(arms) * (block_size // len(arms))
        rng.shuffle(labels)
        for uid, label in zip(block, labels):
            assignment[uid] = label
    return assignment

units = [f"plant_{i:02d}" for i in range(1, 17)]
plan = block_randomize(units)
print(sorted(Counter(plan.values()).items()))
```

**Output**



```
[('Control', 8), ('Treatment', 8)]
```

The specific unit-to-arm sequence depends on the seed and random number generator, so it is not shown. What is guaranteed by the design is balance: every block of four contains two units of each arm. Recording the seed makes the allocation reproducible and auditable.

### Blinding and Allocation Concealment

- **Allocation concealment** hides the upcoming assignment from the person enrolling or handling units, preventing selection bias before assignment.
- **Blinding (masking)** hides group identity from participants, investigators, outcome assessors, or analysts after assignment.

| Level | Who is unaware of group identity |
| --- | --- |
| Single-blind | Typically the subject (or the assessor, depending on convention) |
| Double-blind | Subject and the person administering treatment or assessing outcomes |
| Triple-blind | Also the data analyst (terminology is not used uniformly across fields) |

In laboratory biology, practical blinding includes coding samples with random IDs, having a colleague prepare treatment labels, and scoring images or slides without knowing the group. Blinding is most valuable when outcomes involve judgment (scoring pathology, counting colonies, behavioral rating).

### Bias, Confounding, and Common Artifacts

A confounder produces an association between treatment and outcome that is not due to the treatment:

```mermaid
flowchart LR
    Z["Confounder Z (for example, bench light level)"] --> X["Independent variable X (fertilizer)"]
    Z --> Y["Dependent variable Y (growth)"]
    X -.->|"apparent or true effect"| Y
```

Randomization breaks the arrow from $Z$ to $X$ on average. Blocking and statistical adjustment handle known confounders.

| Bias or artifact | Description | Mitigation |
| --- | --- | --- |
| Selection bias | Groups differ at baseline because of how units were chosen or assigned | Randomization, allocation concealment |
| Observer (detection) bias | Expectations influence measurement | Blinding, objective instruments |
| Confirmation bias | Favoring data that support the hypothesis | Pre-specified analysis, blinded analysis |
| Placebo effect | Response caused by expectation | Placebo or sham controls, blinding |
| Hawthorne effect | Behavior changes because subjects know they are observed | Habituation, unobtrusive measurement |
| Attrition bias | Loss of units differs by group | Track and report dropouts, intention-to-treat analysis |
| Batch effect | Systematic differences between processing batches, days, or operators | Balance treatments across batches, block, include batch in model |
| Positional (edge) effect | Wells or plants at edges behave differently | Randomize positions, avoid edge wells or fill with buffer |
| Order effect | Sequence of measurement matters | Randomize or counterbalance order |
| Survivorship bias | Only surviving units are measured | Account for all units initially assigned |
| Regression to the mean | Extreme values tend to move toward average on remeasurement | Include control group |
| Contamination | Treatment leaks into control units | Physical separation, procedural controls |

### Standard Experimental Designs

| Design | Structure | Typical statistical model | Use |
| --- | --- | --- | --- |
| Completely randomized (CRD) | Units randomized to treatments with no blocking | One-way ANOVA | Homogeneous material |
| Randomized complete block (RCBD) | Each block contains every treatment once | $Y_{ij}=\mu+\tau_i+\beta_j+\varepsilon_{ij}$ | Known nuisance gradient |
| Latin square | Treatments balanced over two blocking factors (rows and columns) | Three-factor additive ANOVA | Two crossed nuisance variables |
| Factorial | All combinations of two or more factors | $Y_{ijk}=\mu+\alpha_i+\beta_j+(\alpha\beta)_{ij}+\varepsilon_{ijk}$ | Test main effects and interactions |
| Split-plot | Some factors applied to large units, others to subunits | Mixed model with whole-plot and subplot errors | Factors hard to vary on small units |
| Nested (hierarchical) | Units within higher-level groups | Nested ANOVA or mixed model | Cells in dishes, pups in litters |
| Repeated measures / within-subject | Same unit measured under several conditions or times | Repeated-measures ANOVA, mixed model | Time courses, reducing between-subject variance |
| Paired design | Matched pairs or before-after on the same unit | Paired t-test | Twins, left versus right side |
| Crossover | Each subject receives each treatment in different periods | Mixed model with period and sequence | Reversible treatments, washout possible |
| Dose-response | Several graded levels of one factor | Regression, nonlinear curve fit | Potency, toxicity (EC50, LD50) |
| Time course | Sampling at multiple times | Repeated-measures or growth-curve models | Kinetics, development |

#### Why Factorial Designs Are Efficient

A factorial design varies factors simultaneously, so every unit contributes information about every factor, and it can detect an **interaction**: a situation where the effect of one factor depends on the level of another (for example, a drug works only at high temperature). One-factor-at-a-time experiments cannot detect interactions.

#### The Role of Blocking

If nuisance variation exists (shelf position, litter, day), grouping similar units into blocks and including a block term removes that variation from the error term, increasing sensitivity without more units. The cost is a few degrees of freedom, which is rarely significant unless the sample is very small.

### Statistical Foundations of Design

#### Errors, Power, and Effect Size

|  | $H_0$ true | $H_0$ false |
| --- | --- | --- |
| Reject $H_0$ | Type I error (false positive), probability $\alpha$ | Correct, probability $1-\beta$ (**power**) |
| Fail to reject $H_0$ | Correct | Type II error (false negative), probability $\beta$ |

Conventional choices are $\alpha=0.05$ and power $0.80$ or higher, though appropriate values depend on the consequences of each error.

Effect size standardizes a difference. For two groups, Cohen's $d$ is:

$$d=\frac{\bar{x}_1-\bar{x}_2}{s_p}, \qquad s_p=\sqrt{\frac{(n_1-1)s_1^2+(n_2-1)s_2^2}{n_1+n_2-2}}$$

The standard error of a mean is $SE=s/\sqrt{n}$, so precision improves with the square root of the sample size, and halving the standard error requires four times as many replicates.

#### Sample Size for Comparing Two Means

For a two-sided comparison of two independent group means with equal group size, equal variance $\sigma^2$, true difference $\Delta$, and a normal approximation, the required sample size per group is:

$$n=\frac{2\left(z_{1-\alpha/2}+z_{1-\beta}\right)^2\sigma^2}{\Delta^2}$$

```python
import math
from statistics import NormalDist

def n_per_group(delta, sigma, alpha=0.05, power=0.80):
    z = NormalDist().inv_cdf
    z_alpha = z(1 - alpha / 2)
    z_beta = z(power)
    return 2 * ((z_alpha + z_beta) * sigma / delta) ** 2

n = n_per_group(delta=5, sigma=10)
print(f"raw n per group = {n:.2f}; round up = {math.ceil(n)}")
```

**Output**



```
raw n per group = 62.79; round up = 63
```

This is the normal-approximation result. A calculation based on the t distribution (as in many power-analysis programs) gives a slightly larger value, about 64 per group for these inputs ($d=0.5$, $\alpha=0.05$, power $0.80$). Results can vary slightly by software and by the exact test assumed. Add allowance for expected dropout or technical failure.

#### Multiple Comparisons

Testing $m$ hypotheses at level $\alpha$ inflates the chance of at least one false positive. Common corrections:

- **Bonferroni:** use $\alpha'=\alpha/m$. Simple and conservative.
- **Benjamini–Hochberg (false discovery rate):** order p-values $p_{(1)}\le\dots\le p_{(m)}$ and reject all hypotheses up to the largest $i$ with $p_{(i)}\le\frac{i}{m}q$, where $q$ is the target false discovery rate. Standard in genomics and other high-throughput work.
- **Post hoc tests after ANOVA** (Tukey, Dunnett) control error across pairwise or versus-control comparisons.

#### Confirmatory Versus Exploratory Analysis

Pre-specifying the hypothesis, primary outcome, exclusion criteria, and analysis plan (for example in a registered protocol) protects against flexible analysis that inflates false positives (sometimes called p-hacking or "forking paths"). Exploratory findings are valuable for generating hypotheses but should be labeled and then tested in new, independent data.

### Matching Analysis to Design

| Design and data | Common analysis |
| --- | --- |
| Two independent groups, continuous, approximately normal | Two-sample t-test (Welch's if variances differ) |
| Two groups, non-normal or ordinal | Mann–Whitney U |
| Paired measurements | Paired t-test or Wilcoxon signed-rank |
| Three or more groups | One-way ANOVA, then post hoc tests; Kruskal–Wallis if non-parametric |
| Two or more factors | Factorial ANOVA including interaction |
| Blocked design | ANOVA or mixed model with block term |
| Nested or repeated measures | Mixed-effects model |
| Counts in categories | Chi-square test or Fisher's exact test |
| Continuous predictor | Linear regression or correlation |
| Binary outcome | Logistic regression |
| Dose-response | Nonlinear regression (sigmoidal fit) |
| Time to event | Kaplan–Meier, Cox regression |

Assumptions (independence, approximate normality of residuals, equal variance) should be checked, and the analysis should reflect how units were actually assigned.

### Measurement Quality

- **Accuracy** is closeness to the true value. **Precision** is closeness of repeated measurements to each other. A scale can be precise but inaccurate if miscalibrated.
- **Calibration** against known standards should be performed and documented.
- **Limit of detection and linear range** define where an assay can be trusted. Signals outside the calibrated range need dilution or re-measurement.
- **Validation** of reagents (for example antibody specificity, cell line identity, strain genotype) prevents misattributed results.
- **Reproducibility** means obtaining the same results with the same data and analysis. **Replicability** means obtaining consistent results in a new, independent experiment. The terms are used somewhat differently across fields.

### Worked Example: Fertilizer Effect on Bean Growth

#### Design Card

| Element | Specification |
| --- | --- |
| Question | Does nitrogen supplementation increase bean seedling biomass? |
| $H_0$ / $H_1$ | Mean dry biomass is equal / is different between nitrogen and no-nitrogen groups |
| Independent variable | Nitrogen in nutrient solution (0 mM versus 10 mM nitrate) |
| Dependent variable | Shoot dry biomass (g) at day 28 |
| Control group | Complete nutrient solution lacking nitrogen, same ionic strength and pH |
| Positive control (optional) | A standard commercial fertilizer regime known to raise growth |
| Controlled variables | Seed lot, pot size, soil mix, light intensity and photoperiod, temperature, watering volume |
| Experimental unit | One pot containing one plant |
| Replication | 16 pots per group (set by a prior power calculation) |
| Randomization | Pots assigned within blocks of four by bench position |
| Blinding | Pots labeled with random codes; the person weighing shoots does not know the groups |
| Analysis plan | Two-sample t-test on biomass, or ANOVA with a bench-block term, specified before collection |
| Exclusion rules | Pre-defined (for example plants dying from non-treatment causes), recorded and reported |

#### Analysis of an Illustrative Data Set

The values below are small, idealized numbers for demonstration (growth in cm, five pots per group).

```python
from statistics import mean, variance
import math

control   = [10, 12, 11, 13, 14]
treatment = [15, 17, 16, 18, 19]

n1, n2 = len(control), len(treatment)
m1, m2 = mean(control), mean(treatment)
v1, v2 = variance(control), variance(treatment)   # sample variances (n - 1)
sp2 = ((n1 - 1) * v1 + (n2 - 1) * v2) / (n1 + n2 - 2)
se = math.sqrt(sp2 * (1 / n1 + 1 / n2))
t = (m2 - m1) / se
d = (m2 - m1) / math.sqrt(sp2)
print(f"means: {m1:.1f}, {m2:.1f}; t = {t:.4f}; df = {n1 + n2 - 2}; d = {d:.4f}")
```

**Output**



```
means: 12.0, 17.0; t = 5.0000; df = 8; d = 3.1623
```

With $t=5.0$ and 8 degrees of freedom, the two-sided p-value is about 0.001, below the conventional $\alpha=0.05$. The effect size is very large because the data are idealized; real biological data usually show smaller standardized effects and more variation. Statistical significance alone does not show the effect is biologically important, so the size of the difference (here 5 cm, with a confidence interval) should be reported.

### Classic Experiments Through the Lens of Design

**Example: Lind's scurvy trial (1747)**

James Lind divided twelve sailors with scurvy into six pairs and gave each pair a different remedy (including cider, vinegar, seawater, and citrus fruit). The citrus group recovered fastest. Strengths: comparison groups and similar baseline conditions. Limitations: very small sample, no formal randomization or blinding, so the result was suggestive rather than conclusive by modern standards.

**Example: Pasteur's swan-neck flasks (1860s)**

Pasteur boiled nutrient broth in flasks with long, curved necks that allowed air in but trapped dust and microbes. The broth stayed clear. When the neck was broken or the flask tilted so that broth touched the trapped dust, microbial growth followed. The intact flask served as the control showing that air alone did not generate life, and the manipulated flask showed the system could support growth. This design is a clear case of a **falsifying prediction** against spontaneous generation.

**Example: Hershey–Chase experiment (1952)**

Bacteriophage T2 was labeled with radioactive phosphorus (^32P, which marks DNA) or radioactive sulfur (^35S, which marks protein). After infection and agitation to detach phage coats, the ^32P label was found mainly inside the bacteria, and the ^35S label mainly outside. Separate labeling of the two components served as parallel treatments, with each label acting as a control for the other.

**Example: Meselson–Stahl experiment (1958)**

*E. coli* grown in medium containing heavy nitrogen (^15N) was shifted to ^14N medium, and DNA was separated by cesium chloride density-gradient centrifugation. After one generation the DNA formed a single band of intermediate density, and after two generations it formed intermediate and light bands in equal amounts, matching the semiconservative replication prediction and ruling out conservative replication. DNA from cells grown only on ^15N or only on ^14N provided reference bands that defined the expected positions, and sampling at multiple generations provided a time course.

### Ethics and Regulation

- **The 3Rs** (Russell and Burch, 1959) guide animal research: **Replace** animals where possible, **Reduce** numbers to the minimum needed for valid results, and **Refine** procedures to minimize distress. A proper power analysis serves reduction, since too few animals wastes lives on an inconclusive result and too many is unnecessary.
- Animal studies at many institutions require review by an animal care committee (in the United States, an IACUC). Human-subject research requires review by an ethics board (IRB or equivalent) and informed consent.
- Reporting guidelines support transparency: **ARRIVE 2.0** for animal studies and **CONSORT** for randomized clinical trials.
- Biosafety, chemical safety, and environmental permits apply to many biological experiments, particularly field work and work with pathogens or recombinant organisms.

### Reporting and Reproducibility

A complete report allows others to evaluate and repeat the work. Elements to document:

- Hypotheses, primary and secondary outcomes, and the analysis plan.
- Exact sources and identifiers of strains, cell lines, antibodies, and reagents.
- How units were assigned, how many were used, and what was excluded and why.
- Blinding and randomization procedures.
- Raw data and code, deposited in public repositories when possible.
- All results, including null and inconclusive ones.

Surveys in several fields have reported that many published findings are difficult to reproduce; reported magnitudes vary by field and method. Common contributors include low power, pseudoreplication, unreported flexibility in analysis, selective reporting, and insufficiently validated reagents.

```mermaid
flowchart TD
    A["Observation"] --> B["Research question"]
    B --> C["Hypothesis: testable and falsifiable"]
    C --> D["Prediction: expected measurable result"]
    D --> E["Design: variables, controls, replicates, randomization, blinding"]
    E --> F["Pilot work and power analysis"]
    F --> G["Run experiment and record data"]
    G --> H["Analyze with the pre-specified plan"]
    H --> I{"Prediction supported?"}
    I -- "Yes" --> J["Replicate, extend, and report"]
    I -- "No" --> K["Check controls and methods, revise hypothesis"]
    K --> C
```

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| No control group | Cannot attribute change to treatment | Include appropriate negative control |
| Only a negative control | Failed assay looks like a true negative | Add a positive control |
| Changing several variables at once | Cannot assign cause | Vary one factor, or use a factorial design |
| Pseudoreplication | Inflated false positives | Identify the true experimental unit |
| Non-random assignment | Hidden confounding | Randomize with a recorded procedure |
| Unblinded scoring of subjective outcomes | Observer bias | Code samples, blind assessors |
| Underpowered study | Inconclusive or unreliable results | Plan sample size in advance |
| Unreported exclusions | Biased results | Pre-define and report exclusions |
| Analysis chosen after seeing data | Inflated type I error | Pre-register; label exploratory analyses |
| Treating non-significance as proof of no effect | Wrong conclusion | Report confidence intervals and power |
| Confusing correlation with causation | Unsupported causal claim | Use manipulation and randomization |
| Ignoring batch effects | Spurious differences | Distribute treatments across batches |

### Design Checklist

1. State a specific, falsifiable hypothesis and a measurable prediction.
2. Define independent, dependent, and controlled variables with operational definitions.
3. Choose negative, positive, vehicle, sham, and procedural controls appropriate to the system.
4. Identify the experimental unit and ensure replicates are independent.
5. Estimate effect size and variability, then calculate sample size.
6. Randomize assignment and, where useful, block on known nuisance factors.
7. Plan blinding and allocation concealment.
8. Pre-specify primary outcome, statistical test, and exclusion criteria.
9. Obtain ethical and safety approvals.
10. Record methods, raw data, and deviations; report all results.

### Review Questions

1. Distinguish a control group from a controlled variable, and give a biological example of each.
2. In a PCR experiment, a no-template control shows a band. What does this indicate, and what should be done?
3. A researcher applies a drug to three culture dishes and a vehicle to three dishes, then images 100 cells per dish and analyzes 300 versus 300 cells as independent. Identify the problem and the correct unit of analysis.
4. Explain why randomization protects against confounding even for variables the investigator did not think to measure.
5. Calculate how many more replicates are needed to halve the standard error of a mean.
6. Describe an experiment in which a factorial design would reveal an interaction that two separate one-factor experiments would miss.
7. Why can a negative result be uninformative if no positive control was included?

**Conclusion**

Experimental design is the structure that turns a biological question into evidence. Controls establish the comparison, replication quantifies variability, randomization and blinding prevent bias, and power analysis ensures the study can detect the effect of interest. Applying these principles consistently, from the fertilizer pot to the genome-wide screen, distinguishes reliable biological knowledge from artifact and coincidence.

**Related Topics**

- Hypothesis formulation and falsifiability
- Descriptive statistics and data visualization
- Hypothesis testing, p-values, and confidence intervals
- Statistical power and sample size estimation
- ANOVA and mixed-effects models
- Multiple testing correction and false discovery rate
- Observational study design and causal inference
- Randomized controlled trials and clinical trial phases
- Research ethics, the 3Rs, and animal and human subjects review
- Reproducibility, preregistration, and open science practices
- Assay validation, calibration, and measurement uncertainty