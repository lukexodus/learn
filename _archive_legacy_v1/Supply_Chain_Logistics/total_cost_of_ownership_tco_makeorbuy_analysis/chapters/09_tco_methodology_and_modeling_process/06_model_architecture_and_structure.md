## Model Architecture and Structure


### Definition and Purpose

Model architecture refers to the structural design of a Total Cost of Ownership (TCO) model: how inputs, calculation logic, time periods, and outputs are organized so the model is auditable, maintainable, and extensible. While the cost element list (a related but distinct artifact, defined as the taxonomy of cost categories in scope) determines *what* is measured, model architecture determines *how* those measurements are computed, related to one another, and presented. Poor architecture is a leading cause of TCO model failure even when the underlying cost data is accurate — errors of formula design, circular references, and untraceable assumptions undermine decision-maker trust regardless of data quality.

### Core Architectural Layers

A well-structured TCO model is typically organized into distinct layers, each with a single responsibility. This separation of concerns mirrors standard practice in financial modeling generally.

| Layer | Function | Contents |
| --- | --- | --- |
| Inputs/Assumptions | Holds all editable raw data | Unit costs, quantities, growth rates, discount rate, time horizon |
| Calculation Engine | Transforms inputs into intermediate results | Formulas, allocation logic, escalation formulas |
| Time Structure | Sequences costs across the horizon | Period-by-period cash flow schedule |
| Aggregation/Rollup | Summarizes calculated costs | Subtotals by category, phase, or alternative |
| Output/Reporting | Presents results for decision-making | Summary tables, comparison charts, sensitivity tables |

**Key Points**

- Inputs should never be hardcoded inside calculation formulas; every assumption should live in a single, clearly labeled input layer so it can be changed once and propagate everywhere.
- Calculation logic should be separated from presentation — the same underlying calculation engine should be able to feed multiple report views.
- A one-way data flow (inputs → calculations → outputs) prevents circular logic and makes the model easier to audit and debug.

### The Three Common Architectural Patterns

#### 1. Flat/Spreadsheet-Style Architecture

All cost elements are listed as rows, time periods as columns, with each cell computed independently or via simple row/column formulas. This is the most common pattern for small-to-medium TCO models built in spreadsheet tools.

- **Strengths**: transparent, easy to build, easy for non-technical stakeholders to inspect
- **Weaknesses**: scales poorly beyond a few dozen cost elements; formula duplication across columns increases error risk; difficult to model interdependencies between cost elements

#### 2. Modular/Layered Architecture

Cost elements are grouped into modules (e.g., a labor cost module, an equipment cost module, a facilities module), each with its own internal logic, feeding into a master consolidation layer.

- **Strengths**: supports parallel development by multiple analysts; easier to test and validate individual modules; supports reuse across projects
- **Weaknesses**: requires more upfront design discipline; inter-module dependencies must be explicitly managed

#### 3. Object/Entity-Based Architecture

Used in more sophisticated or software-based TCO tools, where each cost-bearing entity (an asset, a contract, an employee) is modeled as a discrete object with its own attributes and lifecycle, and costs are computed by iterating over the population of entities.

- **Strengths**: scales to large populations (e.g., TCO across a fleet of thousands of assets); supports heterogeneity (different assets with different acquisition dates, usage profiles); natural fit for database-backed or programmatic implementations (e.g., Python/R models, dedicated TCO software)
- **Weaknesses**: higher build complexity; less transparent to non-technical reviewers without a dedicated reporting layer

**Example**

A fleet TCO model comparing owning versus leasing 200 delivery vehicles is a natural fit for object-based architecture: each vehicle is an entity with its own purchase date, mileage profile, and maintenance schedule, and the model aggregates entity-level costs into a fleet-level total. A single-asset TCO model comparing two specific machine quotes is better suited to a flat spreadsheet architecture, since there is no population to iterate over.

### Time Structure Design

Almost all TCO models require a multi-period time structure. Key architectural decisions include:

- **Period granularity**: annual, quarterly, or monthly — chosen based on the volatility of underlying costs and the decision's sensitivity to timing
- **Escalation handling**: whether cost elements grow at a flat inflation rate, a category-specific rate (e.g., energy costs escalating faster than labor), or a custom schedule
- **Discounting**: whether the model reports nominal totals, or converts future costs to present value using a discount rate, expressed as:

$$PV = \sum_{t=0}^{n} \frac{C_t}{(1+r)^t}$$

where $C_t$ is the net cost in period $t$, $r$ is the discount rate, and $n$ is the time horizon. [Inference] Whether to discount at all is itself a modeling decision that depends on the decision context; for short horizons or when comparing alternatives with near-identical cash flow timing, some practitioners use undiscounted nominal TCO for simplicity, while capital-intensive, long-horizon comparisons typically warrant discounting — the appropriate choice should be confirmed against organizational finance policy rather than assumed.

### Structural Diagram

```mermaid
flowchart TD
    subgraph Inputs["Input / Assumptions Layer"]
        I1[Unit Costs]
        I2[Quantities/Volumes]
        I3[Escalation Rates]
        I4[Discount Rate]
        I5[Time Horizon]
    end

    subgraph Calc["Calculation Engine"]
        C1[Period-by-Period Cost Buildup]
        C2[Allocation Logic]
        C3[Escalation Application]
    end

    subgraph Time["Time Structure"]
        T1[Year 1]
        T2[Year 2]
        T3["Year n..."]
    end

    subgraph Rollup["Aggregation Layer"]
        R1[Subtotal by Cost Category]
        R2[Subtotal by Alternative]
        R3[Grand Total TCO]
    end

    subgraph Output["Output / Reporting Layer"]
        O1[Summary Comparison Table]
        O2[Sensitivity Tables]
        O3[Charts]
    end

    Inputs --> Calc
    Calc --> Time
    Time --> Rollup
    Rollup --> Output
```

### Handling Multiple Alternatives (Make-or-Buy Structure)

When the TCO model supports a make-or-buy comparison, the architecture must maintain **parallel structure** across alternatives — each alternative (make, buy, or multiple vendor options) should use an identical cost element schema and calculation logic, differing only in input values. This is typically achieved by:

- Using a single template structure replicated per alternative (rather than bespoke logic per alternative), or
- Adding an "alternative" dimension to an object-based model so each entity can be tagged with its scenario

Architectures that use different formula logic per alternative are harder to audit and more prone to asymmetric treatment of cost elements (e.g., including overhead for one alternative but not the other), which biases the comparison.

### Version Control, Auditability, and Traceability

Architectural robustness includes non-calculation concerns:

- **Assumption documentation**: every input should be traceable to a source (quote, historical actual, benchmark, expert estimate) and dated
- **Change tracking**: significant model revisions should be versioned so historical decisions can be reconstructed
- **Formula transparency**: avoiding "black box" nested formulas in favor of intermediate, labeled calculation steps that a reviewer can trace line by line
- **Unit consistency checks**: ensuring all cost elements are expressed in a consistent currency, unit basis (e.g., per-unit vs. per-period), and time basis before aggregation

### Illustrative Architecture Diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">TCO Model Layered Architecture (svg_diagram)</text>
<rect x="30" y="50" width="150" height="60" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="105" y="85" font-size="12" text-anchor="middle" fill="#1e3a8a">Inputs / Assumptions</text>
<rect x="220" y="50" width="150" height="60" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="295" y="85" font-size="12" text-anchor="middle" fill="#14532d">Calculation Engine</text>
<rect x="410" y="50" width="120" height="60" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="470" y="85" font-size="12" text-anchor="middle" fill="#78350f">Time Structure</text>
<rect x="570" y="50" width="100" height="60" rx="6" fill="#fce7f3" stroke="#db2777" />
<text x="620" y="85" font-size="12" text-anchor="middle" fill="#831843">Aggregation</text>
<rect x="250" y="180" width="200" height="60" rx="6" fill="#ede9fe" stroke="#7c3aed" />
<text x="350" y="215" font-size="12" text-anchor="middle" fill="#4c1d95">Output / Reporting Layer</text>
<line x1="180" y1="80" x2="220" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="370" y1="80" x2="410" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="530" y1="80" x2="570" y2="80" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="620" y1="110" x2="400" y2="180" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
</svg>

### Common Architectural Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Hardcoded values inside formulas | Assumptions become untraceable and error-prone to update |
| Asymmetric logic across alternatives | Biased make-or-buy comparison |
| No separation between calculation and presentation | Reports become fragile and hard to reformat |
| Missing unit/currency normalization | Silent aggregation errors (e.g., summing monthly and annual figures) |
| Overly granular object-based design for a simple comparison | Unnecessary complexity and build time relative to decision value |

**Related Topics**

- Building the Cost Element List
- Cost Estimation Techniques
- Time Value of Money and Discounting in TCO Models
- Sensitivity Analysis and Scenario Modeling
- Make-or-Buy Decision Matrix Construction
- Model Validation and Quality Assurance Techniques
- Tool Selection for TCO Modeling (spreadsheet vs. dedicated software vs. programmatic models)