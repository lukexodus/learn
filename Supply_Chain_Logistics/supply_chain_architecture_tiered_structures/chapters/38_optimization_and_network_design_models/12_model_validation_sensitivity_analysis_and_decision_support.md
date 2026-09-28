## Model Validation, Sensitivity Analysis, and Decision Support


### Overview

Model validation, sensitivity analysis, and decision support form the discipline that determines whether an optimization model's output can actually be trusted and acted upon, distinct from the mathematical correctness of the optimization method itself. A model can be solved to proven mathematical optimality (or a tightly bounded heuristic solution) and still produce a recommendation that is practically wrong, because its input data was flawed, its structural assumptions did not match reality, or its single-point result masked substantial uncertainty that decision-makers were never shown. This discipline exists to close that gap between mathematical correctness and decision-worthiness.

### Model Validation

**Why Mathematical Optimality Does Not Imply Practical Correctness**

An optimization model finds the best solution given its inputs and structure, but provides no inherent signal about whether those inputs and structure are themselves correct. A network design MILP fed with systematically underestimated transportation costs will produce a mathematically optimal, but practically wrong, network recommendation, and the optimization process itself gives no warning that this has occurred. Validation is the separate, deliberate discipline of checking whether the model's inputs, structure, and outputs are trustworthy.

**Face Validity**

The most basic validation check: does the model's structure and output make intuitive sense to people with genuine domain knowledge of the actual operation being modeled. A network design recommendation that no experienced logistics professional can explain or find plausible warrants investigation before being accepted, even if the underlying mathematics is correct given the inputs provided.

**Historical Backtesting**

Where historical data is available, a model can be validated by testing whether it would have recommended a similar network or plan to what a comparable well-run operation actually implemented under similar historical conditions, or by checking whether the model's demand, cost, or capacity assumptions match observed historical values reasonably well.

**Structural Validation**

Checking that the model's mathematical structure correctly represents the real decision problem: are all genuinely binding constraints actually included (a common failure: omitting a real capacity or regulatory constraint, causing the model to recommend an infeasible solution in practice), are cost relationships correctly represented as linear when the underlying reality has meaningful nonlinearity (e.g., volume discounts, diseconomies of scale at very high utilization), and does the objective function actually capture what the organization cares about (a model that optimizes cost alone when the organization also genuinely values service and resilience is structurally incomplete, even if mathematically well-posed).

**Key Points**

- Validation should occur throughout model development, not only as a final check before presenting results; discovering a structural flaw after a model has already been used to support a major capital decision is a substantially more costly failure mode than catching it during development
- Domain expert review (face validity checking) and quantitative historical backtesting are complementary, not substitute, validation approaches: a model can pass a backtest against historical data while still failing a face validity check if the underlying historical period does not represent conditions relevant to the forward-looking decision being supported, and vice versa

### Sensitivity Analysis

**Purpose**

Sensitivity analysis systematically examines how the optimization model's recommended solution and objective value change as key input assumptions vary, revealing which inputs the recommendation is robust to and which inputs it is fragile to, information a single-point optimal solution does not communicate on its own.

**One-Way (Univariate) Sensitivity Analysis**

Varies a single input parameter (e.g., demand growth rate, fuel cost, a specific facility's fixed cost) across a plausible range while holding all other inputs constant, observing how the objective value and recommended solution change.

$$\frac{\partial Z^*}{\partial \theta} \approx \frac{Z^*(\theta + \Delta\theta) - Z^*(\theta)}{\Delta\theta}$$

where $Z^*$ is the optimal objective value and $\theta$ is the parameter being varied.

**Shadow Prices and Dual Values**

For linear programs (and, with some added interpretive care, the linear relaxation of mixed-integer programs), the shadow price (dual value) of a binding constraint quantifies the marginal improvement in the objective that would result from relaxing that constraint by one unit, for instance, the shadow price of a capacity constraint at a specific facility indicates exactly how much total cost would decrease per additional unit of capacity added there, directly informing which capacity constraints are the highest-priority candidates for relaxation or investment.

**Multi-Way (Scenario-Based) Sensitivity Analysis**

Varies multiple parameters simultaneously in defined, coherent combinations ("scenarios") rather than one at a time, since real-world uncertainty frequently involves correlated changes across multiple parameters (a recession scenario affects demand, cost, and capacity utilization simultaneously, not independently), and one-way sensitivity analysis alone can miss important interaction effects between parameters.

**Tornado Diagrams**

A common visualization technique ranking input parameters by the magnitude of their impact on the objective value when varied across their plausible range, visually communicating which handful of assumptions matter most to the decision and therefore warrant the most scrutiny and refinement effort, versus which assumptions have comparatively little influence on the recommended decision.

**Key Points**

- Shadow prices are only strictly valid within the "right-hand-side range" over which the current optimal basis remains unchanged; for larger parameter changes beyond this range, the shadow price no longer accurately predicts the objective change and the model should be re-solved rather than relying on the linear extrapolation, a common misapplication when shadow prices are used carelessly
- A tornado diagram revealing that the recommendation is highly sensitive to a poorly estimated input (say, a demand growth forecast with wide genuine uncertainty) is itself a valuable and actionable finding, indicating that further data collection or forecasting refinement on that specific input would have high value, a prioritization insight the optimization model alone does not surface

### Sensitivity Analysis Tornado Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Tornado Diagram: Impact on Total Cost (svg_diagram)</text>
<line x1="320" y1="60" x2="320" y2="330" stroke="#333" stroke-width="1.5" />
<text x="320" y="350" font-size="12" text-anchor="middle" fill="#333">Baseline</text>
<rect x="180" y="75" width="140" height="30" fill="#0066cc" opacity="0.8" />
<rect x="320" y="75" width="110" height="30" fill="#004999" opacity="0.8" />
<text x="500" y="95" font-size="12" fill="#333">Demand Growth Rate</text>
<rect x="230" y="120" width="90" height="30" fill="#0066cc" opacity="0.8" />
<rect x="320" y="120" width="75" height="30" fill="#004999" opacity="0.8" />
<text x="500" y="140" font-size="12" fill="#333">Fuel/Transport Cost</text>
<rect x="255" y="165" width="65" height="30" fill="#0066cc" opacity="0.8" />
<rect x="320" y="165" width="55" height="30" fill="#004999" opacity="0.8" />
<text x="500" y="185" font-size="12" fill="#333">Facility Fixed Cost</text>
<rect x="285" y="210" width="35" height="30" fill="#0066cc" opacity="0.8" />
<rect x="320" y="210" width="30" height="30" fill="#004999" opacity="0.8" />
<text x="500" y="230" font-size="12" fill="#333">Labor Cost Rate</text>
<rect x="300" y="255" width="20" height="30" fill="#0066cc" opacity="0.8" />
<rect x="320" y="255" width="18" height="30" fill="#004999" opacity="0.8" />
<text x="500" y="275" font-size="12" fill="#333">Currency Exchange Rate</text>
</svg>

### Decision Support: Communicating Model Output for Action

**From Single Answer to Informed Judgment**

The purpose of validation and sensitivity analysis converges in decision support: presenting the optimization model's output not as a single, unconditional "the answer," but as a well-characterized recommendation with explicit disclosure of its underlying assumptions, its sensitivity to key uncertain inputs, and where relevant, alternative near-optimal solutions that may be preferable on dimensions the formal objective did not fully capture.

**Presenting Near-Optimal Alternatives**

Particularly for MILP-based network and sourcing decisions, it is frequently valuable to present not only the single optimal solution but also a small number of near-optimal alternatives (solutions within a small percentage of the optimal objective value) that may differ meaningfully in structure, since a decision-maker may reasonably prefer a slightly costlier alternative that performs better on a qualitative or hard-to-formally-model dimension (organizational simplicity, alignment with an existing capability, lower implementation risk) that the formal objective function did not capture.

**Structured Decision Support Documentation**

Mature decision support practice documents, alongside the recommended solution: the key input assumptions and their sources, the validation checks performed and their results, the sensitivity analysis findings (which assumptions the recommendation is robust or fragile to), and any near-optimal alternatives considered, providing decision-makers a complete basis for judgment rather than an opaque final number.

**Key Points**

- Presenting only the single optimal solution without sensitivity context can create false precision, an unwarranted impression that the model has determined a single correct answer, when in fact the recommendation may be highly sensitive to assumptions carrying genuine, substantial uncertainty
- Near-optimal alternatives are particularly valuable for decisions involving objectives that are difficult to formally quantify (organizational change management cost, cultural fit, implementation risk); rather than attempting to force every relevant consideration into the formal objective function, presenting several near-equally-optimal solutions and allowing decision-makers to apply judgment across the remaining, harder-to-quantify dimensions is frequently the more practical and honest approach

### Model Validation and Decision Support Workflow (svg_diagram)

```mermaid
flowchart TD
    A["Build Optimization Model"] --> B["Structural Validation:
    Constraints, Objective,
    Linearity Assumptions Correct?"]
    B --> C["Solve Model"]
    C --> D["Face Validity Check:
    Domain Expert Review"]
    D --> E["Historical Backtesting
    (where data available)"]
    E --> F["Sensitivity Analysis:
    One-Way, Shadow Prices,
    Scenario-Based, Tornado Diagram"]
    F --> G["Identify Near-Optimal
    Alternatives"]
    G --> H["Structured Decision Support
    Package: Assumptions, Validation
    Results, Sensitivity Findings,
    Alternatives"]
    H --> I["Decision-Maker Judgment
    and Final Decision"]
```

### Common Failure Patterns in Model-Based Decision Support

**Garbage In, Garbage Out**

The most fundamental risk: an optimization model's mathematical correctness cannot compensate for systematically flawed input data, and validating input data quality deserves comparable rigor to validating the mathematical formulation itself.

**Over-Reliance on a Single Point Solution**

Presenting one optimal answer without sensitivity context implicitly (and frequently unintentionally) communicates a level of certainty the underlying analysis does not actually support, a genuine risk of miscommunication between quantitative analysts and business decision-makers who may not automatically assume unstated uncertainty exists.

**Ignoring Objective Function Incompleteness**

A model that formally optimizes only cost, when the organization genuinely also cares about service, risk, and sustainability (as covered under multi-objective optimization), will produce a mathematically correct but organizationally incomplete recommendation if presented as though cost were the sole relevant consideration.

**Key Points**

- These failure patterns are organizational and communication failures as much as technical ones; a technically rigorous model can still produce poor decisions if its outputs are communicated or consumed in a way that overstates certainty or omits relevant unquantified considerations
- Building a habit of routine validation, sensitivity analysis, and transparent decision support documentation into standard optimization modeling practice, rather than treating them as optional extras applied only when time permits, is what distinguishes decision-support-grade optimization work from a purely academic or exploratory modeling exercise

### Common Pitfalls

- Treating the mathematically optimal solution to a model as automatically correct for real-world implementation without validating underlying input data quality and structural assumptions
- Presenting a single-point optimization result to decision-makers without any accompanying sensitivity analysis, creating false confidence in a recommendation that may be highly sensitive to uncertain inputs
- Applying shadow price interpretations to parameter changes outside the valid range over which the current optimal basis holds, producing misleading marginal-value conclusions
- Omitting near-optimal alternative solutions from decision support materials, foreclosing legitimate business judgment on dimensions the formal objective function did not or could not fully capture

**Related Topics**

- Mixed-Integer Linear Programming for network optimization
- Multi-objective optimization for cost, service, risk, and emissions
- Stochastic programming and robust optimization
- Supply chain network design and facility location models
- Scenario planning and demand forecasting under uncertainty
- Benchmarking and maturity comparison in supply chain performance