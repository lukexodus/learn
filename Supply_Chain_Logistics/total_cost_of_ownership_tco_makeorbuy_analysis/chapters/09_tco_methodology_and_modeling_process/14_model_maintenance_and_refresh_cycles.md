## Model Maintenance and Refresh Cycles

### Definition and Purpose

Model maintenance and refresh cycles refers to the ongoing governance practice of periodically revisiting a Total Cost of Ownership (TCO) model after its initial construction and decision use, to update assumptions, incorporate actual cost data as it becomes available, and re-validate whether the model's conclusions remain applicable over time. This stage addresses a structural limitation of any TCO model: it is built at a point in time using forward-looking estimates, yet the decisions it supports (and the assets or contracts it evaluates) typically span multi-year horizons during which real conditions diverge from initial projections. Without a defined maintenance cycle, even a rigorously validated model becomes progressively less reliable as a decision-support tool the further its underlying assumptions drift from current reality.

Maintenance and refresh is distinct from the initial model validation and peer review performed before a decision is made — that earlier stage confirms the model is fit for its original decision purpose, while maintenance addresses the model's fitness for ongoing or future use as conditions change.

### Why Models Require Refresh

| Driver of Drift | Example |
| --- | --- |
| Assumption obsolescence | An escalation rate assumed at model-build time no longer matches current market or contractual conditions |
| Actuals divergence | Realized costs differ materially from projected costs, revealing an estimation error or a genuine change in circumstances |
| Scope change | The underlying decision's scope changes (e.g., contract renegotiated, volume assumptions revised, new regulatory requirement introduced) |
| Structural/strategic change | A new vendor enters the market, technology shifts change the cost structure of an alternative, or the organization's strategic priorities shift |
| Policy change | The organization's discount rate, materiality threshold, or modeling standards are updated |

**Key Points**

- A TCO model should be treated as a living artifact with a defined maintenance owner and cadence, not a one-time deliverable that is filed away once a decision is made.
- The purpose of refresh is not to relitigate a decision already made, but to determine whether the *conditions* underlying that decision still hold, and to inform any *future* related decisions (renewal, renegotiation, re-evaluation of a make-or-buy split).
- Maintenance should feed back into the assumption register and model version history established during original construction, preserving the complete chain of changes rather than starting fresh each cycle.

### Establishing a Refresh Cadence

#### Cadence Approaches

| Approach | Description | When Appropriate |
| --- | --- | --- |
| Fixed periodic cadence | Model reviewed on a set schedule (e.g., annually, quarterly) regardless of triggering events | Standard for models supporting ongoing operational decisions or long-term contracts |
| Event-triggered refresh | Model reviewed when a specific triggering event occurs (contract renewal window, major assumption invalidated, significant actuals variance detected) | Appropriate for models tied to discrete decision points rather than continuous monitoring |
| Hybrid cadence | Combination of a minimum periodic review plus event-triggered ad hoc reviews when material changes occur | Most common in mature TCO governance practice, balancing predictability with responsiveness |

[Inference] The appropriate cadence depends heavily on the volatility of the underlying cost categories and the criticality of the decision; a model built on highly volatile cost drivers (e.g., energy or commodity-linked costs) generally warrants more frequent review than one built on largely fixed contractual terms, though the specific interval should be set by organizational policy rather than a universal standard.

### Refresh Process Structure

```mermaid
flowchart TD
    A[Model in Active Use] --> B{Scheduled Cadence Reached OR Trigger Event Occurs?}
    B -->|No| A
    B -->|Yes| C[Collect Actual Cost Data Since Last Refresh]
    C --> D[Compare Actuals vs. Original Projections]
    D --> E{Material Variance Identified?}
    E -->|No| F[Confirm Assumptions Still Valid; Log Refresh with No Change]
    E -->|Yes| G[Investigate Root Cause of Variance]
    G --> H{Genuine Assumption Change or One-Time Anomaly?}
    H -->|Assumption Change| I[Update Assumption Register with New Value and Rationale]
    H -->|One-Time Anomaly| J[Document Anomaly; Retain Original Assumption]
    I --> K[Re-run Model with Updated Assumptions]
    K --> L{Does Updated Output Change Ranking or Recommendation?}
    L -->|Yes| M[Escalate to Decision-Maker: Re-Evaluation May Be Warranted]
    L -->|No| N[Archive Refreshed Model Version; No Decision Change]
    J --> N
    F --> N
```

### Actuals Tracking: The Feedback Loop

A core input to any refresh cycle is the systematic tracking of **actual costs** incurred against the **projected costs** used in the original model, organized by the same cost element structure established when the cost element list was built. This creates a variance analysis that both validates the model's original accuracy and informs updated assumptions going forward.

| Field | Purpose |
| --- | --- |
| Cost element | Ties directly back to the original cost element list |
| Original projection | The value used in the decision-supporting model |
| Actual cost incurred | Realized cost for the period, sourced from finance/accounting actuals |
| Variance (absolute and %) | Magnitude of divergence |
| Root cause | Why the variance occurred (assumption error, genuine market shift, scope change, one-time event) |
| Action taken | Assumption updated, anomaly documented, or no action needed |

**Example**

An organization that decided to outsource its logistics function based on a TCO model projecting $1.2M in annual costs might, after year one, compare actuals:

| Cost Element | Projected (Yr 1) | Actual (Yr 1) | Variance | Root Cause | Action |
| --- | --- | --- | --- | --- | --- |
| Base contract fee | $800,000 | $800,000 | 0% | — | No action |
| Fuel surcharge | $60,000 | $95,000 | +58% | Genuine market shift (fuel price volatility exceeded modeled range) | Update escalation assumption for future years; flag as elevated-risk cost element |
| Vendor management labor | $40,000 | $38,000 | -5% | Within normal estimation variance | No action |
| Contract exit penalty reserve | $0 (not triggered) | $0 | 0% | Contingent cost, not triggered | No action, retain as documented contingency |

The material fuel surcharge variance would trigger an assumption update in the model's escalation rate for that cost category, which then feeds into any future refresh of the multi-year TCO projection and informs whether the original make-or-buy conclusion remains sound going forward.

### Distinguishing Refresh Outcomes

Not every refresh cycle results in a changed model or a changed decision. Refresh outcomes typically fall into one of three categories:

1. **Confirmatory refresh**: assumptions remain valid, actuals track projections within normal variance, no changes needed — the refresh itself is documented as evidence of ongoing due diligence
2. **Assumption update refresh**: one or more assumptions are revised based on new data, the model is re-run, but the overall ranking/recommendation does not change
3. **Material re-evaluation trigger**: updated assumptions or actuals variance are significant enough to change the model's ranking or recommendation, requiring escalation back to decision-makers as a formal re-evaluation, following the same interpretation and presentation rigor as the original analysis

### Governance and Ownership

| Governance Element | Purpose |
| --- | --- |
| Named model owner | Accountable for triggering and executing refresh cycles, distinct from the original analyst if roles have changed |
| Refresh calendar/trigger log | Tracks when refreshes are due and what triggering conditions apply |
| Version-controlled model history | Preserves each refreshed version alongside the original, consistent with the version control practices established during initial model construction |
| Escalation protocol | Defines the threshold variance or ranking change that requires formal decision-maker re-engagement rather than routine assumption updates |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| No defined refresh cadence or owner | Model becomes stale and is eventually ignored or distrusted |
| Tracking actuals without a systematic variance analysis process | Valuable feedback data goes uncaptured and cannot inform future estimates |
| Treating every variance as requiring immediate model rebuild | Excessive churn; inefficient use of analytical resources on immaterial fluctuations |
| Failing to distinguish one-time anomalies from genuine assumption shifts | Assumption register becomes contaminated with noise rather than signal |
| Refreshing the model without updating the assumption register and version history | Breaks the audit trail established during original model governance |
| Not escalating material re-evaluation triggers to decision-makers | Organization continues operating on an outdated recommendation despite known conditions changing |

### Relationship to the Broader TCO Lifecycle

Model maintenance closes the loop of the TCO methodology: it connects the original assumption documentation, model validation, and presented recommendation back to real-world outcomes, and — where a material re-evaluation trigger occurs — restarts key elements of the same process (updated scenario and baseline design, renewed sensitivity analysis, and a fresh round of interpreting and ranking results) using the now-updated data as its foundation, rather than treating the original decision as permanently fixed regardless of how conditions evolve.

**Related Topics**

- Documenting Assumptions
- Model Validation and Peer Review
- Sensitivity Analysis and Scenario Modeling
- Interpreting and Ranking Results
- Presenting Results to Decision Makers
- Post-Decision Monitoring and Actuals Tracking