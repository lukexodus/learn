## Post Implementation Review Methods


### Overview

A Post Implementation Review (PIR) is the formal, structured process of evaluating a Make-or-Buy or TCO-based decision after it has been executed, comparing actual realized outcomes against the original projected business case. Where prior case studies in this curriculum illustrated *how to make* a TCO/Make-or-Buy decision, PIR methodology addresses *how to learn from* the decision once it has been operating long enough to generate real performance data — closing the feedback loop that improves the accuracy and credibility of future analyses. This item covers PIR structure, timing, methodology, and how findings should feed back into organizational estimation practice.

### Why Post Implementation Review Matters

Every case study covered in this curriculum's applied practice chapter — the manufacturing Make-or-Buy decision, the contract manufacturing transition, the cloud migration, the fleet electrification investment, the software build-vs-buy decision, the backsourcing failure, the successful insourcing, the public sector procurement, and the supplier selection — produced a projected TCO or business case at the point of decision. None of these projections should be treated as the end of the analytical process. A PIR is what determines whether the original analysis was accurate, what assumptions proved wrong, and what should change in the organization's future estimation practice as a result.

The backsourcing case study covered elsewhere in this curriculum is itself essentially a delayed, informal PIR — the board's reassessment reconstructed original projections against realized costs specifically because a formal PIR had not been conducted earlier, allowing problems to compound for years before triggering action. A disciplined PIR practice is designed to catch exactly this kind of gap much earlier.

### Core PIR Structure

```mermaid
flowchart TD
    A[Original Decision and TCO Projection] --> B[Implementation Period]
    B --> C[PIR Timing Trigger Reached]
    C --> D[Step 1: Reconstruct Original Assumptions and Projections]
    D --> E[Step 2: Gather Realized Actual Performance Data]
    E --> F[Step 3: Calculate Variance and Root Cause]
    F --> G[Step 4: Assess Decision Validity in Hindsight]
    G --> H[Step 5: Extract Estimation Practice Lessons]
    H --> I[Step 6: Formal Reporting and Organizational Feedback Loop]
    I --> J{Ongoing Monitoring or Close Out?}
    J -- Significant Issues Found --> K[Trigger Corrective Action or Renegotiation]
    J -- Performing as Expected --> L[Close PIR, Archive Findings for Future Reference]
```

### Step 1: Reconstruct Original Assumptions and Projections

Before any comparison can be made, the review team must retrieve and clearly restate the original business case's specific numerical projections and the assumptions underlying them — unit cost estimates, discount rate used, volume forecasts, risk probability/impact estimates, and any explicitly stated exclusions or limitations. This step is frequently harder than expected in practice, since original business case documentation is sometimes incomplete, superseded by later revisions without clear version control, or scattered across email threads and meeting notes rather than a single authoritative document. [Inference — this documentation-retrieval difficulty is a commonly cited practical challenge in PIR practice rather than a claim specific to any particular organization]

### Step 2: Gather Realized Actual Performance Data

Realized data collection should cover the same cost categories modeled in the original projection, sourced from actual financial records, vendor invoices, internal time-tracking, and operational performance metrics (quality/defect rates, on-time delivery, service-level performance) rather than informal recollection or anecdotal impression. Where the original TCO model included risk-adjustment terms (probability-weighted contingency for specific risk events), the PIR should specifically check whether those risk events materialized, and if so, whether the realized impact matched the original estimated impact.

### Step 3: Calculate Variance and Root Cause

$$Variance = \frac{Actual_{TCO} - Projected_{TCO}}{Projected_{TCO}} \times 100\%$$

A variance calculation alone is insufficient; the PIR must classify variance by root cause category, since the appropriate corrective action differs materially depending on cause:

| Variance Root Cause Category | Example | Implication for Future Practice |
| --- | --- | --- |
| Estimation error (input assumption was simply wrong) | Underestimated integration complexity in a software build | Improve estimation methodology/contingency for this input category |
| Scope change during implementation | Additional requirements added mid-project | Improve scope-change governance and change-order cost tracking |
| External market change | Energy price moved differently than assumed escalation rate | Distinguish forecastable estimation error from genuinely unforeseeable market shift |
| Execution/delivery performance issue | Vendor underperformed against contracted SLA | Vendor management and contract enforcement issue, not necessarily an estimation flaw |
| Risk event materialized as modeled | A previously identified and probability-weighted risk occurred | Validates the risk-adjustment methodology was appropriately applied |

This classification directly parallels the root-cause distinction made in the backsourcing case study — separating model failure, governance failure, contract failure, and vendor-specific failure — since conflating these categories leads to the wrong corrective action being applied.

### Step 4: Assess Decision Validity in Hindsight

A frequently misunderstood aspect of PIR practice: the goal is not simply to determine whether the decision "worked out" in hindsight, but whether the decision was *reasonable given the information available at the time it was made*. A decision can be judged sound in process even if realized outcomes underperformed due to genuinely unforeseeable external factors, and conversely a decision can be judged to have had a flawed process even if realized outcomes happened to turn out acceptably by chance. Distinguishing process quality from outcome quality is important to avoid two common PIR failure modes: unfairly penalizing well-reasoned decisions that experienced bad luck, and failing to correct genuinely flawed estimation practices that happened to produce an acceptable outcome this time.

### Step 5: Extract Estimation Practice Lessons

The most organizationally valuable PIR output is not the assessment of this single decision, but the calibration lessons extracted for future estimation practice:

- Were specific cost categories systematically underestimated or omitted (as seen in the backsourcing case's omission of change-order fees and compliance risk)?
- Was the contingency/risk-adjustment methodology applied consistently, and did it prove well-calibrated against realized outcomes?
- Were there specific data sources or benchmark inputs that proved unreliable and should be replaced or supplemented in future analyses?
- Did organizational governance (vendor oversight capacity, change-order approval processes) contribute to variance independent of the original cost model's accuracy?

### Step 6: Formal Reporting and Organizational Feedback Loop

A PIR's findings should be documented in a standardized format and routed back into the organization's toolkit and estimation practice — directly connecting to the personal/organizational TCO toolkit maintenance practice covered elsewhere in this curriculum. Without this explicit feedback loop, PIR findings risk remaining isolated observations about a single past decision rather than driving systematic improvement in future analyses.

```mermaid
flowchart LR
    A[Completed PIR Findings] --> B[Update Personal/Organizational Benchmark Data]
    A --> C[Refine Contingency/Risk-Adjustment Assumptions]
    A --> D[Update Calculation Templates if Structural Gap Identified]
    A --> E[Inform Vendor Governance/Contract Template Improvements]
    B --> F[Improved Future TCO/Make-or-Buy Analysis Accuracy]
    C --> F
    D --> F
    E --> F
```

### PIR Timing Considerations

PIR timing should be deliberately chosen relative to the decision's implementation and operational maturity, since reviewing too early risks capturing transitional inefficiencies as if they were steady-state performance, while reviewing too late (as occurred in the backsourcing case, where issues compounded for four years before formal reassessment) allows problems to become costlier and harder to correct:

- **Early-warning check (typically 3–6 months post-implementation)**: A lightweight check for major red flags or fundamentally broken assumptions, not a full PIR.
- **Formal PIR (typically 12–18 months post-implementation, once steady-state operation is reasonably established)**: The primary, comprehensive review comparing realized steady-state performance against original projections.
- **Long-horizon check (for multi-year capital assets, at a mid-life milestone)**: For long-lived assets (facilities, major equipment, multi-year contracts), a mid-life review can catch drift that a single early PIR would miss, particularly relevant for the kind of 10–25 year asset horizons seen in the life cycle costing and energy investment cases in this curriculum.

### Common Pitfalls

- Conducting no formal PIR at all, relying instead on informal impression or waiting until a crisis (as in the backsourcing case) forces a reactive reassessment.
- Focusing PIR solely on whether the decision "worked out" rather than distinguishing process quality from outcome quality, leading to either unfair blame or missed learning opportunities.
- Failing to retrieve and clearly document the *original* projections and assumptions before beginning the comparison, leading to an imprecise or contested variance analysis.
- Treating all variance as a single undifferentiated category rather than classifying it by root cause (estimation error, scope change, external market shift, execution failure, or validated risk materialization), which prevents the right corrective action from being identified.
- Conducting a PIR but failing to route findings back into organizational templates, benchmark data, or governance practice — producing a well-documented but organizationally inert report.

### Related Topics

- Earned Value Management (EVM) as a Continuous Alternative to Point-in-Time PIR
- Root Cause Analysis Frameworks for Outsourcing Underperformance
- Building a Personal TCO and Sourcing Toolkit (feedback loop destination for PIR findings)
- Risk-Adjusted TCO Modeling and Probability Calibration
- Vendor Performance Governance and SLA Monitoring
- Outsourcing Failure and Backsourcing Case Study (illustrative delayed/informal PIR)
- Organizational Learning and Estimation Bias Correction