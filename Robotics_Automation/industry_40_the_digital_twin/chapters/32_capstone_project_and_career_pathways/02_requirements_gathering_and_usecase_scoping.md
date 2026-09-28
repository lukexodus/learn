## Requirements Gathering and Use-Case Scoping


### Overview

Requirements gathering and use-case scoping is the structured process of translating a stakeholder's business or operational problem into a well-bounded, technically actionable Digital Twin project definition before any modeling or engineering work begins. Poor scoping is one of the most common root causes of Digital Twin project failure — not because the underlying technology fails, but because the project targets an ill-defined problem, an unmeasurable success criterion, or a scope too broad to deliver within available time and resources. This discipline applies equally to a capstone project and a full industrial deployment, differing primarily in stakeholder complexity and organizational scale.

### The Requirements Gathering Process

```mermaid
flowchart TD
    A[Identify Stakeholders] --> B[Elicit Business Problem/Goal]
    B --> C[Translate to Technical Use Case]
    C --> D[Define Success Metrics]
    D --> E[Identify Data Availability & Gaps]
    E --> F[Assess Technical Feasibility]
    F --> G{Feasible within Constraints?}
    G -->|No| H[Renegotiate Scope with Stakeholders]
    H --> C
    G -->|Yes| I[Document Formal Requirements Specification]
    I --> J[Stakeholder Sign-off]
    J --> K[Proceed to Architecture & Design]
```

### Stakeholder Identification and Elicitation

- **Key Points**
  - **Operational stakeholders** — plant operators, maintenance technicians, line supervisors — who understand actual failure modes, workflow friction, and what information would genuinely change their day-to-day decisions
  - **Business stakeholders** — plant managers, executives — who define the business justification (cost reduction, downtime reduction, throughput increase) and ultimately determine project funding and priority
  - **Technical stakeholders** — IT/OT teams, data engineers — who understand existing infrastructure constraints, data availability, and integration limitations that shape what is actually buildable
  - **Regulatory/compliance stakeholders** — relevant when the twin's domain intersects with industry-specific regulatory frameworks, since compliance requirements can materially constrain architecture (data retention, audit logging, validation evidence)

Effective elicitation avoids two common failure patterns: taking a stakeholder's proposed *solution* at face value (e.g., "we need a dashboard") without probing the underlying *problem* it's meant to solve, and eliciting requirements only from a single stakeholder group, missing constraints the other groups would have surfaced.

### From Business Problem to Technical Use Case

A critical translation step converts a vague business goal into a specific, technically scoped use case:

| Vague Business Goal | Scoped Technical Use Case |
| --- | --- |
| "Reduce unplanned downtime" | "Predict bearing failure on Line 3 conveyor motors with at least 48 hours lead time using vibration and temperature sensors" |
| "Improve energy efficiency" | "Identify and alert on HVAC operating conditions deviating more than 15% from the optimal-efficiency operating envelope, computed via a thermal Digital Twin" |
| "Better visibility into production" | "Provide real-time OEE (Overall Equipment Effectiveness) calculation and historical trend dashboard for the packaging line" |

**Key Points**

- Each scoped use case specifies: the physical scope (which asset/line), the data inputs, the decision or output the twin must produce, and a quantifiable threshold or metric
- A use case that cannot be stated with a specific physical scope and a measurable output is not yet ready for technical design — it requires further elicitation

### Defining Success Metrics

- **Leading vs. lagging indicators** — a twin's direct output (e.g., prediction accuracy, alert lead time) is a leading indicator of technical success; the downstream business outcome (actual downtime reduction, cost savings) is a lagging indicator that may take months to materialize and depends on factors beyond the twin itself (e.g., whether maintenance teams act on its alerts)
- **Baseline establishment** — before the project begins, the current-state metric (existing unplanned downtime hours, current energy consumption, current defect rate) must be measured and documented, since improvement claims are meaningless without a baseline for comparison
- **Explicit failure threshold** — defining not just what success looks like, but what result would indicate the approach is not viable (e.g., "if false-positive alert rate exceeds 20%, the anomaly detection approach requires reconsideration"), preventing a project from continuing indefinitely without a decision checkpoint

### Data Availability Assessment

A use case that is conceptually well-scoped can still be infeasible if the required data does not exist or is not accessible:

```mermaid
flowchart TD
    A[Required Data for Use Case] --> B{Data Currently Collected?}
    B -->|Yes| C{Accessible/Extractable?}
    B -->|No| D[Requires New Sensor Instrumentation]
    C -->|Yes| E{Sufficient Historical Depth?}
    C -->|No| F[Requires Integration Work: API/Historian Access]
    E -->|Yes| G[Proceed to Modeling]
    E -->|No| H[Requires Data Collection Period Before Modeling]
    D --> I[Assess Instrumentation Cost/Feasibility]
    F --> I
    H --> I
    I --> J[Revise Timeline or Scope]
```

- **Data quality audit** — beyond mere availability, assess sampling rate adequacy, missing-data prevalence, sensor calibration status, and label availability (for supervised approaches, whether ground-truth failure/outcome labels actually exist historically)
- **Cold-start problem** — many predictive use cases (failure prediction, anomaly detection) require historical examples of the failure mode itself; if the target asset has never failed in the observed history, the project may need to be rescoped toward a physics-based modeling approach or an extended data-collection phase rather than a purely data-driven one

### Scope Boundary Definition

Explicitly documenting what is **out of scope** is as important as documenting what is in scope, since scope creep is a primary driver of project overrun:

- **Physical scope boundary** — which specific assets, lines, or facilities are included (and explicitly, which are not)
- **Functional scope boundary** — whether the project delivers monitoring only, monitoring plus prediction, or full closed-loop autonomous action — each representing a substantially different engineering and governance burden
- **Integration scope boundary** — which existing systems (ERP, MES, historian) the twin must integrate with in this phase versus a documented future phase
- **Explicit assumptions** — documented assumptions (e.g., "assumes existing SCADA historian data is accurate and does not require independent sensor validation") that, if later proven false, are recognized as a scope change requiring renegotiation rather than silent absorption into the existing timeline

### Requirements Specification Document Structure

A formal requirements specification, even in lightweight form, typically captures:

1. **Problem statement** — the business problem in stakeholder language
2. **Scoped use case(s)** — the specific technical use case(s) derived from the problem statement
3. **Success metrics and baseline** — quantified current state and target state
4. **Data sources and gaps** — what exists, what must be newly collected or integrated
5. **Scope boundaries and explicit exclusions**
6. **Assumptions and constraints** — technical, budgetary, timeline, regulatory
7. **Stakeholder sign-off** — documented agreement from each stakeholder group on the above

### Practical Example: Scoping a Predictive Maintenance Use Case

**Initial stakeholder request:** *"We keep having unexpected breakdowns on the packaging line and it's costing us money. Can you build something with the sensors we already have?"*

**Scoping process output:**

```python
scoped_requirements = {
    "problem_statement": "Unplanned packaging line stoppages causing average "
                          "4.2 hours/month of unplanned downtime (baseline, "
                          "last 12 months)",
    "stakeholders": {
        "operational": "Line supervisors, maintenance technicians",
        "business": "Plant operations manager (budget owner)",
        "technical": "OT team (historian access), IT team (network integration)"
    },
    "scoped_use_case": "Predict conveyor motor bearing failure with minimum "
                        "48-hour lead time using existing vibration and "
                        "current sensors on the packaging line only",
    "success_metrics": {
        "leading": "Bearing failure prediction lead time >= 48 hours, "
                   "false positive rate < 15%",
        "lagging": "Reduce unplanned downtime from 4.2 hrs/month baseline "
                   "(target and timeline confirmed with stakeholders)"
    },
    "data_assessment": {
        "existing": "Vibration sensors (2 years historical data), "
                    "current sensors (2 years historical data)",
        "gaps": "No historical labeled failure events - requires either "
                "retrospective maintenance log correlation or forward "
                "data collection period",
        "resolution": "Correlate existing maintenance work-order logs "
                      "with sensor data retrospectively before committing "
                      "to a purely predictive approach"
    },
    "scope_boundaries": {
        "in_scope": "Packaging line only, monitoring + prediction, "
                    "dashboard + alert output",
        "out_of_scope": "Other production lines (future phase), "
                        "closed-loop autonomous shutdown (not requested, "
                        "safety review would be required if added later)"
    }
}
```

**Output**

This scoping exercise converts a vague complaint into a bounded, measurable, and feasibility-checked project definition — critically surfacing the labeled-failure-data gap *before* modeling work begins, which would otherwise have caused significant wasted effort discovering the same gap mid-project.

### Common Pitfalls

- Accepting a stakeholder's proposed solution (a specific dashboard, a specific algorithm) without eliciting the underlying problem, potentially building the wrong thing well
- Proceeding to technical design before confirming data availability and quality, discovering critical data gaps only after significant engineering investment
- Defining success metrics only in business/lagging terms ("reduce downtime") without a technical/leading metric the engineering team can actually validate against during development
- Failing to document explicit scope exclusions, leading to scope creep as stakeholders assume adjacent capabilities are included
- Skipping stakeholder sign-off on the documented requirements, leading to disputes later about what was actually agreed upon

**Related Topics**

- Stakeholder Interview Techniques for Technical Requirements Elicitation
- OEE (Overall Equipment Effectiveness) as a Standardized Success Metric Framework
- Data Quality Auditing Methodology Before Digital Twin Model Development
- Cold-Start Problem Mitigation in Predictive Maintenance Use Cases
- Writing Formal Requirements Specifications for Industrial Digital Twin Projects