## Probability Distributions for Cost Inputs

### Definition and Purpose

A probability distribution for a cost input is a mathematical description of the relative likelihood of that input taking on each possible value within its range, rather than a single deterministic number. In Total Cost of Ownership (TCO) and make-or-buy analysis, assigning probability distributions to uncertain inputs — supplier unit price, labor rate, demand volume, maintenance frequency, freight cost, exchange rates — is the foundational step that enables quantitative risk techniques such as Monte Carlo simulation, and provides the statistical rigor that discrete scenario analysis and expected value analysis approximate with only a handful of points.

Where scenario analysis and expected value analysis work with a small number of discrete states (low/base/high, each with an assigned probability), a full probability distribution describes the entire continuous (or finely discretized) range of possible values a cost input could take, along with the relative likelihood of each.

### Core Descriptive Statistics

Every probability distribution used for cost modeling is characterized by a small set of parameters that summarize its shape:

- **Mean ($\mu$)**: The probability-weighted average value, equivalent to the expected value of the distribution.
- **Standard deviation ($\sigma$)**: A measure of dispersion — how far values typically fall from the mean. Larger $\sigma$ indicates greater uncertainty.
- **Skewness**: A measure of asymmetry. Cost inputs are frequently right-skewed (a long tail toward higher costs) because cost overruns are typically unbounded on the upside but bounded on the downside (a cost cannot fall below zero, and rarely falls far below the base estimate).
- **Bounds**: Many cost-modeling distributions are explicitly bounded (a minimum and maximum), since costs and quantities have physically or contractually meaningful limits that an unbounded distribution (like a Normal distribution) would not respect.

### Common Distributions Used for Cost Inputs

**Normal (Gaussian) distribution.** Defined by mean $\mu$ and standard deviation $\sigma$, symmetric and unbounded in both directions:

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}} e^{-\frac{(x-\mu)^2}{2\sigma^2}}$$

Appropriate for cost inputs that result from the aggregation of many small, independent random effects (e.g., a labor rate subject to many minor market fluctuations), per the Central Limit Theorem. Its main drawback for cost modeling is that it assigns nonzero probability to negative values, which is often physically meaningless for a cost.

**Triangular distribution.** Defined by three points: minimum ($a$), most likely / mode ($m$), and maximum ($b$). The probability density rises linearly from $a$ to $m$ and falls linearly from $m$ to $b$:

$$f(x) = \begin{cases} \dfrac{2(x-a)}{(b-a)(m-a)} & a \le x \le m \\[6pt] \dfrac{2(b-x)}{(b-a)(b-m)} & m \le x \le b \end{cases}$$

The most widely used distribution in TCO and cost-estimating practice because it requires only three intuitive inputs — a low estimate, a most-likely estimate, and a high estimate — that subject-matter experts and estimators can typically provide without formal statistical training, and it is naturally bounded.

**PERT (Program Evaluation and Review Technique) distribution.** A smoothed variant of the triangular distribution, also defined by minimum, most likely, and maximum, but using a Beta distribution internally to place more weight near the most-likely value and less weight in the tails than the triangular distribution does. Widely used in project cost and schedule estimation because it avoids the triangular distribution's somewhat abrupt linear slopes.

**Uniform distribution.** Defined only by a minimum ($a$) and maximum ($b$), with every value in between equally likely:

$$f(x) = \frac{1}{b-a}, \quad a \le x \le b$$

Used when the analyst has genuine reason to believe all values in a range are equally plausible — most often as a conservative default when there is no basis to favor any particular value within a known range, rather than because a uniform distribution is believed to be the true underlying process.

**Lognormal distribution.** A distribution whose logarithm is normally distributed, producing a right-skewed shape naturally bounded at zero. Frequently used for cost inputs prone to multiplicative variation and cost-overrun asymmetry — for instance, supplier pricing subject to occasional large surcharges, or maintenance costs subject to occasional major repair events — because it captures the "many small negative surprises are impossible, but a few large positive-cost surprises are possible" pattern common in real cost data.

**Discrete distribution.** A distribution defined over a finite, explicitly listed set of values, each with an assigned probability summing to 1 — effectively the formal version of the scenario-analysis / expected-value-analysis table format (e.g., three demand states at 0.25/0.50/0.25), used directly as an input distribution within a larger simulation rather than as a standalone calculation.

### Comparative Shape Reference (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Common Cost-Input Distribution Shapes (svg_diagram)</text>


<text x="100" y="45" text-anchor="middle" font-size="11" fill="#333">Normal</text>

<path d="M 30 100 Q 60 95 80 70 Q 100 40 120 70 Q 140 95 170 100" fill="none" stroke="`#4a7ba6`" stroke-width="2.5" />

<line x1="20" y1="100" x2="180" y2="100" stroke="#999" stroke-width="1" />



<text x="290" y="45" text-anchor="middle" font-size="11" fill="#333">Triangular</text>

<path d="M 220 100 L 290 45 L 360 100" fill="none" stroke="`#c0504d`" stroke-width="2.5" />

<line x1="220" y1="100" x2="360" y2="100" stroke="#999" stroke-width="1" />



<text x="480" y="45" text-anchor="middle" font-size="11" fill="#333">Uniform</text>

<path d="M 420 100 L 420 60 L 540 60 L 540 100" fill="none" stroke="`#2e7d32`" stroke-width="2.5" />

<line x1="420" y1="100" x2="540" y2="100" stroke="#999" stroke-width="1" />



<text x="100" y="180" text-anchor="middle" font-size="11" fill="#333">PERT (Beta)</text>

<path d="M 30 240 Q 55 235 75 190 Q 95 150 100 148 Q 105 150 125 190 Q 145 235 170 240" fill="none" stroke="`#7b5ea7`" stroke-width="2.5" />

<line x1="20" y1="240" x2="180" y2="240" stroke="#999" stroke-width="1" />



<text x="290" y="180" text-anchor="middle" font-size="11" fill="#333">Lognormal</text>

<path d="M 220 240 Q 240 200 260 175 Q 275 160 290 175 Q 320 210 360 235" fill="none" stroke="`#e08e2b`" stroke-width="2.5" />

<line x1="220" y1="240" x2="360" y2="240" stroke="#999" stroke-width="1" />



<text x="480" y="180" text-anchor="middle" font-size="11" fill="#333">Discrete</text>

<rect x="435" y="200" width="18" height="40" fill="`#4a7ba6`" />

<rect x="470" y="150" width="18" height="90" fill="`#4a7ba6`" />

<rect x="505" y="210" width="18" height="30" fill="`#4a7ba6`" />

<line x1="420" y1="240" x2="540" y2="240" stroke="#999" stroke-width="1" />

</svg>

### Selecting a Distribution: Practical Guidance

| Situation | Recommended Distribution | Rationale |
| --- | --- | --- |
| Expert provides low/most-likely/high estimate, no further data | Triangular | Matches exactly the three inputs typically elicited from a subject-matter expert |
| Expert provides low/most-likely/high, with preference for smoother tails | PERT | Reduces overweighting of extreme tail values relative to triangular |
| Large sample of historical cost data, roughly symmetric | Normal | Justified by Central Limit Theorem when the cost arises from many additive factors; use with caution if negative values are implausible |
| Genuinely no basis to favor any value in a known range | Uniform | Conservative, maximum-entropy choice absent better information |
| Cost prone to occasional large positive surprises (e.g., surcharges, breakdowns) | Lognormal | Naturally right-skewed and bounded at zero |
| A small number of clearly defined discrete states (e.g., named demand scenarios) | Discrete | Matches the scenario/expected-value framework directly |

### Worked Example: Fitting a Triangular Distribution to a Cost Input

Suppose a make-or-buy TCO model requires a probability distribution for annual maintenance cost of an in-house production line. A maintenance engineer provides:

- Minimum plausible cost: $a = \$45{,}000$/year
- Most likely cost: $m = \$62{,}000$/year
- Maximum plausible cost: $b = \$95{,}000$/year

The mean of a triangular distribution is:

$$\mu = \frac{a + m + b}{3} = \frac{45{,}000 + 62{,}000 + 95{,}000}{3} = \frac{202{,}000}{3} \approx \$67{,}333$$

Note that the mean ($67,333) is higher than the most-likely value ($62,000) — a direct consequence of the distribution's right skew, since the maximum ($95,000) is farther from the mode than the minimum ($45,000) is. This is a common and important property to communicate to stakeholders: for right-skewed cost distributions, using the "most likely" single-point estimate in a deterministic TCO model will systematically understate the true expected cost.

The variance of a triangular distribution is:

$$\sigma^2 = \frac{a^2 + m^2 + b^2 - am - ab - mb}{18}$$

Substituting the values yields $\sigma^2 \approx 106{,}833{,}333$, so $\sigma \approx \$10{,}336$.

### Elicitation: Obtaining Distribution Parameters from Experts

Because probability distributions for cost inputs are frequently derived from subject-matter expert judgment rather than large historical datasets, structured elicitation practice matters:

1. **Anchor on a defensible range first.** Ask for the absolute minimum and maximum the expert believes are plausible (not merely "likely"), before asking for the most-likely value, to reduce anchoring bias toward an overly narrow range.
2. **Elicit a most-likely value separately.** Ask what value the expert would actually put in a single-point cost estimate if forced to choose one; this typically maps to the mode of a triangular or PERT distribution.
3. **Cross-check with historical data where available.** If prior projects or actual invoices exist for the same or a similar cost category, compare the expert's stated range against the empirical distribution of historical values.
4. **Test for overconfidence.** [Inference] Estimators, including domain experts, are frequently found in practice to state ranges that are narrower than the actual variability subsequently observed; deliberately widening elicited ranges by a calibration factor, or using a formal calibration training exercise beforehand, is a common mitigation, though the appropriate degree of widening is judgment-dependent and should be documented as an assumption rather than presented as a precise correction.
5. **Document the source and rationale.** Since these distributions materially drive downstream Monte Carlo or expected-value results, recording who provided the estimate and what basis (data, experience, benchmark) it rests on supports later audit and re-estimation.

### Correlated Input Distributions

Individually specifying a marginal distribution for each cost input, as described above, implicitly assumes independence between inputs unless correlation is separately modeled. In make-or-buy TCO models, several inputs are frequently correlated in practice — for instance, higher annual demand volume plausibly correlates with lower per-unit supplier pricing (volume discount effects) and with higher freight frequency. Capturing this requires either:

- **Explicit correlation coefficients** applied during sampling (e.g., using a rank correlation matrix in a Monte Carlo simulation engine), or
- **Scenario-based joint specification**, where entire coherent sets of correlated values are defined together (as in scenario analysis) rather than sampled independently.

Ignoring correlation when it is actually present tends to understate the true variability of the aggregate TCO output, because independent sampling allows favorable and unfavorable input draws to partially cancel out in ways that would not occur if the correlated inputs moved together.

### Relationship to Other Risk and Sensitivity Techniques

- **Monte Carlo simulation**: The direct consumer of probability distributions defined for cost inputs — a simulation engine repeatedly samples from each input's specified distribution (respecting any specified correlations) to build up a full distribution of the output TCO.
- **Expected value analysis and scenario analysis**: Can be understood as coarse, discretized approximations of an underlying continuous probability distribution — a three-point scenario table is effectively a distribution collapsed to three representative values and probabilities.
- **Tornado diagrams**: The low/high bounds used to construct a tornado diagram's bars are commonly derived directly from the same distribution parameters (e.g., the 10th and 90th percentiles of each input's fitted distribution) used for Monte Carlo simulation, providing methodological consistency between the two techniques.

### Strengths

- Provides a rigorous, mathematically explicit foundation for quantitative risk analysis, replacing ad hoc single-point or three-point cost estimates with a full description of uncertainty.
- Distributions such as triangular and PERT can be elicited from subject-matter experts using intuitive low/likely/high questions, without requiring the expert to have statistical training.
- Naturally bounded distributions (triangular, PERT, lognormal, uniform) avoid the physically implausible negative-cost values that an unconstrained Normal distribution can produce.

### Limitations

- **Elicitation subjectivity**: In the absence of extensive historical data, the choice of distribution shape and parameters remains a matter of expert judgment, and different experts may specify materially different distributions for the same cost input.
- **Distribution-shape sensitivity**: [Inference] The choice between similar-looking distributions (e.g., triangular versus PERT for the same low/likely/high inputs) can shift computed percentiles and tail probabilities meaningfully in a downstream simulation, even though the three headline parameters are identical, so the specific distribution choice should be documented rather than treated as an inconsequential technical detail.
- **Correlation is easy to omit**: Because each input distribution is often specified independently for practical convenience, correlation between inputs is frequently under-modeled unless deliberately addressed, leading to understated aggregate risk in downstream analysis.
- **Data scarcity for novel cost categories**: For genuinely new cost categories (e.g., a first-of-its-kind technology acquisition), there may be no historical basis at all for validating an expert-elicited distribution, leaving the analysis dependent on judgment alone.

### Related Topics

- Monte Carlo Simulation for TCO Modeling
- Expected Value Analysis and Discrete Probability Tables
- Tornado Diagrams and One-at-a-Time Sensitivity Ranking
- Correlation Modeling and Rank Correlation Matrices
- Expert Elicitation and Calibration Techniques
- Central Limit Theorem and Justification for Normal Approximations