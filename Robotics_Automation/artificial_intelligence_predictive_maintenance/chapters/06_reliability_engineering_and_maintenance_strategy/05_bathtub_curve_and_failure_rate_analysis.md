## Bathtub Curve and Failure Rate Analysis

### Overview

The bathtub curve is the classical reliability-engineering model describing how a population of components' instantaneous failure rate (hazard rate) changes over its operational lifetime, characterized by three distinct phases that together produce a curve resembling a bathtub's cross-section. Understanding this curve, and the failure rate mathematics underlying it, is foundational to reliability engineering: it explains why different maintenance strategies (and different statistical distributions) are appropriate at different points in an asset's life, and directly motivates the choice of degradation models and RUL estimation techniques used elsewhere in predictive maintenance.

### Key Points

- The bathtub curve divides an asset's lifetime into three phases: **Infant Mortality** (decreasing failure rate), **Useful Life** (approximately constant failure rate), and **Wear-Out** (increasing failure rate).
- Each phase is driven by a different underlying failure mechanism, and consequently is best modeled by different statistical distributions and addressed by different maintenance strategies.
- The **hazard rate function** $h(t)$, which the bathtub curve plots, is a distinct and more operationally informative quantity than the raw probability density of failure time.
- Not all components exhibit all three phases equally; the empirical failure-pattern findings underlying Reliability Centered Maintenance found that a substantial share of real-world failure modes do not follow the full bathtub shape.

### The Hazard Rate Function

For a random failure time $T$ with probability density $f(t)$ and survival function $R(t) = P(T > t)$ (the reliability function), the **hazard rate** (instantaneous failure rate, conditional on survival to time $t$) is:

$$h(t) = \frac{f(t)}{R(t)} = \frac{f(t)}{1 - F(t)}$$

**Key Points**

- $h(t)$ represents the instantaneous rate of failure *given survival up to time $t$* — a fundamentally conditional quantity, distinct from the unconditional failure density $f(t)$.
- This conditioning is what makes the hazard rate the appropriate quantity for describing how failure risk evolves specifically among the surviving population at each point in time, which is precisely the bathtub curve's subject.
- The cumulative hazard function $H(t) = \int_0^t h(u)\,du$ relates to the survival function via $R(t) = e^{-H(t)}$, providing a direct mathential link between the hazard rate shape and the resulting time-to-failure distribution.

### Phase 1: Infant Mortality (Decreasing Failure Rate)

**Key Points**

- Characterized by a high initial failure rate that decreases over time, typically attributed to manufacturing defects, material flaws, installation errors, or "weak" units in the population that fail early, leaving a progressively more robust surviving population.
- Standard mitigation in manufacturing and quality assurance is **burn-in testing**: deliberately operating units under stress conditions for a period before shipment/deployment, specifically to force early failures to occur before the unit reaches the customer or enters service.
- From a maintenance-strategy perspective, this phase argues against unnecessary early intervention on new equipment (which could itself introduce infant-mortality-type failures via a maintenance-induced defect) and instead favors close monitoring during initial commissioning to catch genuine early-life defects.

### Phase 2: Useful Life (Constant Failure Rate)

**Key Points**

- Characterized by an approximately constant hazard rate over time, implying that failures during this phase occur due to random external causes (overload events, environmental extremes, operator error) rather than any accumulating internal degradation process.
- A constant hazard rate is precisely the defining property of the **Exponential distribution** for time-to-failure — a well-established, standard mathematical result: if $h(t) = \lambda$ (constant), then $T \sim \text{Exponential}(\lambda)$.
- Because failures in this phase are not age-related, age-based preventive replacement provides no reliability benefit here — this is a central empirical justification, drawn from Reliability Centered Maintenance's foundational studies, for why fixed-interval preventive maintenance is often ineffective for components whose failure modes fall predominantly in this category.
- A notable mathematical property of the Exponential distribution during this phase is **memorylessness**: $P(T > t+s \mid T > t) = P(T > s)$ — the component's remaining life expectancy does not depend on its current age, a direct consequence of the constant hazard rate.

### Phase 3: Wear-Out (Increasing Failure Rate)

**Key Points**

- Characterized by an increasing hazard rate as accumulated fatigue, wear, corrosion, or material degradation progressively raises the likelihood of failure with age — the phase most directly relevant to the stochastic degradation models (Gamma process, Wiener process) and RUL estimation techniques central to modern predictive maintenance.
- The **Weibull distribution** is the standard flexible model for this phase, with its shape parameter $k$ controlling hazard rate behavior: $k>1$ produces an increasing hazard rate (wear-out), $k=1$ recovers the constant-hazard Exponential distribution (useful life), and $k<1$ produces a decreasing hazard rate (infant mortality) — making the Weibull distribution capable of representing all three bathtub phases depending on its shape parameter.
- This is the phase where preventive maintenance (fixed-interval replacement) and predictive maintenance (condition-based RUL forecasting) both have genuine reliability value, since failure risk is demonstrably and increasingly age/condition-related.

### The Weibull Hazard Function

$$h(t) = \frac{k}{\lambda}\left(\frac{t}{\lambda}\right)^{k-1}$$

where $k$ is the shape parameter and $\lambda$ is the scale parameter.

**Example**

```python
import numpy as np
from scipy.stats import weibull_min

def weibull_hazard_rate(t, k, lam):
    """Weibull hazard rate function h(t) = (k/lambda) * (t/lambda)^(k-1)."""
    return (k / lam) * (t / lam) ** (k - 1)

t = np.linspace(0.01, 10, 500)

# Three shape parameters illustrating the three bathtub phases
h_infant = weibull_hazard_rate(t, k=0.5, lam=5)   # decreasing hazard: infant mortality
h_useful = weibull_hazard_rate(t, k=1.0, lam=5)   # constant hazard: useful life (Exponential)
h_wearout = weibull_hazard_rate(t, k=3.0, lam=5)  # increasing hazard: wear-out

print(f"Infant mortality hazard at t=1: {h_infant[np.argmin(np.abs(t-1))]:.4f}, "
      f"at t=8: {h_infant[np.argmin(np.abs(t-8))]:.4f}")
print(f"Wear-out hazard at t=1: {h_wearout[np.argmin(np.abs(t-1))]:.4f}, "
      f"at t=8: {h_wearout[np.argmin(np.abs(t-8))]:.4f}")
```

### The Bathtub Curve — Conceptual Shape

```mermaid
flowchart LR
    A["Infant Mortality (svg_diagram: decreasing hazard, k<1)"] --> B["Useful Life (svg_diagram: constant hazard, k=1)"]
    B --> C["Wear-Out (svg_diagram: increasing hazard, k>1)"]
```

### Phase Comparison and Maintenance Strategy Alignment

| Phase | Hazard Rate Trend | Typical Cause | Standard Distribution | Appropriate Maintenance Strategy |
| --- | --- | --- | --- | --- |
| Infant Mortality | Decreasing | Manufacturing/installation defects | Weibull ($k<1$) | Burn-in testing, close early monitoring |
| Useful Life | Constant | Random external events | Exponential ($k=1$) | Reactive (age-based PM provides no benefit) |
| Wear-Out | Increasing | Accumulated fatigue, wear, corrosion | Weibull ($k>1$) | Preventive (scheduled) or Predictive (condition-based) |

### Estimating and Fitting the Bathtub Curve

**Key Points**

- Empirically estimating the hazard rate shape from field failure data typically involves fitting flexible parametric distributions (Weibull being the most common single-distribution choice) or, for data clearly exhibiting a full bathtub shape, a mixture or piecewise model combining multiple distributions across different life phases.
- Non-parametric hazard rate estimation (e.g., via kernel-smoothed estimates of the Nelson-Aalen cumulative hazard estimator) is used when the underlying failure mechanism's parametric form is unknown or when a flexible, data-driven curve is preferred over an assumed distributional shape.
- Right-censored data (units still operating without having failed at the time of analysis) is common and must be handled with appropriate survival-analysis techniques (e.g., Kaplan-Meier estimation of the survival function) rather than simply discarding or ignoring not-yet-failed units, which would otherwise bias the hazard rate estimate.

### Relevance to Predictive Maintenance

**Key Points**

- The bathtub curve's wear-out phase is the operational regime that PdM's stochastic degradation models (Gamma process, Wiener process, Inverse Gaussian process) and machine learning-based RUL estimators are specifically designed to characterize and forecast.
- Correctly identifying which bathtub phase a given asset or component is currently in is a prerequisite step before applying age-based RUL models: applying a wear-out-phase degradation model to a component still within its useful-life (constant hazard) phase would produce a misleading, artificially precise RUL forecast for what is, in that phase, effectively random failure timing.
- The Weibull distribution's role as the empirical justification for Reliability Centered Maintenance's failure-mode-specific strategy selection directly reinforces why not every component in a fleet is a good candidate for PdM investment — components confirmed to be predominantly in the useful-life phase are, by the mathematics of the constant hazard rate, poor candidates for age- or condition-based RUL forecasting.

### Common Pitfalls

- Assuming every component follows the full three-phase bathtub shape, when empirical reliability studies have found many real failure modes exhibit only one or two of the three phases, or a shape that does not match the classical bathtub pattern at all.
- Applying age-based preventive maintenance to a component confirmed to be in its constant-hazard useful-life phase, providing no genuine reliability benefit due to the memoryless property of the underlying Exponential distribution.
- Ignoring right-censored data (currently surviving units) when estimating failure rate curves from field data, which biases the resulting hazard rate estimate toward the failure characteristics of only the units that have failed so far.
- Conflating the hazard rate $h(t)$ with the raw failure time probability density $f(t)$ — these are related but distinct quantities, and the bathtub curve specifically describes the former, conditional quantity, not the latter.

**Next Steps**

- Reliability Centered Maintenance Principles
- Stochastic Processes for Degradation Modeling
- Extreme Value Theory for Failure Analysis
- Survival Analysis and Censored Data Techniques (Kaplan-Meier, Nelson-Aalen)
- Reactive Preventive and Predictive Maintenance
- Failure Mode and Effects Analysis (FMEA)
- Weibull Analysis for Reliability Engineering