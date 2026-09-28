## Monte Carlo Simulation and Uncertainty Quantification


### Overview

Monte Carlo simulation quantifies uncertainty by repeatedly sampling random values from specified probability distributions for uncertain inputs, running a defined calculation or model with each sampled set of values, and aggregating the resulting collection of outputs into an output probability distribution. Applied to supply chain, it converts single-point deterministic calculations (a demand forecast, a total landed cost estimate, a project completion date) into full probability distributions, allowing decision-makers to see the genuine range and likelihood of outcomes rather than a single number that implicitly and often misleadingly suggests certainty.

### Core Methodology

**Basic Monte Carlo Procedure**

1. Identify the uncertain input variables in a calculation or model (demand, lead time, cost, yield rate)
2. Specify a probability distribution for each uncertain input, based on historical data, expert judgment, or a combination
3. Randomly sample one value from each input distribution
4. Run the underlying calculation or model using this sampled set of values, producing one output value
5. Repeat steps 3–4 many times (typically thousands to tens of thousands of iterations), each time drawing a new random sample
6. Aggregate the resulting collection of output values into an output distribution, from which summary statistics (mean, standard deviation, percentiles, probability of exceeding a threshold) can be computed

$$\hat{P}(X \leq x) \approx \frac{1}{N} \sum_{i=1}^{N} \mathbb{1}[X_i \leq x]$$

where $X_i$ is the output value from simulation iteration $i$, $N$ is the total number of iterations, and $\mathbb{1}[\cdot]$ is an indicator function equal to 1 when the condition holds.

**Key Points**

- Monte Carlo simulation is fundamentally a sampling-based numerical technique, distinguished from discrete event simulation by its focus on modeling the propagation of input uncertainty through a (often otherwise static) calculation, rather than modeling the dynamic, time-evolving behavior of queuing, entities, and processes; the two techniques are frequently combined, with DES models themselves incorporating Monte Carlo-style random sampling for their stochastic input distributions
- The number of iterations required for a stable, reliable output distribution depends on the complexity of the underlying calculation and the desired precision of the resulting estimates (particularly extreme percentile or tail-probability estimates, which require more iterations to estimate reliably than central estimates like the mean), and convergence should be checked (e.g., verifying that key output statistics stabilize as iteration count increases) rather than assumed from a fixed, universal iteration count

### Selecting Input Probability Distributions

**Common Distribution Choices in Supply Chain Applications**

- **Normal distribution**: commonly used for demand forecast error and other variables that are reasonably symmetric around a central value, though real demand data frequently exhibits skew that a normal distribution does not capture well
- **Lognormal distribution**: frequently more appropriate than normal for variables that cannot be negative and tend to be right-skewed (lead times, certain cost overruns), since it naturally excludes negative values and allows for a long right tail
- **Triangular distribution**: a simple, commonly used distribution when only a minimum, most-likely, and maximum value can be reasonably estimated (frequently used when historical data is sparse but subject matter expert judgment is available)
- **PERT/Beta-PERT distribution**: similar to triangular but with a smoother, more realistic shape between the specified minimum, most-likely, and maximum values, commonly used in project duration estimation
- **Empirical/historical distributions**: directly using the observed historical distribution of a variable (via bootstrap resampling from historical data) rather than fitting a theoretical distribution, avoiding the risk of a poorly-fitting theoretical distribution assumption when sufficient historical data exists

**Key Points**

- Distribution choice should be informed by the actual shape of available historical data wherever possible (checking for skew, boundedness, and other structural features) rather than defaulting to a normal distribution purely out of familiarity or convenience, since a poorly chosen distribution shape, particularly one that fails to capture genuine skew or tail behavior, can produce a misleading output distribution, especially in the tails
- When historical data is genuinely too sparse to support statistical distribution fitting, structured expert elicitation methods (asking domain experts for minimum, maximum, and most likely estimates, potentially supporting a triangular or PERT distribution) provide a defensible, if less statistically rigorous, alternative to either fabricating a precise distribution from inadequate data or omitting the uncertainty analysis entirely

### Modeling Correlation Between Uncertain Inputs

**Why Independence Assumptions Can Mislead**

A naive Monte Carlo implementation samples each uncertain input independently, which is only correct if the inputs genuinely are statistically independent. Many real supply chain uncertain inputs are correlated (a broad economic downturn scenario would plausibly reduce demand across multiple product lines simultaneously, or a regional disruption would plausibly affect lead time and cost for multiple suppliers in that region at the same time), and ignoring this correlation in the simulation systematically understates the true variability and, particularly, the true tail risk of the output distribution, since correlated adverse events are more likely to occur together than an independence assumption would suggest.

**Techniques for Modeling Correlation**

- **Copula methods**: allow specification of a defined dependency structure between variables independent of each variable's own marginal distribution shape, providing a flexible way to model varying degrees and forms of correlation
- **Correlated random number generation**: techniques (such as Cholesky decomposition applied to a specified correlation matrix) that generate correlated random draws directly from specified marginal distributions and a target correlation structure
- **Scenario-linked sampling**: rather than modeling continuous correlation directly, define a small number of coherent macro-scenarios (recession, disruption, normal growth) each with internally consistent parameter values across multiple inputs, and sample from these scenarios (potentially combined with additional independent variation within each scenario) rather than modeling full continuous correlation

**Key Points**

- The choice between formal correlation modeling (copulas, correlated sampling) and scenario-linked sampling often comes down to data availability and organizational communication preference: formal correlation modeling requires reasonably reliable correlation estimates (which face the same estimation challenges discussed under sourcing portfolio optimization's risk correlation modeling), while scenario-linked sampling is often more intuitive to communicate to business stakeholders even if less granular
- Ignoring correlation entirely (treating all uncertain inputs as independent when they genuinely are not) is one of the most common and consequential errors in practical Monte Carlo implementation, since it specifically understates tail risk, the very output that uncertainty quantification is often most valuable for informing

### Monte Carlo Simulation Process (svg_diagram)

```mermaid
flowchart TD
    A["Identify Uncertain Inputs
    (demand, lead time, cost, yield)"] --> B["Specify Probability
    Distribution for Each Input
    (Normal, Lognormal, Triangular,
    Empirical, etc.)"]
    B --> C["Model Correlation Between
    Inputs (Copulas, Correlated
    Sampling, or Scenario-Linking)"]
    C --> D["Iteration Loop:
    Randomly Sample Input Values"]
    D --> E["Run Underlying Calculation
    or Model with Sampled Values"]
    E --> F["Record Output Value"]
    F --> G{"Sufficient Iterations
    for Convergence?"}
    G -->|"No"| D
    G -->|"Yes"| H["Aggregate Output Distribution:
    Mean, Std Dev, Percentiles,
    Probability of Threshold Exceedance"]
```

### Common Supply Chain Applications

**Demand Forecasting Uncertainty**

Quantifying the full range of plausible demand outcomes (rather than a single point forecast), directly informing safety stock calculations, capacity planning, and the risk-explicit sourcing and network design decisions covered elsewhere, by providing the actual output distribution needed for percentile-based planning (e.g., planning to the 90th percentile of demand rather than the mean).

**Total Landed Cost and Project Cost Estimation**

Modeling uncertainty across multiple contributing cost components (freight rate variability, currency exchange rate movement, duty/tariff changes, raw material price volatility) to produce a full distribution of total landed cost or project cost outcomes, rather than a single deterministic estimate that implicitly assumes every component lands exactly at its expected value simultaneously.

**Project and Capacity Timeline Risk**

Modeling uncertainty in individual task durations within a capacity expansion or major project (construction delays, equipment lead times, regulatory approval timing) to produce a probability distribution of overall project completion date, directly informing the capacity expansion and investment timing decisions covered elsewhere with genuine confidence-level completion estimates rather than a single deterministic date.

**Inventory and Service Level Risk Quantification**

Simulating the full joint distribution of demand and lead time uncertainty to quantify the actual probability of stockout or the expected magnitude of shortfall under a given inventory policy, providing a more complete risk picture than a safety stock formula based on a single assumed distribution shape for each variable in isolation.

**Key Points**

- Monte Carlo simulation is particularly valuable specifically for calculations involving multiple simultaneously uncertain inputs whose combined effect on the output is not easily derived analytically (a total landed cost estimate with five or six independently and jointly uncertain contributing cost components is a natural candidate), since a purely analytical propagation of uncertainty through a complex, multi-variable calculation frequently becomes mathematically intractable well before a Monte Carlo simulation would
- Percentile-based decision-making (e.g., "size safety stock to cover the 95th percentile of demand during lead time" or "commit to a project completion date with 80% confidence") is a direct and practically valuable output of Monte Carlo analysis that a single deterministic point estimate cannot provide, and represents one of the clearest practical decision-support benefits of the technique

### Interpreting and Communicating Monte Carlo Output

**Beyond the Mean: Communicating the Full Distribution**

A common and significant failure in practice is running a Monte Carlo simulation but then reporting only the resulting mean value to decision-makers, effectively discarding the uncertainty quantification effort's primary value. Effective communication typically presents the full output distribution (via histogram or cumulative distribution function), key percentiles (P10, P50/median, P90, or similar), and, where relevant to the decision, the probability of exceeding a specific threshold of concern (e.g., "there is a 23% probability that total project cost exceeds the approved budget").

**Tornado Diagrams and Sensitivity Within Monte Carlo**

As with deterministic sensitivity analysis, Monte Carlo results can be decomposed to identify which uncertain input variables contribute most to the output variance (commonly via a correlation or regression-based sensitivity analysis applied across the simulation's iteration results), directing further data collection or risk mitigation attention toward the inputs that matter most to the output uncertainty, rather than treating all uncertain inputs as equally important to refine or manage.

**Key Points**

- Reporting only the mean of a Monte Carlo output distribution to decision-makers largely defeats the purpose of running the simulation in the first place, since the mean alone provides no more decision-relevant information about risk and variability than the original single-point deterministic estimate the simulation was meant to improve upon
- Threshold-exceedance probability statements (the probability of a specific bad or good outcome occurring) are frequently the most directly decision-relevant output of a Monte Carlo analysis for risk-management purposes, more actionable for many business decisions than abstract statistical measures like variance or standard deviation alone

### Common Pitfalls

- Assuming independence between uncertain inputs that are genuinely correlated, systematically understating true output variability and tail risk
- Defaulting to a normal distribution for every uncertain input without checking whether the actual historical data or plausible behavior of that variable exhibits meaningful skew or boundedness that a normal distribution would misrepresent
- Running an insufficient number of iterations for the precision required, particularly when the decision depends on accurate estimation of extreme percentiles or tail probabilities rather than just the central mean
- Reporting only the mean of the output distribution to decision-makers, discarding the risk and variability information that is the primary value of performing Monte Carlo analysis in the first place

**Related Topics**

- Stochastic programming and robust optimization
- Discrete Event Simulation of Supply Networks
- Model Validation, Sensitivity Analysis, and Decision Support
- Sourcing portfolio optimization under risk
- Capacity Expansion and Investment Timing Models
- Safety stock modeling under demand and lead time variability