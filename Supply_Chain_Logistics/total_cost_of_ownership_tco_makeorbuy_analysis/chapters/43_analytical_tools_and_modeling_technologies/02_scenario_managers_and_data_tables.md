## Scenario Managers and Data Tables


### Overview

Scenario Managers and Data Tables address the specific spreadsheet features used to implement sensitivity and scenario analysis within a Total Cost of Ownership (TCO) or Make-or-Buy model — the concrete mechanical tools that operationalize the sensitivity analysis principle recommended throughout this curriculum's treatment of uncertain inputs such as shadow prices, discount rates, and adoption timelines. Where Spreadsheet TCO Model Design addresses overall model architecture, this topic focuses specifically on the dedicated sensitivity-analysis sheet component of that architecture.

### Core Concepts

**Sensitivity Analysis**

The systematic examination of how a model's output changes in response to variation in one or more input assumptions, used to identify which assumptions most materially affect the conclusion and to communicate the range of plausible outcomes rather than a single point estimate.

**Scenario Analysis**

A related but distinct technique that varies multiple inputs simultaneously in coordinated combinations representing a coherent overall situation (e.g., a "high-cost scenario" combining a higher discount rate, higher shadow carbon price, and slower adoption timeline together), rather than varying inputs one at a time — scenario analysis captures the effect of correlated assumption changes that pure one-at-a-time sensitivity analysis can miss.

**One-Way vs. Two-Way Sensitivity**

- **One-way sensitivity**: varying a single input while holding all others constant, showing the isolated effect of that one assumption on the model's output.
- **Two-way sensitivity**: simultaneously varying two inputs across their respective ranges, producing a grid or matrix of output values showing how the two inputs interact to affect the result — useful when two assumptions are believed to interact rather than affect the output independently.

### Spreadsheet Data Table Feature

**Mechanism**

- The Data Table feature (available in Excel and similar spreadsheet applications) allows an analyst to specify a range of values for one or two input cells and automatically recalculate a designated output formula for each combination, without manually re-entering each input value and recording the resulting output — the spreadsheet's built-in calculation engine performs the substitution and recalculation automatically.

**One-Variable Data Table Structure**

- A column (or row) of candidate input values is placed adjacent to a formula reference cell; the spreadsheet substitutes each candidate value into the specified input cell in turn and records the resulting output for each, producing a simple table showing output as a function of the single varied input.

**Two-Variable Data Table Structure**

- One set of candidate values is placed along a row and a second set along a column, with the formula reference cell placed at the intersection corner; the spreadsheet computes the output for every combination of the row and column values, producing a matrix — commonly used, for example, to show how TCO comparison outcomes vary jointly across a range of discount rates (rows) and shadow carbon prices (columns).

### Scenario Manager Feature

**Mechanism**

- The Scenario Manager feature allows an analyst to define and save multiple named sets of input values (e.g., "Optimistic," "Central," "Pessimistic," or more specifically named scenarios such as "High Carbon Price / Fast Adoption") and switch between them to see the corresponding model outputs, without manually re-entering each input value set — differing from a Data Table in that it varies multiple, potentially unrelated inputs together as a coordinated bundle representing a coherent overall situation, rather than isolating the effect of one or two specific variables.

**Scenario Summary Reports**

- Most implementations can generate a summary report showing the key output values across all defined scenarios side by side, directly supporting the visualization and communication practices discussed in Communicating TCO Results Persuasively.

### Structural Flow for Implementing Sensitivity Analysis

```mermaid
flowchart TD
    A[Identify Key Uncertain Inputs] --> B{Analysis Type Needed}
    B -->|Single Input Isolated Effect| C[One-Variable Data Table]
    B -->|Two Inputs Interacting| D[Two-Variable Data Table]
    B -->|Multiple Inputs as Coherent Scenario| E[Scenario Manager]
    C --> F[Identify Range of Plausible Values]
    D --> F
    E --> G[Define Named Scenario Input Bundles]
    F --> H[Generate Output Table/Matrix]
    G --> I[Generate Scenario Summary Report]
    H --> J[Interpret and Visualize Results]
    I --> J
    J --> K[Feed into Persuasive Communication per Communicating TCO Results Persuasively]
```

### Choosing Between Techniques

- **One-way sensitivity (single-variable data table)** is most appropriate for identifying which individual assumptions the model's conclusion is most sensitive to — often used as a preliminary diagnostic step to prioritize which uncertain inputs warrant more detailed scenario development, since not every uncertain input has an equally material effect on the final conclusion.
- **Two-way sensitivity (two-variable data table)** is appropriate when two specific inputs are believed to interact in a way that a one-at-a-time analysis would miss — for example, examining how the combination of discount rate and analysis time horizon jointly affects a multi-year Make-or-Buy comparison, since their effects are not necessarily additive or independent.
- **Scenario Manager** is most appropriate for presenting a small number of coherent, named overall situations to decision-makers (e.g., "Best Case," "Base Case," "Worst Case," or more specifically named regulatory or market scenarios), since it more naturally supports the storytelling and narrative structuring techniques discussed in Storytelling with Cost Data than a large sensitivity table would.

### Common Pitfalls

**Confusing Sensitivity Range with Confidence Interval**

- A sensitivity analysis range (e.g., "TCO ranges from X to Y across the tested scenarios") is not the same as a statistically derived confidence interval — the range only reflects the specific input values chosen for testing, and a sensitivity table should not be presented as though it conveys formal statistical confidence unless the underlying input distributions and methodology genuinely support that interpretation.

**Testing an Unrealistically Narrow Range**

- If the range of values tested for a key uncertain input does not genuinely span the full plausible range of that input (connecting to the overconfidence bias discussed in Cognitive Biases in Cost and Sourcing Decisions), the resulting sensitivity table will understate the model's true uncertainty even though it superficially appears to represent a thorough sensitivity analysis.

**Treating One-at-a-Time Sensitivity as Sufficient When Inputs Are Correlated**

- If two or more uncertain inputs are likely to move together in practice (e.g., a broader economic downturn might simultaneously affect discount rates, adoption timelines, and vendor pricing), a series of independent one-way sensitivity tables can miss the compounded effect of correlated movement that a coordinated scenario would capture — this is precisely the distinction that motivates using Scenario Manager-style coordinated scenarios in addition to, not instead of, one-at-a-time data tables.

**Performance and File Size Issues with Large Data Tables**

- Two-variable data tables with many rows and columns, or data tables referencing complex, computation-heavy formulas, can significantly slow spreadsheet recalculation performance — a practical, non-conceptual consideration that can affect model usability, particularly in larger organizational models with many interconnected calculation sheets.

### Key Points

- **Data Tables and Scenario Manager serve complementary, not interchangeable, purposes** — Data Tables are best suited to isolating and displaying the effect of one or two specific variables across a systematic range, while Scenario Manager is best suited to presenting a small number of coherent, named overall situations combining multiple inputs simultaneously; a thorough sensitivity analysis typically uses both techniques for different purposes within the same model.
- **The credibility of a sensitivity analysis depends entirely on the plausibility of the range tested**, connecting directly to the overconfidence bias risk discussed in Cognitive Biases in Cost and Sourcing Decisions — a technically well-constructed data table built around an unrealistically narrow input range provides a false sense of rigor without actually capturing the genuine uncertainty in the underlying assumptions.
- **One-way sensitivity analysis is useful for prioritization but can understate risk when uncertain inputs are correlated** — a comprehensive sensitivity approach should include coordinated scenarios (via Scenario Manager or equivalent) specifically to capture compounded effects that independent one-at-a-time analysis would miss.
- Sensitivity and scenario outputs should be clearly labeled as reflecting the specific tested range or named scenario assumptions, not presented in a way that implies unwarranted statistical precision — this distinction directly supports the analytical integrity and transparency principles discussed in Ethics and Integrity in Cost Modeling.
- The choice of which inputs to subject to sensitivity or scenario analysis should itself be a deliberate, documented decision reflecting genuine assessment of which assumptions carry the greatest uncertainty and the greatest influence over the model's conclusion — sensitivity analysis applied only to a convenient subset of inputs, while leaving equally uncertain but inconvenient assumptions untested, risks the selective-scope integrity failure discussed in Ethics and Integrity in Cost Modeling.

### Example

An analyst building a TCO comparison between in-house ("Make") and cloud-hosted ("Buy") document management infrastructure first uses a series of one-variable data tables to test the individual sensitivity of the comparison to the discount rate, the shadow carbon price, and the assumed cloud vendor adoption timeline, identifying that the shadow carbon price and discount rate have the largest individual effect on the conclusion while the adoption timeline has a comparatively modest effect. Recognizing that discount rate and shadow carbon price assumptions might plausibly move together under certain macroeconomic and regulatory conditions, the analyst then constructs a two-variable data table jointly varying both, and separately defines three named scenarios using Scenario Manager — "Base Case," "Accelerated Regulation" (higher carbon price, faster adoption), and "Economic Slowdown" (higher discount rate, slower adoption) — generating a scenario summary report that presents the TCO comparison outcome under each coherent named scenario for inclusion in the executive presentation, consistent with the audience-calibrated communication approach discussed in Communicating TCO Results Persuasively.

### Related Topics

- One-Way vs. Two-Way Sensitivity Analysis Methodology
- Monte Carlo Simulation for TCO Models
- Spreadsheet TCO Model Design
- Communicating TCO Results Persuasively
- Ethics and Integrity in Cost Modeling