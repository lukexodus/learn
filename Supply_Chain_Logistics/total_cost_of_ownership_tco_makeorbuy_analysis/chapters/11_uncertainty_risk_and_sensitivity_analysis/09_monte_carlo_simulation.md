## Monte Carlo Simulation


### Definition and Purpose

Monte Carlo simulation is a computational technique that estimates the full probability distribution of a model's output by repeatedly sampling random values from the specified probability distributions of its uncertain inputs, running the model once per sample, and aggregating the resulting outputs across thousands of iterations. In Total Cost of Ownership (TCO) and make-or-buy analysis, Monte Carlo simulation is the most comprehensive quantitative risk technique available: rather than examining one variable at a time (tornado diagrams), a handful of discrete scenarios (scenario analysis), or a small number of weighted states (expected value analysis), it produces the entire shape of the possible TCO outcome — its mean, variance, percentiles, and tail risk — while natively respecting correlation between inputs when specified.

The technique is named for the Monte Carlo Casino in Monaco, reflecting its reliance on repeated random sampling, conceptually analogous to games of chance.

### Relationship to Prior Sensitivity Techniques

Monte Carlo simulation is best understood as the technique that generalizes and subsumes the other sensitivity methods in this chapter:

| Technique | Relationship to Monte Carlo Simulation |
| --- | --- |
| Tornado diagrams | A one-at-a-time approximation; Monte Carlo simulation can generate an equivalent (and more statistically rigorous) sensitivity ranking via regression or correlation coefficients on the simulation output |
| Scenario analysis | A discrete, small-sample approximation of the same underlying joint probability space that Monte Carlo simulation samples continuously and exhaustively |
| Expected value analysis | Computes the mean of a small discrete outcome set; Monte Carlo simulation computes the same mean (and much more) from a much finer-grained, continuous sampling process |
| Decision trees | Model sequential decisions with discrete chance nodes; Monte Carlo simulation can be embedded within a decision tree's chance nodes when the underlying uncertainty is continuous rather than a few discrete states |
| Probability distributions for cost inputs | The direct input specification that Monte Carlo simulation consumes at each iteration |

### Core Algorithm

1. **Specify a probability distribution for every uncertain input variable** (e.g., triangular for supplier price, lognormal for maintenance cost, normal for labor rate), as covered under probability distributions for cost inputs, including any known correlations between inputs.
2. **Define the deterministic model** that maps a full set of input values to a single output value — in this context, the TCO or make-or-buy cost differential formula.
3. **Iterate $N$ times** (typically 1,000 to 100,000 iterations, depending on required precision):
   - Draw one random value from each input's specified distribution (respecting correlation structure if specified).
   - Compute the model output using that full set of sampled inputs.
   - Record the resulting output value.
4. **Aggregate the $N$ recorded output values** into a probability distribution (typically visualized as a histogram) and compute summary statistics: mean, standard deviation, percentiles, and probability of exceeding a specific threshold (e.g., probability that Buy costs more than Make).

### Worked Example: Simulating Make-or-Buy TCO Differential

Extending the component-sourcing example, define input distributions consistent with the triangular parameters established under probability distributions for cost inputs:

| Input Variable | Distribution | Parameters |
| --- | --- | --- |
| Annual demand volume | Triangular | min=40,000, mode=65,000, max=90,000 units |
| Supplier unit price | Triangular | min=$18.50, mode=$21.00, max=$24.00 |
| Direct labor rate (in-house) | Triangular | min=$28/hr, mode=$35/hr, max=$42/hr |
| Annual maintenance cost | Triangular | min=$45,000, mode=$62,000, max=$95,000 |
| Discount rate | Uniform | min=6%, max=12% |

A simulation is run for $N = 10{,}000$ iterations. On each iteration, one value is drawn from each distribution, and the TCO differential (Buy − Make) is computed using the same underlying cost formulas established in the tornado-diagram and break-even examples. The 10,000 resulting differential values are then aggregated.

Representative simulated output summary (illustrative values consistent with the deterministic base case of $450K established earlier in this chapter):

| Statistic | Value |
| --- | --- |
| Mean TCO differential | $438K (favors Buy) |
| Standard deviation | $142K |
| 10th percentile (P10) | $210K |
| 50th percentile (median, P50) | $435K |
| 90th percentile (P90) | $675K |
| Probability differential < $0 (Make becomes cheaper) | 4.2% |

**Interpretation**: The simulation confirms Buy is favored on average (mean $438K, consistent with the earlier expected-value calculation of $447.5K under the coarser three-point scenario model), but it additionally reveals that there is a small but non-negligible 4.2% probability that Make would actually turn out cheaper once the full continuous range of input uncertainty is considered jointly — information a single deterministic base-case calculation cannot provide at all, and that even the three-point scenario analysis could only crudely approximate.

### Output Distribution Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Simulated TCO Differential Distribution, N=10,000 (svg_diagram)</text>
<line x1="60" y1="290" x2="650" y2="290" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="290" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="355" y="320" text-anchor="middle" font-size="11" fill="#333">TCO Differential ($K, Buy - Make)</text>

<rect x="70" y="275" width="30" height="15" fill="#c0504d" opacity="0.6" />
<rect x="102" y="255" width="30" height="35" fill="#c0504d" opacity="0.7" />
<rect x="134" y="225" width="30" height="65" fill="#4a7ba6" />
<rect x="166" y="185" width="30" height="105" fill="#4a7ba6" />
<rect x="198" y="140" width="30" height="150" fill="#4a7ba6" />
<rect x="230" y="105" width="30" height="185" fill="#4a7ba6" />
<rect x="262" y="80" width="30" height="210" fill="#4a7ba6" />
<rect x="294" y="70" width="30" height="220" fill="#2e7d32" />
<rect x="326" y="75" width="30" height="215" fill="#4a7ba6" />
<rect x="358" y="95" width="30" height="195" fill="#4a7ba6" />
<rect x="390" y="125" width="30" height="165" fill="#4a7ba6" />
<rect x="422" y="160" width="30" height="130" fill="#4a7ba6" />
<rect x="454" y="200" width="30" height="90" fill="#4a7ba6" />
<rect x="486" y="235" width="30" height="55" fill="#4a7ba6" />
<rect x="518" y="260" width="30" height="30" fill="#4a7ba6" />
<rect x="550" y="275" width="30" height="15" fill="#4a7ba6" />

<line x1="100" y1="50" x2="100" y2="290" stroke="#c0504d" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="100" y="42" text-anchor="middle" font-size="10" fill="#c0504d">$0 (Make = Buy)</text>

<line x1="294" y1="50" x2="294" y2="290" stroke="#2e7d32" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="294" y="42" text-anchor="middle" font-size="10" fill="#2e7d32">Mean = $438K</text>

<text x="80" y="305" font-size="9" fill="#555">Make cheaper (4.2%)</text>

<text x="500" y="305" font-size="9" fill="#555">Buy strongly favored</text>

</svg>

The shaded red region to the left of the $0 line represents the 4.2% of simulated iterations in which the input combination happened to produce a negative differential — i.e., Make turning out cheaper than Buy — even though the distribution's center of mass sits well within the Buy-favored region.

### Sensitivity Analysis From Simulation Output: Regression and Correlation Coefficients

Once a Monte Carlo simulation has been run, the same input-sample and output-result pairs used to build the output distribution can be reused to produce a rigorous, statistically grounded equivalent of a tornado diagram, without needing to run separate one-at-a-time cases:

- **Rank correlation coefficients** between each input variable's sampled values and the resulting output values across all $N$ iterations indicate which inputs are most strongly associated with output variation.
- **Standardized regression coefficients**, obtained by regressing the output on all sampled inputs simultaneously, indicate each input's independent contribution to output variance, controlling for the other inputs — a more statistically defensible ranking than a one-at-a-time tornado diagram, because it accounts for the actual joint variation (including any specified correlation) rather than varying inputs in isolation.

This output is often itself displayed as a tornado-style bar chart, sometimes explicitly labeled a "sensitivity chart" or "correlation chart," distinguishing it from a classic OAT tornado diagram by construction even though the visual format is similar.

### Determining an Adequate Number of Iterations

The precision of Monte Carlo simulation output improves with the number of iterations $N$, following the general statistical relationship that the standard error of the estimated mean shrinks proportionally to $1/\sqrt{N}$:

$$SE(\bar{X}) = \frac{\sigma}{\sqrt{N}}$$

Doubling $N$ reduces the standard error by a factor of $\sqrt{2} \approx 1.41$, not by half — meaning that achieving materially higher precision requires disproportionately more iterations. In practice, analysts typically monitor whether key summary statistics (mean, P10, P90) stabilize and stop changing meaningfully as $N$ increases, and adopt that stabilized $N$ (commonly in the 5,000–50,000 range for typical business cost models) rather than computing a formal statistical stopping rule for every analysis. [Inference] The specific number of iterations needed for adequate stability depends on the number of input variables, the shape of their distributions, and the desired precision of the tail percentiles specifically, since tail estimates (e.g., P1 or P99) generally require more iterations to stabilize than the mean does.

### Correlated Sampling

As discussed under probability distributions for cost inputs, independently sampling each input distribution implicitly assumes no relationship between inputs. Monte Carlo simulation tools address correlated inputs primarily through:

- **Rank correlation matrices** (most commonly using the Spearman or Iman-Conover methods), which impose a specified correlation structure on the sampled values without requiring the underlying distributions themselves to be jointly normal.
- **Copula-based sampling**, a more general and flexible technique for inducing arbitrary dependency structures between sampled inputs, used when a simple linear correlation coefficient does not adequately capture the relationship (e.g., two variables that are strongly related only in extreme states).

Explicitly modeling correlation (e.g., a positive correlation between demand volume and freight cost, or a negative correlation between demand volume and per-unit supplier price) generally widens the tails of the resulting output distribution relative to an independent-sampling assumption, because correlated inputs are less likely to offset one another by chance.

### Simulation Process Flow

```mermaid
flowchart TD
    A["Specify probability
    distribution for each
    uncertain input"] --> B["Specify correlation
    structure between
    inputs, if any"]
    B --> C["Define deterministic
    TCO / make-or-buy
    model formula"]
    C --> D["Iterate N times:
    sample inputs, compute
    model output"]
    D --> E["Aggregate N outputs
    into a distribution"]
    E --> F["Compute mean, std dev,
    percentiles, probability
    of decision reversal"]
    E --> G["Compute correlation /
    regression coefficients
    for sensitivity ranking"]
    F --> H["Report full risk
    profile to decision-makers"]
    G --> H
```

### Software Implementation Approaches

Monte Carlo simulation for TCO modeling is implemented via several common approaches:

- **Spreadsheet add-ins** (e.g., risk-analysis add-ins for Excel) that provide native distribution functions, correlation matrix input, and automated sensitivity/tornado charting directly layered on top of an existing spreadsheet TCO model — the most common approach in business and procurement contexts because it requires no separate modeling environment.
- **Native scripting/statistical environments** (e.g., Python with NumPy/SciPy for distribution sampling, or R), used when the model is complex, requires custom logic beyond spreadsheet formulas, or needs to be run repeatedly as part of an automated pipeline.
- **Dedicated simulation and decision-analysis software**, offering more advanced features such as built-in decision-tree integration, copula-based correlation, and specialized reporting, typically used in larger-scale enterprise risk or engineering cost-estimating contexts.

[Unverified] Specific product names, feature sets, and current licensing terms for these tools change over time and are not verified here; current documentation should be consulted when selecting a specific implementation platform.

### Common Pitfalls

- **Garbage in, garbage out on input distributions**: Since Monte Carlo simulation output is only as reliable as the input distributions feeding it, poorly elicited or unvalidated distribution parameters (see probability distributions for cost inputs) will produce a precise-looking but potentially misleading output distribution.
- **Ignoring correlation**: Treating correlated inputs as independent, as noted above, systematically understates output variance and the probability of extreme outcomes.
- **Insufficient iterations for tail estimates**: Reporting a P1 or P99 value from a simulation with too few iterations can give a false sense of precision about rare-event probabilities specifically, even if the mean has already stabilized.
- **Model logic errors compounding across iterations**: Because the deterministic model is run thousands of times, a subtle formula error (e.g., an incorrect cell reference or sign error in the underlying TCO calculation) is replicated across every iteration and can be harder to notice than in a single deterministic calculation, since the output still "looks like" a plausible distribution.
- **Overreliance on the output distribution's precision**: A refined-looking histogram with sharp percentile boundaries can create an impression of certainty that is not actually warranted given the subjective judgment embedded in the input distribution choices; communicating simulation results alongside their key underlying assumptions helps guard against this.

### Strengths

- Produces the complete output probability distribution rather than a small number of discrete points, enabling percentile-based reporting (e.g., P10/P50/P90), explicit probability-of-decision-reversal statistics, and formal risk metrics.
- Natively incorporates correlation between input variables when specified, avoiding the independence limitation inherent in one-at-a-time techniques like tornado diagrams.
- Can be used to generate a statistically rigorous sensitivity ranking (via regression/correlation coefficients) as a byproduct of the same simulation run used for the overall risk distribution, rather than requiring separate analyses.

### Limitations

- Requires specifying a probability distribution (not just a single point estimate) for every material uncertain input, which is a materially larger elicitation burden than a simple three-point scenario or tornado range.
- Computationally more demanding than the other techniques in this chapter, though this is rarely a practical constraint for typical business TCO models given current computing capability.
- Results and their apparent precision can be misinterpreted by stakeholders unfamiliar with probabilistic output if not accompanied by clear explanation of the underlying assumptions and their subjectivity.
- Behavior of specific percentile estimates, especially in the tails, may vary meaningfully between simulation runs unless a sufficiently large and stable number of iterations has been used.

### Related Topics

- Probability Distributions for Cost Inputs
- Tornado Diagrams and One-at-a-Time Sensitivity Ranking
- Scenario Analysis for Correlated Input Variables
- Expected Value Analysis and Decision Trees
- Correlation Modeling and Copula-Based Sampling
- Value at Risk (VaR) and Downside Risk Reporting