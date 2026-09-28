## Spreadsheet TCO Model Design


### Overview

Spreadsheet TCO Model Design addresses the practical construction of Total Cost of Ownership (TCO) and Make-or-Buy comparison models in spreadsheet software (e.g., Excel, Google Sheets) — the most common tool for this type of analysis in practice due to its accessibility, flexibility, and broad organizational familiarity. This topic translates the conceptual frameworks developed throughout this curriculum — environmental cost terms, shadow pricing, sensitivity ranges, contingent risk costs — into concrete spreadsheet architecture and design practices, while directly addressing the analytical integrity risks (see Ethics and Integrity in Cost Modeling) that poor spreadsheet design can introduce or obscure.

### Core Design Principles

**Separation of Inputs, Calculations, and Outputs**

- A well-structured TCO model separates raw input assumptions (e.g., unit costs, quantities, discount rates, shadow prices) into a dedicated input area, isolates calculation logic in intermediate sheets or sections, and presents final results in a distinct output/summary area — preventing the common anti-pattern of hardcoded values embedded directly within calculation formulas, which makes assumptions difficult to locate, audit, or update.

**Single Source of Truth for Each Input**

- Every input value should exist in exactly one cell, referenced by formula wherever it is used elsewhere in the model, rather than being re-entered or retyped in multiple locations — duplicated inputs create a substantial risk that an update to one instance is not propagated to others, producing an internally inconsistent model without any visible error.

**Explicit Unit and Time-Period Labeling**

- Every input and calculated figure should have unambiguous units (currency, currency per unit, percentage, tons of $CO_2e$) and time period (annual, monthly, total over the analysis horizon) clearly labeled adjacent to the cell — a common source of spreadsheet error is silently mixing figures of different units or time periods within a single calculation.

### Standard Model Architecture

```mermaid
flowchart TD
    A[Input Sheet: Assumptions and Parameters] --> B[Calculation Sheet: Make Alternative]
    A --> C[Calculation Sheet: Buy Alternative]
    B --> D[Aggregation Sheet: Combined TCO Comparison]
    C --> D
    D --> E[Sensitivity Analysis Sheet]
    E --> F[Summary/Output Dashboard]
    A --> G[Documentation Sheet: Assumption Rationale and Sources]
    G -.reference.-> A
```

**Input Sheet**

- Contains every assumption used anywhere in the model: unit costs, quantities, growth rates, discount rates, shadow prices (see Carbon Pricing and Internal Carbon Prices, Externalities and Shadow Pricing), and contingent risk probabilities (see Human Rights and Modern Slavery Compliance for an example of a contingent cost category). Each input cell should be clearly distinguished visually (e.g., through consistent color-coding conventions such as blue font for hardcoded inputs versus black font for calculated formulas) so that a reviewer can immediately distinguish assumptions from derived values.

**Calculation Sheets (per Alternative)**

- Separate calculation logic for each Make-or-Buy alternative being compared, structured in parallel (i.e., using the same row/category structure across both the Make and Buy calculation sheets) to support the symmetric rigor principle discussed in Ethics and Integrity in Cost Modeling and to make side-by-side auditing straightforward.

**Aggregation and Comparison Sheet**

- Pulls final calculated totals from each alternative's calculation sheet into a single comparative view, typically including both nominal totals and per-functional-unit figures (connecting to the functional unit normalization approach discussed in Life Cycle Assessment Integration).

**Sensitivity Analysis Sheet**

- A dedicated area implementing sensitivity analysis across key uncertain inputs (shadow prices, discount rates, adoption timelines), typically using data tables, scenario manager functionality, or parallel scenario columns to show how the comparative conclusion changes across a plausible range of assumption values — directly operationalizing the sensitivity analysis principle recommended throughout this curriculum's environmental and behavioral topics.

**Documentation Sheet**

- An explicit record of the rationale, data source, and confidence level for each material assumption, directly supporting the analytical transparency and explicit assumption documentation practices discussed in Ethics and Integrity in Cost Modeling.

### Time Value of Money and Multi-Year Modeling

For TCO comparisons spanning multiple years, spreadsheet models typically incorporate discounting to express future costs in present-value terms:

$$PV = \sum_{t=0}^{n} \frac{C_t}{(1+r)^t}$$

Where $C_t$ is the net cost in year $t$, $r$ is the discount rate, and $n$ is the analysis horizon in years. Standard spreadsheet functions (e.g., NPV, XNPV for irregular period spacing) implement this calculation, but the discount rate itself is a consequential assumption that should be prominently documented and, given its outsized effect on multi-year comparisons, included in the sensitivity analysis sheet rather than treated as a fixed, undisputed parameter.

### Common Spreadsheet Modeling Pitfalls

**Circular References**

- Unintended circular dependency chains (e.g., a calculation that indirectly references its own output) that spreadsheet software may or may not flag clearly depending on settings — models should be structured to flow logically in one direction (inputs → calculations → outputs) to avoid this class of error entirely.

**Hardcoded Values Within Formulas**

- Embedding a specific number directly within a calculation formula (e.g., `=B4*1.5`) rather than referencing a labeled input cell — makes the assumption invisible to a reviewer scanning the input sheet and creates the same single-source-of-truth risk discussed above if that hardcoded value needs to be updated in multiple formulas.

**Inconsistent Row/Column Structure Across Compared Alternatives**

- When Make and Buy calculation sheets use different category structures, row orders, or levels of granularity, side-by-side comparison and auditing becomes substantially harder, and it becomes easier for a cost category to be inadvertently included in one alternative's calculation but omitted from the other's — directly connecting to the asymmetric rigor integrity risk discussed in Ethics and Integrity in Cost Modeling.

**Insufficient Version Control**

- Spreadsheet models frequently exist as multiple, informally named file copies ("TCO_model_v3_final_FINAL.xlsx") without a clear audit trail of what changed between versions and why — undermining the ability to reconstruct why a conclusion changed between analytical iterations, particularly relevant given the pre-registration and methodology-consistency principles discussed in Ethics and Integrity in Cost Modeling.

**Formula Errors from Inconsistent Cell Reference Types**

- Incorrect use of relative versus absolute cell references (e.g., failing to lock a reference to a shared input cell with `$` notation when copying a formula across multiple rows or columns) is a common source of silent calculation errors that may not produce an obvious error flag, making systematic formula auditing an essential quality control step.

### Auditability and Review Practices

**Formula Auditing Tools**

- Built-in spreadsheet features (trace precedents/dependents, formula view mode) should be used systematically before finalizing a model, tracing key output cells back through their full calculation chain to verify logical correctness — a practical implementation of the independent review principle discussed in Ethics and Integrity in Cost Modeling.

**Cell Protection and Locking**

- Locking calculation and formula cells while leaving only designated input cells editable reduces the risk of accidental formula overwrites during model use or review by stakeholders less familiar with the model's internal structure.

**Peer Review Against a Structured Checklist**

- A standardized review checklist (verifying single-source-of-truth inputs, consistent units, symmetric structure across alternatives, documented assumptions, and functioning sensitivity analysis) provides a systematic quality control step less dependent on an individual reviewer's ad hoc judgment.

### Key Points

- **The separation of inputs from calculations is the single most consequential structural design choice** in a spreadsheet TCO model — nearly every other good practice (auditability, sensitivity analysis, single-source-of-truth integrity, integrity safeguards against motivated reasoning) depends on this separation being cleanly maintained.
- **Parallel structure between Make and Buy calculation sheets is not merely a stylistic preference** — it is a direct, practical implementation of the symmetric rigor principle from Ethics and Integrity in Cost Modeling, and its absence is one of the most common ways asymmetric treatment of alternatives enters a model without any single deliberate decision to introduce bias.
- **Sensitivity analysis should be a structural feature of the model from the outset**, not an afterthought added only if a stakeholder specifically requests it — building the model architecture to support easy variation of key uncertain inputs (shadow prices, discount rates) from the start is substantially easier than retrofitting sensitivity capability into a model originally built around single point-estimate assumptions.
- **Spreadsheet models carry a distinct and well-documented risk of silent errors** (hardcoded values, reference errors, circular dependencies) that do not necessarily produce visible error flags, making systematic auditing practices a necessary complement to, not a redundant duplication of, careful initial construction.
- Version control and documentation practices for spreadsheet models are frequently under-resourced relative to their importance, particularly for models that inform major, difficult-to-reverse Make-or-Buy decisions where the ability to reconstruct exactly what assumptions produced a given conclusion may be needed well after the original analysis was completed.

### Example

An analyst building a spreadsheet TCO model comparing in-house ("Make") document management infrastructure against a cloud vendor ("Buy") alternative structures the model with a dedicated input sheet containing all cost assumptions (hardware costs, energy costs, shadow carbon price, discount rate) color-coded to distinguish inputs from formulas, and builds parallel calculation sheets for the Make and Buy alternatives using an identical category structure (energy, maintenance, labor, environmental cost, contingent risk) so that any category included in one alternative's calculation is visibly present or explicitly marked not applicable in the other. A dedicated sensitivity sheet varies the discount rate and shadow carbon price across low, central, and high scenarios, feeding into a summary dashboard showing how the Make-versus-Buy conclusion holds or changes across the sensitivity range. Before finalizing, a colleague uses formula auditing tools to trace the key output cells back through the full calculation chain, confirming no hardcoded values or inconsistent cell references have been introduced.

### Related Topics

- Net Present Value (NPV) and Discounting Methodology in Multi-Year TCO Models
- Ethics and Integrity in Cost Modeling
- Sensitivity and Scenario Analysis Techniques
- Monte Carlo Simulation for TCO Models
- Version Control Practices for Analytical Spreadsheet Models