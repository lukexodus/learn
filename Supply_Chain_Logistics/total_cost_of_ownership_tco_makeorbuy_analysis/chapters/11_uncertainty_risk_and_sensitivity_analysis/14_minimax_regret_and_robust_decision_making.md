## Minimax Regret and Robust Decision Making


### Overview

Minimax regret and robust decision-making methods provide a framework for choosing between Make-or-Buy alternatives when probabilities of future states of the world cannot be reliably estimated — a condition known in decision theory as **decision-making under uncertainty**, as distinct from **decision-making under risk**, where probabilities are known or estimable (the domain of Expected Monetary Value and Monte Carlo methods). When TCO models face genuine uncertainty about future states (e.g., an entirely novel technology's adoption trajectory, an unprecedented regulatory regime, or a vendor market with no historical precedent), probability-weighted methods lose reliability, and criteria that do not depend on probability estimates become more appropriate.

### Decision-Making Under Uncertainty: Foundational Framework

All classical criteria in this family operate on a **payoff matrix** (or cost matrix, in TCO contexts) structured as:

| Decision Alternative | State 1 | State 2 | ... | State $n$ |
| --- | --- | --- | --- | --- |
| Alternative A (e.g., Make) | $C_{A1}$ | $C_{A2}$ | ... | $C_{An}$ |
| Alternative B (e.g., Buy) | $C_{B1}$ | $C_{B2}$ | ... | $C_{Bn}$ |

Where $C_{ij}$ represents the cost outcome of alternative $i$ under state of the world $j$, and critically, **no probability distribution is assumed over the states** — this is what distinguishes this family of criteria from EMV-based approaches.

---

### Classical Decision Criteria

#### 1. Maximin (Wald Criterion) — Pessimistic

Selects the alternative that minimizes the worst-case cost (or maximizes the worst-case payoff, in profit-framed problems):

$$\text{Choose } i^* = \arg\min_i \left[ \max_j C_{ij} \right]$$

This is the most conservative criterion — it optimizes against the worst state for each alternative, effectively assuming an adversarial environment.

#### 2. Maximax — Optimistic

Selects the alternative offering the best possible best-case outcome:

$$\text{Choose } i^* = \arg\min_i \left[ \min_j C_{ij} \right]$$

Rarely used alone in TCO/make-or-buy contexts given its disregard for downside risk, but useful as a bounding reference point.

#### 3. Laplace (Principle of Insufficient Reason)

When no information favors any state over another, assumes equal probability across all states and selects the alternative with the lowest average cost:

$$\text{Choose } i^* = \arg\min_i \left[ \frac{1}{n}\sum_{j=1}^{n} C_{ij} \right]$$

#### 4. Hurwicz Criterion — Weighted Optimism-Pessimism

Introduces a coefficient of optimism $\alpha$ (where $0 \le \alpha \le 1$) to blend the best-case and worst-case outcomes for each alternative:

$$H_i = \alpha \left(\min_j C_{ij}\right) + (1-\alpha)\left(\max_j C_{ij}\right)$$



$$\text{Choose } i^* = \arg\min_i H_i$$

An $\alpha$ of 0 reduces to Maximin (fully pessimistic); an $\alpha$ of 1 reduces to Maximax (fully optimistic). The decision-maker's risk tolerance is encoded directly in the choice of $\alpha$.

#### 5. Minimax Regret (Savage Criterion)

The focus of this topic. Rather than evaluating absolute outcomes, minimax regret evaluates **opportunity loss** — how much worse each alternative performs relative to the best alternative *available in that same state of the world*.

---

### Minimax Regret: Detailed Methodology

#### Step 1: Construct the Regret Matrix

For each state of the world $j$, identify the best (lowest-cost) outcome across all alternatives:

$$C_j^{*} = \min_i C_{ij}$$

Then compute the regret for each alternative-state combination:

$$R_{ij} = C_{ij} - C_j^{*}$$

Regret is always non-negative by construction, and the best alternative in each state has zero regret in that column.

#### Step 2: Identify Maximum Regret per Alternative

For each alternative, find its worst-case regret across all states:

$$MR_i = \max_j R_{ij}$$

#### Step 3: Select the Minimax Regret Alternative

Choose the alternative that minimizes this maximum regret:

$$\text{Choose } i^* = \arg\min_i MR_i$$

```mermaid
flowchart TD
    A[Build Payoff/Cost Matrix: Alternatives x States] --> B[For Each State, Find Best Outcome]
    B --> C[Compute Regret: Actual Cost - Best Cost in That State]
    C --> D[Build Regret Matrix]
    D --> E[For Each Alternative, Find Maximum Regret Across States]
    E --> F[Select Alternative with Minimum of the Maximum Regrets]
    F --> G[Minimax Regret Decision]
```

---

### Worked Example: Make-or-Buy Under Deep Uncertainty

**Context:** A firm is deciding between three sourcing strategies for a critical component, facing genuine uncertainty about future demand volume (a state variable with no reliable probability estimate due to a novel market).

**Cost Matrix (5-year TCO, $000s):**

| Alternative | Low Demand | Medium Demand | High Demand |
| --- | --- | --- | --- |
| A: Full Make (build capacity) | $4,200 | $4,500 | $4,800 |
| B: Full Buy (vendor contract) | $3,800 | $4,600 | $6,200 |
| C: Hybrid (partial make, flex buy) | $4,000 | $4,300 | $5,100 |

**Step 1 — Best outcome per state (column minimum):**

- Low Demand: $3,800 (Alternative B)
- Medium Demand: $4,300 (Alternative C)
- High Demand: $4,800 (Alternative A)

**Step 2 — Regret matrix:**

| Alternative | Low Demand Regret | Medium Demand Regret | High Demand Regret | Max Regret |
| --- | --- | --- | --- | --- |
| A: Full Make | $400 | $200 | $0 | **$400** |
| B: Full Buy | $0 | $300 | $1,400 | **$1,400** |
| C: Hybrid | $200 | $0 | $300 | **$300** |

**Step 3 — Minimax regret selection:** Alternative C (Hybrid), with a maximum regret of $300,000, is the minimax regret choice — it never leaves the decision-maker more than $300,000 worse off than the best achievable outcome in any demand scenario, whereas Full Buy exposes the firm to a potential $1.4M regret if high demand materializes.

**Comparative note:** Under a pure Maximin criterion, Alternative A (Full Make, worst-case $4,800) would be selected over Alternative C (worst-case $5,100) — illustrating that Maximin and Minimax Regret can produce different recommendations, since Maximin ignores how much better alternatives perform in non-worst-case states.

---

### Robust Decision Making: Extensions Beyond Classical Regret

**Robust Decision Making (RDM)** is a broader analytical framework, developed extensively in policy and infrastructure planning contexts, that generalizes the minimax regret logic to large, computationally-generated ensembles of future scenarios rather than a small, hand-constructed state matrix.

#### Core RDM Process

```mermaid
flowchart TD
    A[Define Decision Alternatives: Make, Buy, Hybrid] --> B[Generate Large Ensemble of Plausible Futures]
    B --> C[Simulate Each Alternative Across Entire Ensemble]
    C --> D[Identify Vulnerabilities: Scenarios Where Each Alternative Performs Poorly]
    D --> E[Characterize Conditions Driving Poor Performance]
    E --> F[Identify Robust Alternative: Performs Acceptably Across Widest Scenario Range]
    F --> G{Robust Alternative Identified?}
    G -->|No| H[Redesign Alternatives to Hedge Against Vulnerabilities]
    H --> C
    G -->|Yes| I[Adopt Robust Strategy, Monitor Triggers for Adaptive Revision]
```

#### Key Distinctions from Minimax Regret

| Aspect | Minimax Regret | Robust Decision Making |
| --- | --- | --- |
| Scenario generation | Small, discrete, hand-selected states | Large ensembles (often thousands), computationally generated |
| Optimization goal | Minimize worst-case opportunity loss | Maximize performance robustness across scenario range (satisficing, not optimizing) |
| Typical tooling | Manual matrix construction | Simulation models, exploratory modeling software |
| Adaptivity | Static, one-time decision | Often paired with adaptive pathways / trigger-based strategy revision |

#### Satisficing Robustness Metrics

RDM commonly uses **robustness metrics** rather than strict minimax logic, such as:

- **Regret-based robustness**: minimize the 90th-percentile regret across the scenario ensemble (a probabilistic relaxation of strict minimax)
- **Domain-based robustness**: maximize the proportion of scenarios in which an alternative meets an acceptability threshold (e.g., TCO stays within budget)

$$\text{Robustness}(i) = \frac{|\{j : C_{ij} \le \text{Threshold}\}|}{n}$$



---

### When to Apply Minimax Regret vs. Probability-Based Methods

**Key Points**

- Minimax regret and related robust criteria are appropriate specifically when probability estimation over future states is not credible — not merely when probabilities are *difficult* to estimate, since rough probability estimates combined with Expected Monetary Value are often still preferable to discarding probability information entirely.
- Common trigger conditions for applying minimax regret in make-or-buy analysis: entry into genuinely novel markets/technologies, decisions with very long time horizons where historical base rates lose relevance, or situations involving deep structural uncertainty (e.g., unprecedented regulatory regimes).
- Minimax regret is particularly well-suited to make-or-buy decisions because the "regret" framing directly captures the practical business concern of the approach — the fear of selecting "Buy" only to discover "Make" would have been far cheaper (or vice versa), which is a naturally regret-oriented way stakeholders already conceptualize the decision.
- A key limitation: minimax regret can be sensitive to which alternatives and states are included in the matrix — adding an implausible extra alternative can shift the "best in state" reference point and change which existing alternative is selected, a property known as violation of the independence of irrelevant alternatives. [Inference — this is a recognized theoretical property of regret-based criteria in decision theory, though its practical materiality depends on how the specific matrix is constructed.]

### Common Pitfalls

- **Applying minimax regret when reasonable probability estimates exist** — discarding usable probability information in favor of a criterion designed for genuine ignorance is generally suboptimal when EMV or Monte Carlo methods remain feasible.
- **Constructing an unrepresentative state set** — since regret is defined relative to the best available alternative in each state, omitting a plausible state (or including an implausible one) can materially distort the minimax regret outcome.
- **Conflating Maximin and Minimax Regret** — the two criteria answer different questions (worst absolute outcome vs. worst relative opportunity loss) and frequently select different alternatives, as shown in the worked example.
- **Treating the minimax regret selection as probability-free of all judgment** — the construction of the cost matrix itself (which states, which alternatives, what cost estimates) still embeds significant analyst judgment, even though no probabilities are assigned to states.
- **Static ensemble in RDM applications** — failing to periodically regenerate the scenario ensemble as genuinely new information emerges, treating a one-time robustness analysis as permanently valid.

---

**Related Topics**

- Decision Tree Analysis Under Uncertainty
- Scenario Planning (Best/Base/Worst Case TCO Modeling)
- Stress Testing and Worst-Case Analysis
- Monte Carlo Simulation for TCO Cost Distributions
- Real Options Analysis for Make-or-Buy Flexibility Valuation
- Expected Monetary Value (EMV) Analysis
- Adaptive Pathways and Trigger-Based Strategy Revision
- Multi-Criteria Decision Analysis (MCDA) for Sourcing Decisions