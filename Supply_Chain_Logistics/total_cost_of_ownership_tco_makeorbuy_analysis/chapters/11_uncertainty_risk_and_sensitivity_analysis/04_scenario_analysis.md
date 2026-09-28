## Scenario Analysis


### Definition and Purpose

Scenario analysis is a sensitivity technique that evaluates a Total Cost of Ownership (TCO) or make-or-buy model under a small number of internally consistent, jointly-defined sets of input assumptions — scenarios — rather than varying one variable at a time. Each scenario represents a coherent narrative about how the future could unfold (e.g., "high-demand growth with tight labor market," "recession with excess supplier capacity"), and every input variable within that scenario is set to the value consistent with that narrative simultaneously.

This distinguishes scenario analysis from one-at-a-time (OAT) sensitivity techniques such as tornado diagrams or spider diagrams. Where OAT methods isolate the effect of a single variable, scenario analysis is designed specifically to capture **correlation and interaction effects** between variables — the central limitation of OAT analysis. If higher annual demand volume plausibly drives both lower supplier unit price (via volume discounts) and higher freight costs (via more frequent shipments), scenario analysis lets the analyst encode that joint relationship directly, whereas OAT analysis cannot.

### Standard Scenario Structure: Three-Point Framework

The most common implementation defines three scenarios:

1. **Base case (most likely)**: Inputs set to their expected or most probable values.
2. **Optimistic case (best case / upside)**: Inputs set to a jointly favorable combination — e.g., lower input costs, higher demand, favorable exchange rates — reflecting a coherent "everything goes well" narrative.
3. **Pessimistic case (worst case / downside)**: Inputs set to a jointly unfavorable combination reflecting an "everything goes poorly" narrative.

Some organizations extend this to five points (adding "moderately optimistic" and "moderately pessimistic") or to named strategic scenarios that don't fall on a simple best/worst spectrum (see Non-Parametric Scenarios below).

### Worked Example: Make-or-Buy TCO Under Three Scenarios

Extending the make-or-buy component-sourcing model (5-year TCO differential, Buy TCO − Make TCO, in $000s), consider three internally consistent scenarios:

| Input Variable | Pessimistic Case | Base Case | Optimistic Case |
| --- | --- | --- | --- |
| Annual demand volume | 40,000 units | 65,000 units | 90,000 units |
| Supplier unit price | $24.00 (low volume, no discount tier) | $21.00 | $18.50 (volume discount tier) |
| Direct labor rate (in-house) | $42/hr (tight labor market) | $35/hr | $28/hr |
| Freight & logistics cost | $2.30/unit (fuel surcharge active) | $1.70/unit | $1.10/unit |
| Discount rate | 12% | 9% | 6% |
| **Resulting TCO Differential** | **$180K (favors Make)** | **$450K (favors Buy)** | **$710K (favors Buy)** |

Note that the pessimistic scenario deliberately pairs high demand-driven labor tightness with a low-volume-discount assumption is avoided — each column represents a single coherent story, not independently worst-cased inputs. This is the key discipline distinguishing scenario analysis from a naive "set every variable to its worst value" approach, which would produce an artificially extreme and low-probability composite outcome.

### Comparison: Scenario Analysis vs. One-at-a-Time Sensitivity

| Dimension | Scenario Analysis | OAT (e.g., Tornado Diagram) |
| --- | --- | --- |
| Variables changed per run | Multiple, simultaneously | One, holding others at base case |
| Captures correlation/interaction | Yes, by construction | No |
| Output | A small set of discrete outcomes | A ranked swing per variable |
| Best used for | Strategic narratives, board-level risk communication, contingency planning | Identifying which individual inputs deserve further data collection |
| Typical output count | 3–5 scenarios | One bar per input variable |

The two techniques are complementary. In practice, tornado diagrams are often generated first to identify the dominant variables, and scenario analysis is then used to explore how those dominant variables behave together under coherent future states.

### Process for Constructing Scenario Analysis

1. **Identify key uncertain drivers.** Typically informed by prior sensitivity work (e.g., tornado diagram output) so the scenario-defining variables are the ones that actually matter to the decision.
2. **Define the narrative logic for each scenario.** Articulate *why* a set of variables would move together — a supply-chain disruption narrative, a demand-shock narrative, a currency-devaluation narrative, etc. — before assigning numbers.
3. **Assign internally consistent values.** For each scenario, set every input variable to the value implied by that narrative, checking that the combination is plausible (e.g., a scenario should not simultaneously assume record-high demand and a distressed, price-cutting supplier market unless a specific mechanism justifies both).
4. **Run the TCO/make-or-buy model once per scenario.** Each scenario produces one output value (or one full output distribution, if scenario analysis is layered with additional simulation).
5. **Assess decision robustness across scenarios.** Determine whether the make-or-buy recommendation is stable (same choice wins under all scenarios) or contingent (the optimal choice flips depending on which scenario materializes).
6. **Develop contingency triggers.** For contingent decisions, identify observable early indicators (e.g., a demand signal or supplier price index) that would suggest which scenario is unfolding, enabling a pre-planned response.

### Decision Robustness Interpretation

- **Dominant strategy**: If "Buy" produces a lower TCO (or favorable differential) in the pessimistic, base, *and* optimistic scenarios, the decision is robust — the recommendation to buy holds regardless of which future materializes. In the worked example above, Buy is favored in the base and optimistic cases, but Make becomes favorable in the pessimistic case, so the decision is **not** robust across all scenarios and warrants closer attention to which scenario is more likely, or a hybrid/hedging strategy.
- **Contingent strategy**: When the recommended choice differs across scenarios, organizations often adopt a **hedged or phased approach** — for example, a dual-sourcing arrangement that preserves in-house capability at lower volume while buying incremental volume, deferring full commitment until early indicators clarify which scenario is materializing.

### Non-Parametric ("Strategic") Scenarios

Beyond the optimistic/base/pessimistic spectrum, scenario analysis is also used to model qualitatively distinct strategic futures that are not simply "better" or "worse" versions of the base case, such as:

- A **regulatory-shift scenario** (e.g., new tariffs on imported components, changing the make-or-buy calculus independent of demand or cost assumptions).
- A **technology-disruption scenario** (e.g., a new automation technology lowering in-house labor cost structurally).
- A **supplier-consolidation scenario** (e.g., the supplier market contracting to fewer players, altering negotiating leverage and price stability).

These scenarios are constructed the same way — internally consistent sets of assumptions — but are organized around distinct strategic narratives rather than a single best/worst axis.

### Scenario Analysis Process Flow

```mermaid
flowchart TD
    A["Identify key uncertain
    cost/demand drivers"] --> B["Define narrative logic
    for each scenario"]
    B --> C["Assign internally
    consistent input values
    per scenario"]
    C --> D["Run TCO / make-or-buy
    model per scenario"]
    D --> E{"Is recommended
    choice stable across
    all scenarios?"}
    E -->|Yes| F["Robust decision:
    proceed with recommendation"]
    E -->|No| G["Contingent decision:
    define early-warning
    indicators"]
    G --> H["Consider hedged or
    phased sourcing strategy"]
```

### Strengths

- Captures correlation and interaction effects between variables that OAT techniques such as tornado diagrams structurally cannot.
- Communicates uncertainty in narrative terms that are intuitive for executive and board-level decision-makers, who often reason more naturally in terms of "what if the market turns" than in terms of statistical distributions.
- Directly supports contingency planning by framing decisions in terms of discrete, monitorable future states.

### Limitations

- **Scenario selection bias**: The analysis is only as good as the scenarios chosen; a narrow or unimaginative set of scenarios can miss the actual range of outcomes. [Inference] Structured techniques such as Delphi expert elicitation or historical stress-testing are often used to broaden scenario coverage, though this is a supplementary practice rather than an intrinsic part of the scenario analysis method itself.
- **No probability weighting by default**: Standard scenario analysis produces discrete outcomes without assigned likelihoods, so it does not by itself yield an expected value; it must be paired with subjective probability weighting or decision-tree analysis if a single expected-value figure is required.
- **Coarse resolution**: With only three to five scenarios, the technique does not characterize the full continuous distribution of possible outcomes the way Monte Carlo simulation does; it trades granularity for narrative clarity and interpretability.
- **Combinatorial subjectivity**: Deciding which variables move together and by how much in each scenario is a judgment call, and different analysts may construct materially different scenarios from the same underlying uncertainty.

### Relationship to Other Techniques

- **Tornado diagrams**: Typically precede scenario analysis to identify which variables are worth including in the scenario narratives.
- **Monte Carlo simulation**: Can be used to generate a full probability distribution of outcomes; scenario analysis can be viewed as a simplified, discrete approximation of the same underlying uncertainty, or scenarios can be used to define correlated input distributions feeding a simulation.
- **Decision tree analysis**: Extends scenario analysis by assigning explicit probabilities to each scenario (or to sequential decision branches), enabling calculation of an expected value across scenarios rather than just presenting the range.
- **Break-even (switching value) analysis**: Often applied after scenario analysis, on the specific variable(s) most responsible for a contingent (non-robust) decision, to find the precise threshold at which the recommendation flips.

### Related Topics

- Tornado Diagrams and One-at-a-Time Sensitivity Ranking
- Monte Carlo Simulation for TCO Modeling
- Decision Tree Analysis and Expected Value Under Uncertainty
- Break-Even and Switching Value Analysis
- Real Options Analysis in Sourcing Strategy
- Delphi Method and Structured Expert Elicitation for Scenario Construction