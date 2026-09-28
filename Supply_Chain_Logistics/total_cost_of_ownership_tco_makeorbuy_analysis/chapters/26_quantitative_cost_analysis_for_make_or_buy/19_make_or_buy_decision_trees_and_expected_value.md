## Make or Buy Decision Trees and Expected Value


### Purpose and Context

Decision tree analysis combined with expected value (EV) calculation is a quantitative technique used to evaluate make-or-buy decisions under uncertainty. Unlike static cost comparisons that assume a single known outcome, this approach explicitly models multiple possible future states (e.g., demand levels, supplier reliability, cost fluctuations) and their associated probabilities, allowing a decision-maker to select the alternative with the most favorable probability-weighted outcome.

This technique is most valuable when the make-or-buy choice carries material uncertainty — for example, when a "make" option requires a large upfront capital investment whose payoff depends on uncertain future demand, or when a "buy" option carries supplier risk (delivery delays, quality variability, price escalation).

### Core Components of a Decision Tree

**Key Points**

- **Decision nodes** (typically drawn as squares): Points where the organization chooses between discrete alternatives, such as "Make" vs. "Buy."
- **Chance nodes** (typically drawn as circles): Points where an uncertain event occurs, each branch representing a possible outcome with an associated probability.
- **Terminal/payoff nodes**: The end of each branch, showing the financial outcome (cost or profit) associated with that complete path through the tree.
- **Branch probabilities**: Must sum to 1.0 across all branches emanating from a single chance node.

### Expected Value Formula

The expected value of a chance node is the probability-weighted sum of all possible outcomes emanating from it:

$$EV = \sum_{i=1}^{n} P_i \times X_i$$

Where $P_i$ is the probability of outcome $i$ and $X_i$ is the payoff (or cost) associated with outcome $i$, across $n$ mutually exclusive and collectively exhaustive outcomes.

For a make-or-buy decision node with two alternatives, the decision rule (when outcomes are expressed as costs, lower is better) is:

$$\text{Decision} = \begin{cases} \text{Make} & \text{if } EV_{make} < EV_{buy} \\ \text{Buy} & \text{if } EV_{buy} < EV_{make} \end{cases}$$

When outcomes are expressed as profits or contribution margins (higher is better), the inequality direction reverses.

### Solving a Decision Tree: Rollback (Backward Induction)

Decision trees are solved using a technique called **backward induction** or **rollback analysis**: starting from the terminal nodes at the right-hand side of the tree and working backward toward the initial decision node.

**[Confirmed]** At each chance node encountered during rollback, the analyst replaces the node with its calculated expected value. At each decision node, the analyst replaces the node with the value of the best available branch (minimum cost or maximum profit), and prunes (discards) the inferior branches.

### Worked Example

A manufacturer is deciding whether to **make** a component in-house (requiring a $200,000 upfront tooling investment) or **buy** it from an external supplier at a fixed unit price. The outcome depends on uncertain annual demand.

**Demand scenarios and probabilities:**

| Demand Scenario | Probability |
| --- | --- |
| High Demand | 0.40 |
| Medium Demand | 0.35 |
| Low Demand | 0.25 |

**Make branch (in-house production), total annual cost including amortized tooling:**

| Demand Scenario | Total Cost |
| --- | --- |
| High | $180,000 |
| Medium | $210,000 |
| Low | $260,000 |

**Buy branch (external supplier), total annual cost:**

| Demand Scenario | Total Cost |
| --- | --- |
| High | $195,000 |
| Medium | $205,000 |
| Low | $215,000 |

**Expected value of Make:**

$$EV_{make} = (0.40 \times 180{,}000) + (0.35 \times 210{,}000) + (0.25 \times 260{,}000)$$



$$EV_{make} = 72{,}000 + 73{,}500 + 65{,}000 = \$210{,}500$$

**Expected value of Buy:**

$$EV_{buy} = (0.40 \times 195{,}000) + (0.35 \times 205{,}000) + (0.25 \times 215{,}000)$$



$$EV_{buy} = 78{,}000 + 71{,}750 + 53{,}750 = \$203{,}500$$

Since $EV_{buy} (\$203{,}500) < EV_{make} (\$210{,}500)$, the expected-value-minimizing decision is to **buy**, despite the "make" option performing better under the high-demand scenario. This illustrates a central insight of EV analysis: the optimal decision under uncertainty may differ from the optimal decision under any single most-likely scenario.

### Decision Tree Diagram

```mermaid
flowchart LR
    D0{Make or Buy?}
    D0 -->|Make| C1((Demand Uncertainty))
    D0 -->|Buy| C2((Demand Uncertainty))

    C1 -->|High 0.40| M1[Cost: $180,000]
    C1 -->|Medium 0.35| M2[Cost: $210,000]
    C1 -->|Low 0.25| M3[Cost: $260,000]

    C2 -->|High 0.40| B1[Cost: $195,000]
    C2 -->|Medium 0.35| B2[Cost: $205,000]
    C2 -->|Low 0.25| B3[Cost: $215,000]

    C1 -.EV.-> EV1[EV Make = $210,500]
    C2 -.EV.-> EV2[EV Buy = $203,500]
```

### Rollback Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Decision Tree Rollback Structure (svg_diagram)</text>
<rect x="30" y="160" width="40" height="40" fill="#f5d76e" stroke="#333" stroke-width="2" />
<text x="50" y="184" text-anchor="middle" font-size="12" font-weight="bold">D</text>
<text x="20" y="215" font-size="11">Decision Node</text>
<line x1="70" y1="170" x2="200" y2="90" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="190" x2="200" y2="270" stroke="#333" stroke-width="1.5" />
<text x="100" y="120" font-size="11">Make</text>
<text x="100" y="250" font-size="11">Buy</text>
<circle cx="220" cy="90" r="20" fill="#a8d5ba" stroke="#333" stroke-width="2" />
<text x="220" y="95" text-anchor="middle" font-size="12" font-weight="bold">C</text>
<circle cx="220" cy="270" r="20" fill="#a8c6d5" stroke="#333" stroke-width="2" />
<text x="220" y="275" text-anchor="middle" font-size="12" font-weight="bold">C</text>
<text x="250" y="70" font-size="11">Chance Node</text>
<line x1="240" y1="80" x2="380" y2="30" stroke="#333" stroke-width="1" />
<line x1="240" y1="90" x2="380" y2="90" stroke="#333" stroke-width="1" />
<line x1="240" y1="100" x2="380" y2="150" stroke="#333" stroke-width="1" />
<text x="390" y="30" font-size="11">High: $180k</text>
<text x="390" y="94" font-size="11">Medium: $210k</text>
<text x="390" y="154" font-size="11">Low: $260k</text>
<line x1="240" y1="260" x2="380" y2="210" stroke="#333" stroke-width="1" />
<line x1="240" y1="270" x2="380" y2="270" stroke="#333" stroke-width="1" />
<line x1="240" y1="280" x2="380" y2="330" stroke="#333" stroke-width="1" />
<text x="390" y="210" font-size="11">High: $195k</text>
<text x="390" y="274" font-size="11">Medium: $205k</text>
<text x="390" y="334" font-size="11">Low: $215k</text>
<rect x="560" y="70" width="180" height="40" fill="#e3f2e1" stroke="#333" />
<text x="650" y="95" text-anchor="middle" font-size="12" font-weight="bold">EV(Make) = $210,500</text>
<rect x="560" y="250" width="180" height="40" fill="#d4e8f0" stroke="#333" />
<text x="650" y="275" text-anchor="middle" font-size="12" font-weight="bold">EV(Buy) = $203,500 ✓</text>
</svg>

### Sensitivity of the Decision to Probability Estimates

**[Inference]** Because the make-or-buy decision under EV analysis depends directly on the assigned probabilities, the robustness of the conclusion should be tested by varying the probability estimates within a plausible range (sensitivity analysis) to identify the threshold probability at which the decision flips from "buy" to "make" or vice versa.

The break-even probability of high demand, $P_{high}^*$, at which $EV_{make} = EV_{buy}$, can be solved algebraically by setting the two expected value expressions equal and solving for the unknown probability, holding the relative weights of the remaining scenarios constant. This threshold value is often more informative to decision-makers than a single point-estimate EV, because it indicates how much forecast error the conclusion can tolerate before the recommended decision changes.

### Incorporating Risk Attitude: Expected Value vs. Expected Utility

**[Confirmed]** Expected value analysis implicitly assumes risk neutrality — that the decision-maker is indifferent between a certain outcome and an uncertain outcome with the same expected value. In practice, organizations may be risk-averse, particularly when the variance of outcomes is large relative to the firm's risk tolerance (e.g., a "make" option with a wide payoff spread due to large fixed tooling investment).

**[Inference]** When risk aversion is material, some organizations supplement the raw expected value with a **certainty equivalent** derived from a utility function, or apply a **risk-adjusted discount rate** to the make branch's cash flows if the making option involves the more variable outcome distribution, since standard EV comparison alone does not capture the decision-maker's aversion to the wider dispersion of make-branch outcomes.

### Value of Perfect Information (Extension)

A related quantitative extension is the calculation of the **Expected Value of Perfect Information (EVPI)**, which measures the maximum amount a decision-maker should be willing to pay to eliminate demand uncertainty entirely before committing to make or buy.

$$EVPI = EV_{with\ perfect\ information} - EV_{best\ decision\ without\ information}$$

Where $EV_{with\ perfect\ information}$ is calculated by assuming the optimal choice is made under each demand scenario (i.e., choosing whichever of make/buy is cheaper for each individual scenario) and then weighting those optimal choices by their probabilities:

$$EV_{perfect\ info} = \sum_{i=1}^{n} P_i \times \min(X_{make,i}, X_{buy,i})$$

Applying this to the worked example: the decision-maker would choose Make under High demand ($180,000 < $195,000), and Buy under both Medium ($205,000 < $210,000) and Low demand ($215,000 < $260,000).

$$EV_{perfect\ info} = (0.40 \times 180{,}000) + (0.35 \times 205{,}000) + (0.25 \times 215{,}000)$$



$$EV_{perfect\ info} = 72{,}000 + 71{,}750 + 53{,}750 = \$197{,}500$$



$$EVPI = \$203{,}500 - \$197{,}500 = \$6{,}000$$

This means the firm should be willing to pay up to $6,000 for a forecasting mechanism or market study that perfectly predicts demand before finalizing the make-or-buy commitment.

### Common Pitfalls

- **Probability estimation bias**: Assigning subjective probabilities without a documented basis (historical frequency, expert elicitation, market research) undermines the credibility of the EV result.
- **Ignoring correlated risks**: Treating demand uncertainty and supplier reliability as independent chance nodes when they are actually correlated (e.g., high demand periods coinciding with supplier capacity strain) can misstate the true joint probability distribution.
- **Overreliance on a single EV figure**: Reporting only the expected value without the full payoff distribution or a sensitivity/break-even analysis can obscure downside risk exposure, particularly for the branch with higher variance.
- **Static tree over multi-period decisions**: A single-stage decision tree does not capture the option value of deferring a make/buy commitment or making a phased investment; multi-stage decision trees or real options analysis are required for that context.

### Next Steps

- Expected Value of Perfect Information (EVPI) and Expected Value of Sample Information (EVSI)
- Break-Even Probability Analysis and Sensitivity Tables in Decision Trees
- Risk-Adjusted Discount Rates in Capital Investment Comparisons
- Multi-Stage Decision Trees for Phased Make-or-Buy Commitments
- Real Options Analysis as an Alternative to Static Decision Trees
- Monte Carlo Simulation for Make-or-Buy Cost Uncertainty