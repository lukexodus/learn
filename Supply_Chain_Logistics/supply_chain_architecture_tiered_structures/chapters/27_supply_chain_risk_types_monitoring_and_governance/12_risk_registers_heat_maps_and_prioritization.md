## Risk Registers, Heat Maps, and Prioritization


### Overview

Risk registers, heat maps, and prioritization frameworks are the documentation and visualization layer that operationalizes the scoring methods used elsewhere in this chapter (likelihood, impact, and detectability) into an actionable, governed artifact. Where a scoring method produces a single risk's composite score, a risk register aggregates every identified risk across the supply chain into one structured record, and a heat map renders that aggregate visually to support portfolio-level prioritization and executive communication.

### Risk Registers

#### Purpose and Structure

A risk register is a structured, typically tabular record of every identified risk, serving as the single source of truth for risk ownership, current status, and mitigation progress across the organization. A well-formed risk register entry typically includes:

| Field | Description |
| --- | --- |
| Risk ID | Unique identifier for tracking and cross-referencing across reports |
| Risk description | Concise statement of the specific risk event and its trigger conditions |
| Risk category | Classification against the risk taxonomy (operational, financial, geopolitical, etc.) |
| Likelihood score | Current scored likelihood, per the organization's defined scale |
| Impact score | Current scored impact, often broken out by consequence category (financial, operational, safety, reputational) |
| Detectability score | Current scored detectability, where the organization's methodology includes this dimension |
| Composite score (e.g., RPN) | Calculated composite prioritization value |
| Risk owner | Named individual or role accountable for monitoring and mitigation of this specific risk |
| Mitigation status | Current state of any mitigation action (not started, in progress, complete, accepted) |
| Review date | Date of last reassessment and date of next scheduled review |
| Residual risk | Composite score after accounting for mitigation already in place, distinct from inherent (pre-mitigation) risk |

#### Inherent vs. Residual Risk

A rigorous risk register distinguishes **inherent risk** (the risk level absent any controls or mitigation) from **residual risk** (the risk level remaining after existing controls are accounted for). This distinction matters for prioritization: two risks with identical inherent risk scores may warrant very different levels of further attention if one already has strong mitigating controls in place (low residual risk) and the other does not (high residual risk remains despite the same starting severity).

#### Governance Cadence

- **Regular review cycles**, typically differentiated by risk tier: highest-priority risks reviewed monthly or continuously, moderate risks quarterly, lower-priority risks annually.
- **Defined escalation triggers**, specifying at what composite score threshold, or upon what specific event, a risk register entry must be escalated to senior leadership or the board rather than managed at the operational level.
- **Version control and audit trail**, preserving historical scoring changes over time to demonstrate active risk management and to analyze whether mitigation actions are actually reducing residual risk as intended.

### Heat Maps

#### Construction

A risk heat map is a visual matrix, most commonly plotting **Likelihood** on one axis and **Impact** on the other (a simplified two-dimensional view derived from the broader scoring methodology), with each identified risk plotted as a point or labeled marker within the grid. Cells are typically color-coded by resulting severity band:

```mermaid
flowchart TD
    A[Risk register: all scored risks] --> B[Extract Likelihood and Impact scores per risk]
    B --> C[Plot each risk on 5x5 or similar grid]
    C --> D{Cell severity band}
    D -- Low likelihood, low impact --> E[Green: monitor]
    D -- Moderate combination --> F[Yellow: manage actively]
    D -- High likelihood, high impact --> G[Red: escalate and mitigate immediately]
```

- **Color banding** (commonly green/yellow/red, sometimes with additional gradations) provides an immediate visual severity read without requiring the viewer to interpret raw numeric scores.
- **Risk clustering visibility**, allowing a reviewer to quickly identify whether risk is concentrated in a specific category, region, or supplier tier, a pattern that is far less apparent when risks are reviewed only as individual register line items.

#### Common Limitations

- **Compression of the detectability dimension**: because heat maps typically render only two axes (likelihood and impact), a full RPN methodology's third dimension (detectability) is often either dropped entirely or folded qualitatively into the impact axis, which can obscure genuinely low-detectability risks that would otherwise rank as high priority.
- **False precision in visual placement**: plotting a risk at a specific grid coordinate can imply a level of scoring precision that the underlying ordinal likelihood/impact scales do not actually support.
- **Static snapshot risk**: a heat map reflects risk scores as of a point in time; without a defined refresh cadence tied to the risk register's own review cycle, it can misrepresent current exposure as conditions change.

### Prioritization Frameworks

#### Threshold-Based Prioritization

The most common approach applies a defined composite score threshold (from the register) or a defined heat map zone (red/yellow/green) to trigger a specific governance action tier, such as mandatory mitigation planning for all "red zone" risks, active management for "yellow zone" risks, and monitoring-only for "green zone" risks.

#### Portfolio-Level Prioritization

Beyond single-risk thresholds, portfolio-level prioritization considers the register in aggregate:

- **Risk concentration analysis**, identifying whether a disproportionate share of high-severity risk clusters around a specific supplier, region, or category, which may warrant structural mitigation (diversification) even if no single risk individually breaches an escalation threshold.
- **Correlation-adjusted prioritization**, recognizing that risks are not always independent (e.g., a single geopolitical event might simultaneously elevate trade policy risk and labor disruption risk in the same region), meaning portfolio exposure can exceed the sum of individually scored risks if correlation is ignored.
- **Mitigation cost-effectiveness ranking**, prioritizing not purely by risk severity but by the ratio of residual risk reduction achievable per unit of mitigation investment, allowing constrained mitigation budgets to be allocated toward the highest-return interventions rather than strictly the highest-severity risks.

#### Reporting and Escalation Structure

- **Tiered reporting**, with a condensed heat map and top-N risk register summary presented at executive/board level, while the full, detailed register remains at the operational risk management level for day-to-day tracking.
- **Trend reporting**, showing composite score movement over successive review periods rather than only current-state snapshots, to demonstrate whether the overall risk posture is improving, worsening, or static.

### Distinguishing Feature Relative to Individual Risk Scoring Methods

Where likelihood/impact/detectability scoring methods produce an assessment for a **single** risk, risk registers and heat maps exist specifically to aggregate, compare, and govern risk **across the full portfolio**, surfacing patterns (concentration, correlation, trend direction) that are invisible when each risk is evaluated only in isolation. This portfolio view is what ultimately enables resource-constrained prioritization decisions rather than treating every identified risk as equally urgent.

**Next Steps**

- Risk Ownership Models and Accountability Structures
- Inherent vs. Residual Risk Calculation Methodologies
- Correlation-Adjusted Portfolio Risk Aggregation
- Executive and Board-Level Risk Reporting Design
- Mitigation Cost-Effectiveness Ranking and Budget Allocation