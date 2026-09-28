## Epidemiological Measures and Study Design


### Overview

Epidemiology is the study of the distribution and determinants of health-related states in populations, and the application of that study to control health problems. Epidemiological measures quantify disease occurrence and association, while study designs provide the structural frameworks used to collect and analyze the data that generate those measures.

### Measures of Disease Frequency

#### Incidence

Incidence quantifies new cases of disease arising in a population over a defined period.

**Cumulative Incidence (Incidence Proportion)**

$$CI = \frac{\text{Number of new cases during period}}{\text{Population at risk at start of period}}$$

This is a proportion (dimensionless, ranges 0 to 1) and assumes a fixed cohort with no loss to follow-up during the period.

**Incidence Rate (Incidence Density)**

$$IR = \frac{\text{Number of new cases}}{\text{Total person-time at risk}}$$

Person-time accounts for individuals contributing different lengths of observation (due to loss to follow-up, death from other causes, or staggered entry). Units are cases per person-time (e.g., cases per 1,000 person-years).

**Key Points:**

- Cumulative incidence answers "what proportion got sick?"
- Incidence rate answers "how fast is disease occurring?"
- Incidence rate can exceed 1 numerically (it is not a proportion) since it is a rate, not a probability.

#### Prevalence

Prevalence measures the proportion of a population with disease at a given time, encompassing both new and pre-existing cases.

$$\text{Point Prevalence} = \frac{\text{Number of existing cases at a point in time}}{\text{Total population at that time}}$$

Period prevalence extends the numerator to cases existing at any time during a specified interval.

**Relationship between prevalence and incidence** (for a disease in a steady state):

$$P \approx IR \times D$$

where $P$ is prevalence, $IR$ is incidence rate, and $D$ is average disease duration. This approximation holds when prevalence is low (typically $P < 0.1$) and the population is in a steady state (constant incidence and duration over time). [Inference: the approximation degrades for high-prevalence or non-steady-state conditions, as the underlying derivation assumes a stable relationship between inflow and outflow of cases.]

### Measures of Association

These measures compare disease frequency between an exposed group and an unexposed (reference) group.

#### Relative Risk (Risk Ratio, RR)

$$RR = \frac{CI_{exposed}}{CI_{unexposed}}$$

Interpretation:

- $RR = 1$: no association
- $RR > 1$: exposure associated with increased risk
- $RR < 1$: exposure associated with decreased risk (protective)

RR is calculable directly only in designs where incidence can be measured — cohort studies and randomized controlled trials — because it requires knowing the population at risk in each exposure group.

#### Odds Ratio (OR)

$$OR = \frac{a/c}{b/d} = \frac{ad}{bc}$$

Using a standard 2×2 table:

|  | Disease + | Disease − |
| --- | --- | --- |
| Exposed | a | b |
| Unexposed | c | d |

OR is the ratio of the odds of exposure among cases to the odds of exposure among controls (or equivalently, the odds of disease in exposed vs. unexposed). It is the measure of association calculable in case-control studies, since the true incidence (and thus RR) cannot be determined when subjects are sampled by disease status.

**Rare Disease Assumption:** When disease prevalence is low (conventionally under ~10%), $OR \approx RR$, because $a$ is small relative to $b$, and $c$ is small relative to $d$. As baseline risk increases, OR increasingly overestimates the magnitude of RR (moves further from 1 in the same direction).

#### Attributable Risk (Risk Difference)

$$AR = CI_{exposed} - CI_{unexposed}$$

This is an absolute measure, expressing the excess incidence attributable to the exposure. It is clinically useful for estimating the actual burden removable by eliminating the exposure, distinct from RR, which expresses relative magnitude only.

**Attributable Risk Percent (Attributable Fraction, Exposed):**

$$AR\% = \frac{CI_{exposed} - CI_{unexposed}}{CI_{exposed}} \times 100 = \frac{RR - 1}{RR} \times 100$$

**Population Attributable Risk (PAR):**

$$PAR = CI_{population} - CI_{unexposed}$$

This incorporates the prevalence of exposure in the population, estimating the disease burden attributable to the exposure at the population level, useful for public-health prioritization.

**Number Needed to Treat (NNT):**

$$NNT = \frac{1}{|AR|}$$

The number of individuals who must receive an intervention (or avoid an exposure) to prevent one additional adverse outcome, or NNH ("Number Needed to Harm") when framed around causing one additional adverse event.

### Study Designs

#### Observational Designs

**Cross-Sectional Study**

Exposure and outcome are assessed simultaneously at a single point in time, in a defined population.

- Measures: prevalence, prevalence ratios/odds ratios.
- Strength: quick, inexpensive, useful for generating hypotheses and public-health planning.
- Limitation: cannot establish temporal sequence between exposure and outcome (i.e., cannot determine which came first), which limits causal inference. Susceptible to prevalence-incidence bias (survivorship-related distortion, since only prevalent — not incident — cases are captured).

**Case-Control Study**

Subjects are sampled based on outcome status (cases with disease, controls without), and exposure history is compared retrospectively.

- Measures: odds ratio (only).
- Strength: efficient for rare diseases and diseases with long latency; requires smaller sample sizes than cohort designs for the same statistical power.
- Limitation: susceptible to recall bias (differential accuracy of exposure reporting between cases and controls) and selection bias in control selection. Cannot directly compute incidence.

**Cohort Study**

Subjects are grouped by exposure status and followed forward in time to observe outcome development.

- *Prospective cohort:* exposure ascertained at baseline, outcomes observed going forward.
- *Retrospective (historical) cohort:* exposure and outcome data already exist (e.g., in records) and are analyzed as though following the cohort forward, but from a past starting point.
- Measures: incidence, RR, AR.
- Strength: establishes temporal sequence directly; can study multiple outcomes from a single exposure.
- Limitation: prospective cohorts are resource- and time-intensive; susceptible to loss to follow-up (differential attrition biasing results) and, in the retrospective form, dependent on the completeness of existing records.

**Ecological Study**

Unit of analysis is a group or population (e.g., a country, county) rather than an individual; exposure and outcome data are aggregate-level.

- Limitation: **ecological fallacy** — associations observed at the group level do not necessarily hold at the individual level, since aggregate data can mask or reverse individual-level relationships.

#### Experimental (Interventional) Designs

**Randomized Controlled Trial (RCT)**

Participants are randomly allocated to intervention or control (placebo/standard-of-care) arms, and outcomes are compared prospectively.

- Randomization aims to balance both known and unknown confounders across arms.
- **Blinding:** single-blind (participant unaware of assignment), double-blind (participant and assessor/investigator unaware), aimed at reducing performance and detection bias.
- **Intention-to-treat (ITT) analysis:** participants analyzed according to their originally assigned group regardless of adherence or crossover, preserving the benefit of randomization and generally yielding a more conservative, pragmatic estimate of real-world effectiveness.
- **Per-protocol analysis:** restricts analysis to participants who adhered fully to the assigned protocol; can introduce bias because adherence itself may correlate with outcome-relevant characteristics.

### Bias, Confounding, and Effect Modification

**Selection Bias:** Systematic differences between those selected into a study (or its analytic subgroups) and those who are not, distorting the exposure-outcome relationship as measured.

**Information Bias:** Systematic error in measurement or classification of exposure or outcome. Includes recall bias and interviewer/observer bias.

**Confounding:** A third variable associated with both exposure and outcome, not on the causal pathway between them, that distorts the apparent association.

Control strategies:

- Design stage: randomization, restriction, matching
- Analysis stage: stratification, multivariable regression adjustment

**Effect Modification (Interaction):** The magnitude (or direction) of an exposure-outcome association differs across strata of a third variable. Unlike confounding, effect modification is a real, reportable phenomenon (stratum-specific effects should be presented separately), not something to statistically "adjust away."

### Diagnostic Test Performance Measures

| Measure | Formula | Interpretation |
| --- | --- | --- |
| Sensitivity | $a/(a+c)$ | Probability test is positive given disease present |
| Specificity | $d/(b+d)$ | Probability test is negative given disease absent |
| Positive Predictive Value (PPV) | $a/(a+b)$ | Probability disease present given positive test |
| Negative Predictive Value (NPV) | $d/(c+d)$ | Probability disease absent given negative test |

Using the standard table:

|  | Disease + | Disease − |
| --- | --- | --- |
| Test + | a | b |
| Test − | c | d |

**Key Points:**

- Sensitivity and specificity are intrinsic properties of the test and are largely independent of disease prevalence in the tested population.
- PPV and NPV are prevalence-dependent: at a fixed sensitivity/specificity, PPV falls and NPV rises as prevalence decreases.

### Outbreak Investigation and the Epidemic Curve

An epidemic curve (histogram of case counts by time of onset) is used to infer outbreak source pattern:

- **Point-source outbreak:** sharp rise and gradual fall, single narrow peak, consistent with a common, time-limited exposure.
- **Continuous common-source outbreak:** plateau pattern with a sustained duration, consistent with an ongoing shared exposure.
- **Propagated (person-to-person) outbreak:** successive waves, typically spaced roughly one incubation period apart, consistent with serial transmission.

```mermaid
flowchart TD
    A[Suspected Outbreak] --> B[Establish case definition]
    B --> C[Case finding and line listing]
    C --> D[Descriptive epidemiology: person, place, time]
    D --> E[Construct epidemic curve]
    E --> F{Pattern suggests}
    F -->|Single narrow peak| G[Point-source exposure]
    F -->|Plateau| H[Continuous common-source]
    F -->|Successive waves| I[Propagated / person-to-person]
    D --> J[Generate hypotheses]
    J --> K[Analytic study: cohort or case-control]
    K --> L[Calculate measures of association]
    L --> M[Implement control measures]
```

### Basic Reproduction Number and Related Metrics

$$R_0 = \beta \times \kappa \times D$$

where $\beta$ is transmission probability per contact, $\kappa$ is the contact rate, and $D$ is duration of infectiousness. $R_0$ represents the average number of secondary infections produced by a single infectious individual in an entirely susceptible population.

- $R_0 > 1$: epidemic potential (case count expected to grow)
- $R_0 < 1$: expected decline in incidence
- $R_0 = 1$: endemic equilibrium (stable case count)

**Effective reproduction number ($R_t$ or $R_e$)** reflects transmission in a population with partial immunity or intervention in place, and generally falls below $R_0$ as susceptibility declines. [Inference: exact $R_t$ values are model- and context-dependent, since they rely on assumptions about mixing patterns and immunity distribution that vary by outbreak.]

**Herd Immunity Threshold:**

$$HIT = 1 - \frac{1}{R_0}$$

This is the approximate proportion of the population that needs to be immune to interrupt sustained transmission, under the simplifying assumption of homogeneous mixing. [Inference: real populations exhibit heterogeneous mixing, so realized thresholds for transmission interruption often diverge from this simplified calculation.]

### Hierarchy of Evidence in Study Design

```mermaid
flowchart BT
    A[Case reports / case series] --> B[Cross-sectional studies]
    B --> C[Case-control studies]
    C --> D[Cohort studies]
    D --> E[Randomized controlled trials]
    E --> F[Systematic reviews and meta-analyses of RCTs]
```

This hierarchy reflects typical resistance to bias and confounding, not universal applicability — RCTs are often infeasible or unethical for many exposures (e.g., harmful exposures cannot ethically be randomized), making well-designed cohort or case-control studies the practical standard for such questions.

**Related Topics:**

- Bradford Hill Criteria for Causation
- Survival Analysis and Kaplan-Meier Estimation
- Screening Program Evaluation and Lead-Time Bias
- Herd Immunity and Vaccine Effectiveness Modeling
- Meta-Analysis and Systematic Review Methodology
- Bayesian Approaches to Diagnostic Testing