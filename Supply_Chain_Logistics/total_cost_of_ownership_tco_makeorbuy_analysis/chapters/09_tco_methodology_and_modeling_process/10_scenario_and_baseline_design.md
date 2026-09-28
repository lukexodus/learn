## Scenario and Baseline Design

### Definition and Purpose

Scenario and baseline design is the process of establishing a reference case (the baseline) against which alternative courses of action (scenarios) are measured within a Total Cost of Ownership (TCO) model. The baseline represents the "status quo" or "do-nothing" condition — typically continuing current operations without the change under evaluation — while scenarios represent the specific alternatives being considered, such as different make-or-buy configurations, vendor options, or technology choices. Without a clearly defined and consistently constructed baseline, comparative statements like "Option A saves $200,000 over five years" are meaningless, because there is no fixed reference point establishing savings *relative to what*.

Scenario design extends this further by structuring multiple plausible variants of each alternative (e.g., best case, base case, worst case) or multiple distinct strategic options (e.g., in-house build, single-vendor outsource, multi-vendor outsource) so that decision-makers can evaluate not just a single point estimate but a structured range of plausible outcomes.

### The Baseline: Defining the Reference Case

#### What the Baseline Represents

The baseline is not merely "the cheapest option" or "the current cost level" — it is a fully specified cost trajectory representing what would happen if no change were made. Constructing it requires the same rigor as any scenario: a complete cost element list, documented assumptions, and a consistent time horizon.

| Baseline Type | Description | When Used |
| --- | --- | --- |
| Status quo / continuation | Current operations continue unchanged | Standard default baseline for most make-or-buy decisions |
| Do-nothing with natural decay | Current asset/process continues but with expected degradation (e.g., rising maintenance costs, declining efficiency) | Used when the existing asset is aging and would require increasing cost even absent a decision |
| Do-minimum | Only the minimum required investment to keep the current option legally/operationally viable | Used in regulated environments where the status quo itself requires some mandatory investment |
| Constructed/hypothetical baseline | A theoretical reference case built for comparison purposes when no true "current state" exists (e.g., a greenfield decision) | Used for net-new investment decisions with no existing incumbent process |

**Key Points**

- The baseline must be built with the same cost element completeness and assumption rigor as every alternative scenario — a common bias is under-specifying the baseline (ignoring its own hidden maintenance, risk, or opportunity costs) which artificially inflates the apparent savings of any proposed change.
- For a "do-nothing" baseline involving an aging asset or legacy system, costs are rarely flat; escalating maintenance costs, declining reliability, and increasing risk of failure should be explicitly modeled rather than assumed static.
- The baseline should be locked and version-controlled once established, so that all subsequent scenario comparisons are measured against a stable, unchanging reference point.

### Scenario Design: Structuring Alternatives

#### Two Distinct Types of "Scenario"

The term "scenario" is used in TCO practice in two related but distinct senses, and model architecture should clearly distinguish them:

1. **Strategic/structural scenarios**: fundamentally different courses of action (e.g., "build in-house," "outsource to Vendor X," "outsource to Vendor Y," "hybrid model"). These differ in their cost element composition, not just their input values.
2. **Parametric/sensitivity scenarios**: variations in key assumption values *within* a single structural scenario (e.g., "base case," "optimistic case," "pessimistic case" for the same outsourcing option, varying escalation rates, volume, or risk events).

Conflating these two types in a model or presentation can confuse decision-makers about whether they are choosing between fundamentally different paths or simply viewing a range of uncertainty around one path.

#### Structuring Parametric Scenarios (Three-Point Estimation)

A standard technique for parametric scenario design uses three defined cases per structural alternative:

| Case | Definition | Typical Construction Method |
| --- | --- | --- |
| Optimistic/Best case | Favorable assumptions throughout (low escalation, no risk events materialize, high productivity) | Assumptions set near the low-cost bound of documented ranges |
| Base/Most likely case | Best-estimate assumptions, the primary case used for the headline decision recommendation | Assumptions set at documented best-estimate values |
| Pessimistic/Worst case | Unfavorable assumptions throughout (high escalation, risk events occur, low productivity) | Assumptions set near the high-cost bound of documented ranges |

[Inference] Three-point scenario design is a widely used simplification of full probabilistic risk modeling; it provides an accessible range for decision-makers without requiring a full Monte Carlo simulation, but it does not itself indicate the *likelihood* of the best or worst case occurring unless explicitly paired with a probability estimate or a defined confidence interval.

### Scenario Design Architecture

```mermaid
flowchart TD
    A[Define Decision Context] --> B[Establish Baseline: Status Quo / Do-Nothing]
    A --> C[Identify Structural Alternatives]
    C --> C1[Alternative 1: Make In-House]
    C --> C2[Alternative 2: Outsource - Vendor X]
    C --> C3[Alternative 3: Outsource - Vendor Y]
    B --> D[Apply Consistent Cost Element List and Assumptions to All]
    C1 --> D
    C2 --> D
    C3 --> D
    D --> E[Build Parametric Scenarios per Alternative]
    E --> E1[Optimistic Case]
    E --> E2[Base Case]
    E --> E3[Pessimistic Case]
    E1 --> F[Comparative TCO Output Matrix]
    E2 --> F
    E3 --> F
    F --> G[Decision-Maker Review]
```

**Example**

A company evaluating whether to continue operating its own data center or migrate to a cloud provider might structure its analysis as:

*Baseline:* Continue operating the existing data center (status quo), including projected hardware refresh cycles, rising energy costs, and increasing staffing costs as the platform ages.

*Structural alternatives:*

- Alternative 1: Full migration to Cloud Provider A
- Alternative 2: Full migration to Cloud Provider B
- Alternative 3: Hybrid — migrate non-critical workloads only, retain critical workloads on-premises

*Parametric scenarios applied to each alternative:*

- Optimistic: workload usage grows slower than forecast, no unplanned migration costs, vendor pricing remains flat
- Base: workload usage grows per current forecast, standard migration cost estimate, vendor pricing escalates per contract terms
- Pessimistic: workload usage grows faster than forecast (higher usage-based billing), unplanned data egress fees, vendor price increases beyond contract minimums

This produces a 4×3 comparison matrix (baseline plus three alternatives, each with three cases) rather than a single number, giving decision-makers visibility into both the *structural* choice and the *uncertainty range* within each choice.

### Baseline and Scenario Comparability Requirements

Because scenario comparison is only meaningful when alternatives are evaluated on equal footing, scenario design must incorporate the same normalization principles applied elsewhere in TCO modeling (matching scope, time horizon, discounting treatment, and risk adjustment across the baseline and every scenario). A frequently observed failure is applying rigorous three-point scenario analysis to a proposed new alternative while leaving the baseline as a single static, optimistic-leaning estimate — which structurally biases the comparison toward change even when the underlying economics do not support it.

### Presenting Scenario Results

| Presentation Element | Purpose |
| --- | --- |
| Comparison matrix (alternatives × cases) | Shows the full range of outcomes without collapsing to one number prematurely |
| Tornado/sensitivity chart | Identifies which assumptions drive the most variance in outcome |
| Break-even analysis | Identifies the assumption values at which the ranking between alternatives would flip |
| Probability-weighted expected value (if probabilities are assigned) | Provides a single decision-relevant summary figure, where methodologically justified |

**Output**

A typical scenario comparison summary table might look like:

| Alternative | Optimistic (5-yr PV) | Base Case (5-yr PV) | Pessimistic (5-yr PV) |
| --- | --- | --- | --- |
| Baseline (status quo) | $4.10M | $4.80M | $5.90M |
| Alt 1: Cloud Provider A | $3.20M | $3.95M | $5.10M |
| Alt 2: Cloud Provider B | $3.40M | $3.85M | $4.70M |
| Alt 3: Hybrid | $3.60M | $4.15M | $5.05M |

This structure allows a decision-maker to observe not only which alternative has the lowest base-case cost (Alt 2), but also which alternative has the narrowest range of outcome variability (Alt 2, again, in this illustrative example) — a relevant consideration when risk tolerance is part of the decision criteria.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Undefined or implicit baseline | Comparative savings claims cannot be substantiated |
| Static, non-escalating baseline for an aging asset | Understates the true cost of maintaining status quo, biasing against change |
| Asymmetric scenario rigor (detailed scenarios for new option, single estimate for baseline) | Structurally biases the comparison |
| Conflating structural alternatives with parametric cases in presentation | Confuses decision-makers about what kind of choice is being made |
| Treating the "base case" as certain rather than one point in a range | Overstates model precision to decision-makers |
| Failing to apply consistent normalization across baseline and all scenarios | Invalidates the comparison entirely |

**Next Steps**

- Building the Cost Element List
- Normalizing Alternatives for Fair Comparison
- Sensitivity Analysis and Scenario Modeling
- Risk-Adjusted Costing and Contingency Reserves
- Make-or-Buy Decision Matrix Construction
- Communicating TCO Results to Decision-Makers