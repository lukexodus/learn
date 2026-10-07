## Reliability Growth Modeling


### Conceptual Foundation

Reliability Growth Modeling (RGM) is the quantitative discipline of tracking and predicting how a system's reliability improves over successive test-analyze-fix-test (TAFT) cycles during development. As defects are discovered through testing and subsequently corrected, the failure intensity (rate of failure occurrence) of the system is expected to decrease over time. Reliability growth models provide the mathematical framework to fit curves to observed failure data, estimate current reliability, project future reliability given continued testing, and determine when a reliability target has been met (or how much additional test time is required to meet it).

Unlike static reliability estimation (which assumes a fixed, unchanging failure rate), RGM is inherently **time-dependent and developmental**: it models a *process* of improvement, not a fixed property of a finished product. It is applicable to both hardware (where growth stems from design changes correcting physical failure mechanisms) and software (where growth stems from debugging correcting logic defects).

**Key Points**

- RGM operates during the development/test phase, distinct from operational reliability estimation of a fielded, unchanging system.
- Core assumption: as failures are found and corrected, failure intensity decreases — the "growth" refers to reliability increasing, not to a specific parameter increasing.
- Requires careful distinction between "failure intensity" (failures per unit time/test) and "reliability" (probability of failure-free operation for a given mission time).
- Widely codified in standards such as MIL-HDBK-189 (hardware reliability growth) and adapted extensively for software via models such as Musa's Software Reliability Growth Models (SRGMs).

### Test-Analyze-Fix-Test (TAFT) Process

Reliability growth is only observed when a structured improvement process is in place:

```mermaid
flowchart LR
    T[Test] --> F{Failure Observed?}
    F -->|Yes| A[Analyze Root Cause]
    A --> X[Implement Fix]
    X --> T
    F -->|No| E[Continue / Exit Test Phase]
```

Each iteration of this loop is expected to reduce the system's failure intensity, provided that: (1) root cause analysis correctly identifies the true defect, (2) the corrective action actually addresses that defect without introducing new ones, and (3) sufficient additional test time is allocated to validate the fix's effectiveness. **[Inference]** In practice, not every fix produces a clean reduction in failure intensity — a corrective action for one defect can introduce a regression elsewhere, which is why most reliability growth models include an explicit "fix effectiveness factor" parameter rather than assuming every fix perfectly and permanently removes its associated fault.

### Duane Model (Hardware-Originated, Widely Generalized)

The Duane Model, one of the earliest and most widely used reliability growth models, observes that cumulative failure rate plotted against cumulative test time on a log-log scale tends to follow a straight line. It expresses cumulative Mean Time Between Failures (MTBF) as:

$$MTBF_c(t) = \lambda_0 \cdot t^{\alpha}$$

where $t$ is cumulative test time, $\lambda_0$ is a scale constant, and $\alpha$ (the **growth rate parameter**, typically between 0.2 and 0.6 in practice) reflects how quickly the process is improving reliability. Taking logarithms linearizes the relationship:

$$\log(MTBF_c) = \log(\lambda_0) + \alpha \log(t)$$

This linear form is what makes the Duane model practically attractive: growth rate $\alpha$ can be estimated via simple linear regression on log-transformed cumulative failure data, and plotted directly to visually assess whether growth is on track.

**Example**

Given cumulative test hours and cumulative failures:

| Cumulative Test Hours | Cumulative Failures |
| --- | --- |
| 100 | 5 |
| 300 | 9 |
| 600 | 12 |
| 1000 | 14 |

Cumulative MTBF at each point is $t / \text{failures}$: 20, 33.3, 50, 71.4 hours respectively. Plotting $\log(MTBF_c)$ against $\log(t)$ and fitting a line yields the growth rate $\alpha$; a steeper slope indicates faster reliability improvement per unit of test time invested.

### Crow-AMSAA (NHPP) Model

The Crow-AMSAA model reformulates the Duane model as a formal stochastic process — a **Non-Homogeneous Poisson Process (NHPP)** — giving it a rigorous statistical foundation (including confidence intervals and hypothesis tests) rather than treating the Duane relationship as a purely empirical curve-fit. The cumulative number of failures $N(t)$ by test time $t$ is modeled with expected value:

$$E[N(t)] = \lambda t^{\beta}$$

with corresponding instantaneous failure intensity (the derivative with respect to $t$):

$$\rho(t) = \lambda \beta t^{\beta - 1}$$

Here $\beta$ plays the same role as the Duane model's $\alpha$ (growth rate), and $\lambda$ is a scale parameter. Interpretation of $\beta$:

| Value of $\beta$ | Interpretation |
| --- | --- |
| $\beta < 1$ | Failure intensity decreasing — reliability growth is occurring |
| $\beta = 1$ | Constant failure intensity — no growth (equivalent to a Homogeneous Poisson Process) |
| $\beta > 1$ | Failure intensity increasing — reliability is degrading (e.g., new defects introduced faster than fixed) |

Maximum Likelihood Estimation (MLE) is the standard method for fitting $\lambda$ and $\beta$ from observed failure-time data, and the model supports formal goodness-of-fit tests (e.g., Cramér-von Mises test) to validate that the NHPP assumption is appropriate for the observed data before using it for projection.

### Software Reliability Growth Models (SRGMs)

Software reliability growth modeling adapts the same underlying NHPP framework to defect-discovery-and-correction in software, with the two most foundational models being:

**Goel-Okumoto (Exponential NHPP) Model** — assumes an exponentially decaying failure intensity as defects are removed:

$$\mu(t) = a \left(1 - e^{-bt}\right)$$

where $a$ represents the expected total number of defects eventually discoverable (asymptotic defect content), and $b$ is the defect detection rate per remaining defect. As $t \to \infty$, $\mu(t) \to a$, meaning cumulative discovered defects asymptotically approach the total defect population — the model's central assumption is that all defects are equally likely to be found (a "constant per-fault detection rate") and equally severe.

**Musa-Okumoto (Logarithmic Poisson) Model** — used when failure intensity decays more slowly than exponentially (common when later-discovered defects are progressively harder to find, or the software has been in extended use with new usage patterns continually surfacing new defects):

$$\mu(t) = \frac{1}{\theta} \ln(\lambda_0 \theta t + 1)$$

This model does **not** assume a finite total defect count in the same asymptotic sense as Goel-Okumoto, making it more appropriate for long-lived, continuously evolving software systems (**[Inference]** — this is a general modeling-choice heuristic based on the models' mathematical structure; the correct model for a specific dataset should be selected via goodness-of-fit testing rather than assumed from software type alone).

**Key Points for SRGM Application**

- SRGMs require a defined "time" unit — this can be calendar time, CPU execution time, or number of test cases executed; the choice materially affects parameter estimates and must be held consistent.
- SRGMs are typically fit to **cumulative defects discovered** data using MLE or least-squares regression, then used to project either (a) additional test time needed to reach a target failure intensity, or (b) current estimated failure intensity for release decision-making.
- A key practical limitation: SRGM projections are only as good as the representativeness of the test data relative to actual operational usage profile (see Operational Profile Testing) — testing that does not reflect real usage patterns produces reliability estimates that do not transfer to the field.

### Reliability Growth Planning Curve

Beyond fitting models to observed data (**tracking**), reliability growth is also used for **planning** — establishing an idealized growth curve before testing begins, against which actual progress is measured. The classic planning model is the **Planned Growth Curve (PM2 / AMSAA Planning Model)**, which requires:

- An initial MTBF estimate (from analysis or similar predecessor systems)
- A target (goal) MTBF to be achieved by the end of the test program
- An assumed growth rate ($\alpha$/$\beta$) based on program management effectiveness (fix implementation delay, fix effectiveness) — often based on historical program data since idealized growth curves assume management-controlled improvement processes rather than pure statistical happenstance.

```mermaid
flowchart TD
    I[Initial MTBF Estimate] --> P[Set Planned Growth Curve]
    P --> G[Goal MTBF at End of Test Program]
    P --> Track[Track Actual Data Against Plan]
    Track -->|Behind Plan| Action[Corrective Management Action]
    Track -->|On/Ahead of Plan| Continue[Continue Test Program]
```

### Interpreting Growth Rate and Fix Effectiveness Factor (FEF)

A critical refinement in mature reliability growth models (e.g., the AMSAA-Crow Projection Model) is separating **observed** growth (which reflects only fixes already implemented and validated within the test window) from **projected** growth (which accounts for fixes identified but not yet incorporated, using an assumed Fix Effectiveness Factor):

$$\text{FEF} = \frac{\text{Failure intensity reduction actually achieved by a fix}}{\text{Failure intensity reduction if the fix were 100\% effective}}$$

**[Unverified]** Commonly cited industry FEF assumptions in the 0.7–0.8 range (i.e., corrective actions are assumed to eliminate 70–80% of the failure intensity attributable to the identified root cause) are historical program-level heuristics from hardware reliability growth literature (e.g., MIL-HDBK-189); they should not be applied to a software program without domain-specific justification, since software defect correction dynamics differ substantially from hardware wear-out/design-defect correction dynamics.

### Reliability Growth vs. Reliability Demonstration

It is important to distinguish reliability growth modeling from reliability demonstration testing:

| Aspect | Reliability Growth Testing | Reliability Demonstration Testing |
| --- | --- | --- |
| Purpose | Track/improve reliability over the test program | Statistically confirm a fixed reliability requirement is met |
| System state | Actively being modified (fixes applied) | Fixed configuration, no further changes during test |
| Statistical basis | NHPP models (time-varying failure rate) | Fixed-parameter reliability/confidence bound calculations (e.g., binomial, exponential distribution with constant $\lambda$) |
| Typical usage | Throughout development/integration test | Formal qualification/acceptance testing near program completion |

### Example: SRGM-Driven Release Decision

Suppose a software module's defect discovery data, when fit to the Goel-Okumoto model, yields $\hat{a} = 45$ (estimated total defects) and $\hat{b} = 0.02$ per test-hour, with 38 defects already discovered and corrected at $t = 120$ test-hours.

- Estimated remaining defects: $45 - 38 = 7$
- Current failure intensity: $\mu'(t) = ab\,e^{-bt} = 45 \times 0.02 \times e^{-0.02 \times 120} \approx 0.0817$ defects/test-hour

**Output**

If the release criterion requires estimated failure intensity below $0.02$ defects/test-hour, solving $ab\,e^{-bt^*} = 0.02$ for $t^*$ gives the additional test time required before the release gate can be considered satisfied — directly informing the test schedule and release go/no-go decision, rather than relying on a fixed test-duration heuristic disconnected from actual observed defect discovery trends.

### Conclusion

Reliability Growth Modeling provides the quantitative backbone for managing the test-analyze-fix-test process across both hardware and software domains, using NHPP-based models (Duane, Crow-AMSAA for hardware; Goel-Okumoto, Musa-Okumoto for software) to track how failure intensity decreases with cumulative test effort and corrective action. Its outputs — growth rate estimates, projected defect content, and required additional test time — directly feed release/qualification decisions within the broader V&V lifecycle, provided practitioners correctly distinguish observed growth from projected growth (via fix effectiveness factors) and ensure the underlying test data reflects a representative usage profile.

**Related Topics**

- Software Operational Profile Testing and its influence on SRGM validity
- Musa's Basic and Logarithmic-Poisson Execution Time Models in depth
- MIL-HDBK-189 and MIL-HDBK-781 reliability growth/demonstration test planning
- Non-Homogeneous Poisson Process (NHPP) statistical foundations and goodness-of-fit testing
- Reliability Demonstration Testing and confidence-bound calculations
- Defect density and defect removal effectiveness metrics in software quality assurance