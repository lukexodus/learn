## Expected Value Analysis

### Definition and Purpose

Expected value (EV) analysis is a decision technique that collapses a set of uncertain outcomes into a single, probability-weighted average figure, allowing direct comparison between alternatives under uncertainty. In Total Cost of Ownership (TCO) and make-or-buy contexts, expected value analysis is used when a cost or benefit outcome depends on discrete future states (e.g., demand levels, supplier reliability, currency movements) that each have an estimated probability of occurring, rather than a single deterministic value.

Where scenario analysis presents multiple discrete outcomes side by side for qualitative comparison, expected value analysis takes the further step of assigning explicit probabilities to those outcomes and computing a single weighted-average figure, converting a range of possibilities into one comparable number.

### Core Formula

For a discrete set of $n$ mutually exclusive outcomes, each with probability $p_i$ and associated cost or value $C_i$:

$$E[C] = \sum_{i=1}^{n} p_i \cdot C_i$$

subject to the constraint:

$$\sum_{i=1}^{n} p_i = 1$$

The expected value $E[C]$ represents the long-run average outcome if the same probabilistic situation were to recur many times — it is not necessarily a value that will actually occur in any single instance, but rather the probability-weighted center of the outcome distribution.

### Worked Example: Expected TCO Under Demand Uncertainty

Extending the make-or-buy component-sourcing case, suppose demand volume is uncertain and modeled as three discrete states with assigned probabilities, each producing a different TCO differential (Buy TCO − Make TCO, in $000s, positive favors Buy):

| Demand State | Probability | Annual Volume | TCO Differential |
| --- | --- | --- | --- |
| Low demand | 0.25 | 40,000 units | $180K (favors Make, since fixed tooling amortizes over more relevant volume than assumed here) |
| Base demand | 0.50 | 65,000 units | $450K (favors Buy) |
| High demand | 0.25 | 90,000 units | $710K (favors Buy) |

Applying the expected value formula:

$$E[C] = (0.25 \times 180) + (0.50 \times 450) + (0.25 \times 710)$$



$$E[C] = 45 + 225 + 177.5 = \$447.5K$$

**Interpretation**: The expected TCO differential across the three demand states is $447.5K in favor of Buy. Since this expected value is positive and of meaningful magnitude, the make-or-buy recommendation is to Buy, on an expected-value basis, even though the Low Demand state alone would favor Make. This is the central function of expected value analysis: it produces a single number for decision-making that properly accounts for the probability of each state, rather than anchoring on either the best case, the worst case, or an unweighted average.

### Expected Value in Decision Tree Form

Expected value analysis is most commonly implemented visually as a **decision tree**, particularly when a decision (e.g., Make vs. Buy) precedes a chance event (e.g., demand realization). The tree is evaluated by **backward induction**: computing expected values at each chance node starting from the endpoints and working back toward the decision node, then selecting the decision branch with the more favorable expected value.

```mermaid
flowchart LR
    D["Decision:
    Make or Buy?"] -->|Buy| B1["Chance node:
    Demand realization"]
    D -->|Make| M1["Chance node:
    Demand realization"]

    B1 -->|p=0.25 Low| B1a["Cost: $610K"]
    B1 -->|p=0.50 Base| B1b["Cost: $980K"]
    B1 -->|p=0.25 High| B1c["Cost: $1,360K"]

    M1 -->|p=0.25 Low| M1a["Cost: $790K"]
    M1 -->|p=0.50 Base| M1b["Cost: $1,430K"]
    M1 -->|p=0.25 High| M1c["Cost: $2,070K"]
```

Backward induction computes:

$$E[C_{Buy}] = 0.25(610) + 0.50(980) + 0.25(1{,}360) = 152.5 + 490 + 340 = \$982.5K$$



$$E[C_{Make}] = 0.25(790) + 0.50(1{,}430) + 0.25(2{,}070) = 197.5 + 715 + 517.5 = \$1{,}430K$$

Since $E[C_{Buy}] < E[C_{Make}]$ ($982.5K vs. $1,430K), Buy is the expected-value-minimizing decision. Note this matches the TCO-differential calculation above, since $E[C_{Make}] - E[C_{Buy}] = 1{,}430 - 982.5 = 447.5$, consistent with the earlier result.

### Expected Value of Perfect Information (EVPI)

A key extension of expected value analysis in make-or-buy decisions is the **Expected Value of Perfect Information (EVPI)** — the maximum amount a decision-maker should be willing to pay to eliminate uncertainty about which state will occur before committing to Make or Buy.

$$EVPI = E[C_{\text{with perfect information}}] - E[C_{\text{best decision without information}}]$$

Under perfect information, the decision-maker would choose the cheaper alternative *for each state individually*, rather than committing to one alternative across all states:

$$E[C_{\text{perfect info}}] = \sum_{i=1}^{n} p_i \cdot \min(C_{Buy,i}, C_{Make,i})$$

Applying this to the example: under perfect information, the decision-maker would choose Buy ($610K) in the Low state, Buy ($980K) in the Base state, and Buy ($1,360K) in the High state — in this particular example Buy happens to dominate in every state, so:

$$E[C_{\text{perfect info}}] = 0.25(610) + 0.50(980) + 0.25(1{,}360) = \$982.5K$$



$$EVPI = 982.5 - 982.5 = \$0$$

**Interpretation**: Because Buy is the cheaper option in every demand state in this example, no amount of additional demand forecasting information would change the decision — EVPI is zero, meaning there is no expected benefit to investing in a better demand forecast for this specific decision. [Inference] In cases where the optimal choice flips between states (e.g., if Make had been cheaper under the Low state), EVPI would be strictly positive, quantifying the maximum justified spend on market research, demand forecasting, or a supplier price lock to resolve the uncertainty before committing.

### Expected Value of Sample Information (EVSI)

A related, more realistic extension recognizes that most real-world information-gathering (a market study, a pilot production run, a supplier RFQ) is imperfect rather than perfect. **EVSI** quantifies the expected value gained from a specific, imperfect information source rather than from hypothetical perfect information, computed by updating probabilities via Bayes' theorem based on the information source's known accuracy, then recomputing the expected value of the resulting (improved but still imperfect) decision. EVSI is always less than or equal to EVPI, since imperfect information cannot be worth more than perfect information.

### Risk-Neutral Assumption and Its Limits

Standard expected value analysis is **risk-neutral**: it treats a guaranteed $450K cost as exactly equivalent in desirability to a 50/50 gamble between $0 and $900K, since both have the same expected value. This assumption is reasonable for organizations making many similar, relatively small decisions where outcomes average out over time (the law of large numbers), but becomes questionable for:

- **Large, one-time decisions** where a single bad outcome could threaten organizational solvency (e.g., a catastrophic supplier failure scenario with low probability but severe cost).
- **Risk-averse decision contexts**, where decision-makers prefer a lower-variance option even at a worse expected value (e.g., preferring a guaranteed $500K cost over a gamble with a $450K expected value but a 10% chance of a $2M cost spike).

[Inference] Organizations addressing this limitation typically supplement expected value analysis with **expected utility theory** (replacing raw cost with a utility function that penalizes variance) or with explicit **downside risk metrics** such as Value at Risk (VaR) or the worst-case outcome at a given confidence level, rather than relying on expected value alone for high-stakes, low-frequency decisions.

### Relationship to Other Sensitivity and Risk Techniques

- **Scenario analysis**: Expected value analysis is scenario analysis with probabilities attached; it converts scenario analysis's discrete range of outcomes into a single weighted figure suitable for direct numerical comparison.
- **Decision tree analysis**: The formal structural tool for applying expected value analysis to sequential decisions, particularly when a decision maker faces further decision points contingent on how earlier chance events resolve.
- **Monte Carlo simulation**: Can be understood as a continuous-distribution generalization of expected value analysis — instead of a handful of discrete states with assigned probabilities, Monte Carlo simulation samples thousands of values from continuous probability distributions and computes the expected value (mean) of the resulting output distribution, along with its full shape (variance, percentiles, tail risk).
- **Tornado diagrams**: Identify which variables warrant the probabilistic treatment of expected value analysis in the first place; a variable with negligible sensitivity does not need explicit probability-weighting.

### Common Pitfalls in Applying Expected Value Analysis

- **Probability estimation error**: Since probabilities $p_i$ are frequently subjective judgments rather than data-derived frequencies, the expected value result is only as credible as the probability estimates feeding it. Sensitivity testing of the probabilities themselves (varying $p_i$ and observing whether the recommended decision changes) is good practice.
- **Ignoring correlation between states across time**: If the analysis is applied to a multi-year TCO model, assuming demand states are drawn independently in each year when they are actually correlated (a low-demand year is likely followed by another low-demand year) can materially misstate the true expected value; explicit multi-period or Markov-chain modeling addresses this but is beyond simple single-period expected value analysis.
- **Treating expected value as a guarantee**: Since expected value is a long-run average, applying it to a genuinely one-off decision without acknowledging the variance around that average can create false confidence; pairing the expected value figure with the range of possible outcomes (as in scenario analysis or the underlying decision tree) preserves this context. Behavior of any single realized outcome may vary substantially from the computed expected value, particularly for decisions made only once.

### Strengths

- Produces a single, directly comparable number across alternatives, which is often necessary for capital-allocation and business-case approval processes that require a definitive recommendation.
- Formally incorporates probability rather than relying only on best/worst-case bracketing, giving a more rigorous foundation than scenario analysis alone when reliable probability estimates exist.
- Extends naturally to multi-stage decisions via decision trees, and to information-value questions (EVPI/EVSI) that directly inform how much to invest in reducing uncertainty before committing to Make or Buy.

### Limitations

- Requires credible probability estimates for each outcome state, which are frequently difficult to obtain with confidence, especially for novel or unprecedented situations.
- Risk-neutral by construction, and so does not by itself capture risk aversion or the asymmetric consequences of catastrophic low-probability outcomes.
- Collapsing a distribution to a single average discards information about variance and tail risk that may be decision-relevant, particularly for infrequent, high-stakes make-or-buy commitments.

### Related Topics

- Decision Tree Analysis and Backward Induction
- Scenario Analysis for Correlated Input Variables
- Monte Carlo Simulation for Full-Distribution Risk Assessment
- Expected Value of Perfect and Sample Information (EVPI / EVSI)
- Expected Utility Theory and Risk-Averse Decision Making
- Value at Risk (VaR) and Downside Risk Metrics in Sourcing Decisions