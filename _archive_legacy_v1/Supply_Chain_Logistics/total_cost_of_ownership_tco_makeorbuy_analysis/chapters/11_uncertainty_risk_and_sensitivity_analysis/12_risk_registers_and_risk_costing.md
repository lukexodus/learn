## Risk Registers and Risk Costing

### Overview

A risk register is the structured repository used to identify, assess, and track risks that could affect the cost, schedule, or outcome of a Total Cost of Ownership (TCO) estimate or a Make-or-Buy decision. Risk costing is the quantitative process of translating each register entry into a financial figure, so that uncertainty is not merely described qualitatively but is explicitly reflected in the cost model. Together, they form the primary mechanism that feeds contingency reserve calculations and sensitivity analyses.

### Structure of a Risk Register

A well-formed risk register typically contains the following fields for each entry:

| Field | Purpose |
| --- | --- |
| Risk ID | Unique identifier for traceability |
| Description | Clear statement of the risk event/condition and its consequence |
| Category | Classification (e.g., technical, vendor, financial, regulatory, operational) |
| Probability ($P$) | Likelihood of occurrence, typically expressed as a percentage or qualitative scale |
| Impact ($I$) | Cost, schedule, or scope consequence if the risk materializes |
| Risk Score/EMV | Quantified exposure, often $P \times I$ |
| Owner | Individual or team accountable for monitoring/response |
| Trigger | Observable condition indicating the risk is materializing |
| Response Strategy | Avoid, mitigate, transfer, or accept |
| Status | Open, monitored, realized, closed |

### Risk Identification Techniques

- **Brainstorming and expert interviews** — structured sessions with subject-matter experts (engineering, procurement, finance, legal) to surface risks specific to the make-or-buy decision context.
- **Checklists and historical risk taxonomies** — reusing categorized risk lists from prior, comparable TCO projects or vendor engagements.
- **SWOT analysis** — identifying risks arising from internal weaknesses (for "Make") or external threats (for "Buy," e.g., vendor market concentration).
- **Assumption and constraint analysis** — systematically challenging each assumption embedded in the TCO base cost estimate; assumptions with low confidence become candidate risks.
- **Delphi technique** — iterative, anonymous expert polling to converge on probability/impact estimates while reducing groupthink bias.

### Risk Categorization for Make-or-Buy Decisions

Risks in a make-or-buy TCO context are commonly grouped by source, since "Make" and "Buy" options are exposed to structurally different risk categories:

| Category | Typical "Make" Risks | Typical "Buy" Risks |
| --- | --- | --- |
| Technical/Execution | Integration failure, technical debt, skill gaps | Vendor solution incompatibility |
| Financial | Capital cost overrun, hidden maintenance cost | Price escalation clauses, currency exposure |
| Schedule | Internal resource contention, scope creep | Vendor delivery delay |
| Vendor/Counterparty | N/A (internal) | Vendor insolvency, lock-in, SLA non-performance |
| Regulatory/Compliance | Internal compliance gaps | Third-party data handling/compliance risk |
| Strategic | Loss of focus on core competency | Loss of proprietary control, IP exposure |

---

### Risk Costing Methodologies

#### 1. Qualitative Risk Scoring (Probability-Impact Matrix)

Before quantification, risks are often triaged using an ordinal probability-impact matrix to prioritize which risks merit detailed costing effort.

```mermaid
flowchart TD
    A[Risk Identified] --> B[Assign Qualitative Probability: Low/Medium/High]
    A --> C[Assign Qualitative Impact: Low/Medium/High]
    B --> D[Plot on Probability-Impact Matrix]
    C --> D
    D --> E{Risk Score Tier}
    E -->|High| F[Quantitative Costing Required]
    E -->|Medium| G[Quantitative Costing Recommended]
    E -->|Low| H[Monitor Only, Qualitative Tracking]
```

#### 2. Expected Monetary Value (EMV)

The standard quantitative technique, computed per risk as:

$$EMV_i = P_i \times I_i$$

For risks with multiple discrete outcomes (e.g., a vendor delay of 1, 3, or 6 months, each with different probability), EMV generalizes to:

$$EMV_i = \sum_{j=1}^{k} P_{ij} \times I_{ij}$$

**Example — Vendor risk costing (Buy option):**

| Outcome | Probability | Cost Impact | EMV |
| --- | --- | --- | --- |
| No delay | 60% | $0 | $0 |
| 1-month delay (expedite fees) | 25% | $15,000 | $3,750 |
| 3-month delay (contract penalty exposure) | 15% | $45,000 | $6,750 |
| **Total EMV** |  |  | **$10,500** |

#### 3. Decision Tree Costing

For risks with sequential or conditional dependencies (e.g., a vendor risk that, if realized, triggers a downstream integration risk), a decision tree structures the compound EMV calculation:

```mermaid
flowchart LR
    A[Vendor Delivery] -->|70% On Time| B[No Impact: $0]
    A -->|30% Delayed| C[Delay Realized]
    C -->|50% Internal Absorbs| D[Impact: $20,000]
    C -->|50% Cascades to Integration| E[Impact: $65,000]
```

Expected cost from this branch:

$$EMV = (0.70 \times 0) + (0.30 \times 0.50 \times 20{,}000) + (0.30 \times 0.50 \times 65{,}000) = \$12{,}750$$

#### 4. Monte Carlo Simulation for Aggregate Risk Costing

Rather than summing independent EMVs (which assumes zero correlation), Monte Carlo simulation samples from probability distributions (triangular, PERT, normal, or lognormal) assigned to each risk or cost element across thousands of iterations, producing a full distribution of total risk-adjusted cost rather than a single point estimate. This approach captures:

- **Correlation** between risks (e.g., labor shortage and schedule delay risk tend to co-occur)
- **Skew** in the aggregate cost distribution, since summed independent risks rarely follow a normal distribution
- **Percentile-based reserve targets** (e.g., P50, P80) directly usable for contingency reserve setting

**Key Points**

- EMV summation is fast and transparent but assumes independence — appropriate for early-stage or low-materiality risk sets.
- Monte Carlo is more defensible for high-value, correlated risk portfolios but requires more data and simulation tooling.
- Decision trees are best suited to risks with clear sequential/conditional structure rather than large flat risk registers.

---

### Risk Costing Output: Feeding the TCO Model

The aggregate risk-costed value feeds directly into contingency reserve calculation, discussed under contingency and management reserve setting: contingency reserve is a budgetary provision, typically derived by summing EMVs or taking a target percentile from simulation, that is added to the base cost estimate to form the cost baseline. Risk costing is the analytical process that generates the inputs to that reserve calculation.

$$\text{Cost Baseline} = \text{Base Cost Estimate} + \sum_{i=1}^{n} EMV_i \quad \text{(or Monte Carlo } P_{80}\text{ derived reserve)}$$

**Example — Full make-or-buy risk costing comparison:**

| Risk Category | Make: EMV | Buy: EMV |
| --- | --- | --- |
| Technical/Execution | $28,000 | $5,000 |
| Financial | $12,000 | $18,000 |
| Schedule | $15,000 | $10,500 |
| Vendor/Counterparty | — | $22,000 |
| Regulatory/Compliance | $8,000 | $6,000 |
| **Total Risk-Costed Exposure** | **$63,000** | **$61,500** |

This risk-costed exposure, layered onto each option's base cost estimate, produces a materially more accurate comparison than base costs alone — in this example, the two options' risk exposures are nearly equivalent despite differing risk *sources*, which would not be visible without formal risk costing.

---

### Risk Register Governance and Maintenance

- **Review cadence**: risk registers should be reviewed on a fixed cadence (e.g., monthly or at project stage gates), not treated as a one-time artifact created during initial TCO development.
- **Risk burn-down tracking**: as risks are resolved, avoided, or realized, the register should reflect closure and the corresponding reduction in remaining contingency exposure.
- **New risk capture**: emergent risks not originally identified should be added continuously; a register that stops growing after initial creation is a signal of inadequate ongoing risk management, not risk absence.
- **Audit trail**: probability and impact estimates should be dated and attributed to a source (expert judgment, historical data, vendor-provided data) to support later variance analysis between estimated and realized risk costs.

### Common Pitfalls

- **Treating the risk register as a one-time compliance artifact** rather than a living document updated throughout the sourcing decision and contract lifecycle.
- **Double-counting risk** by both padding base cost estimates and separately adding EMV-based contingency — this is a frequent source of TCO model inflation and reduced credibility.
- **Ignoring risk interdependencies** by summing EMVs for risks that are not actually independent (e.g., currency risk and vendor financial-stability risk often move together).
- **Asymmetric rigor between Make and Buy options** — applying detailed quantitative risk costing to the "Buy" option (where vendor data is available) while leaving "Make" risks qualitatively assessed, which biases the comparison toward whichever option received less scrutiny.
- **Static probability/impact estimates** — using the same $P_i$ and $I_i$ values from initial estimation without revisiting them as new information (e.g., early risk realizations, market changes) becomes available.

---

**Related Topics**

- Contingency and Management Reserve Setting
- Expected Monetary Value (EMV) Analysis
- Monte Carlo Simulation for TCO Cost Distributions
- Risk-Adjusted Discount Rates and Certainty Equivalents
- Decision Tree Analysis Under Uncertainty
- Vendor Risk Assessment Frameworks
- Sensitivity Analysis and Tornado Diagrams in Make-or-Buy Models
- Probability-Impact Matrix Design and Calibration