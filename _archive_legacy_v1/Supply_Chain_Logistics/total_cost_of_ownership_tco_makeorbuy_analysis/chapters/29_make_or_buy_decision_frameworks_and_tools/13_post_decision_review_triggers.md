## Post Decision Review Triggers

### Overview

Post-decision review triggers are predefined conditions that mandate a formal re-examination of a prior make-or-buy decision after implementation has begun. Unlike periodic strategic reviews, these triggers are event-driven: a specific threshold breach, risk event, or performance deviation automatically initiates a structured reassessment rather than relying on someone noticing the decision has aged poorly.

### Purpose and Rationale

**Key Points**

- A make-or-buy decision is made under a specific set of assumptions (volume forecasts, supplier cost structure, exchange rates, capacity availability) that decay in accuracy over time.
- Without automatic triggers, flawed decisions persist because no one owns the responsibility to revisit them — this is sometimes called **decision drift** or **sunk-cost inertia**.
- Trigger-based review shifts the burden of proof: instead of requiring someone to justify reopening a decision, the system requires the decision to defend itself once a trigger fires.

### Categories of Review Triggers

#### 1. Financial Variance Triggers

| Trigger | Typical Threshold | Rationale |
| --- | --- | --- |
| Actual unit cost vs. TCO model forecast | > 10-15% unfavorable variance | Original cost assumptions may no longer hold |
| Supplier price increase request | Any formal increase request | Re-validates make-or-buy breakeven point |
| Currency/FX movement (for imported components) | > 8-10% adverse movement, sustained 2+ quarters | Changes landed cost materially |
| Volume deviation from forecast | > 20% above or below forecast | Breakeven volume assumptions invalidated |

**[Inference]** Specific percentage thresholds are illustrative and should be calibrated to the organization's margin sensitivity — a low-margin business may require tighter triggers (e.g., 5%) than a high-margin one.

#### 2. Supply Risk Triggers

- Supplier financial distress signals (credit rating downgrade, late payments to sub-tier suppliers, missed deliveries)
- Single point of failure discovered (e.g., sole-source component with no qualified second source)
- Force majeure event affecting supplier's region or facility
- Supplier ownership change (acquisition, private equity buyout, change of control)
- Capacity constraint at supplier exceeding contracted volume by a defined margin

#### 3. Quality and Performance Triggers

- Defect rate (PPM) exceeding contractual or internal specification limit
- Repeated corrective action requests (CAPAs) without sustained resolution
- Warranty claim rate trending upward over a rolling period (commonly 2-4 consecutive quarters)
- Customer-facing quality escapes traced to the sourced component/service

#### 4. Strategic and Market Triggers

- Entry of a new technology or process that changes the make-or-buy economics (e.g., automation reducing in-house labor cost)
- Competitor vertical integration or divestiture signaling a market structure shift
- Regulatory change affecting tariffs, environmental compliance, or export control classification
- Internal capacity change (new facility opens or existing facility is repurposed, altering internal marginal cost)

#### 5. Contractual Milestone Triggers

- Contract renewal or term expiration approaching (commonly 6-12 months prior)
- Minimum order quantity (MOQ) or volume commitment renegotiation window
- Change-of-scope request from either party

### Trigger Governance Workflow

```mermaid
flowchart TD
    A[Ongoing sourcing arrangement] --> B{Trigger condition monitored}
    B -->|Financial variance exceeds threshold| C[Automatic review initiated]
    B -->|Supply risk event detected| C
    B -->|Quality threshold breached| C
    B -->|Contract milestone approaching| C
    B -->|No trigger fired| A
    C --> D[Review scope defined - full TCO rebuild or targeted variance analysis]
    D --> E[Sourcing committee reassesses under Sourcing Committees and Decision Rights framework]
    E --> F{Decision outcome}
    F -->|Reaffirm current sourcing| A
    F -->|Renegotiate terms| G[Contract amendment]
    F -->|Switch make/buy direction| H[Transition plan initiated]
```

### Monitoring Mechanisms

**Key Points**

- **Dashboard-based monitoring**: automated ERP/procurement system alerts when actual spend, defect rates, or lead times cross configured thresholds.
- **Scheduled checkpoint reviews**: fixed calendar dates (e.g., annual sourcing review) act as a backstop trigger even if no threshold has been breached, catching slow-moving drift that individually stays under threshold.
- **Supplier scorecards**: periodic (often quarterly) composite scoring across cost, quality, delivery, and risk dimensions, with a minimum composite score acting as a trigger.

**[Unverified]** The specific composite scorecard weighting (e.g., 40% cost / 30% quality / 20% delivery / 10% risk) is a common industry pattern but not a universal standard — weighting should reflect the criticality of the sourced item.

### Review Scope Determination

Not every trigger warrants a full TCO model rebuild. Review scope is typically tiered:

| Trigger Severity | Review Scope | Typical Turnaround |
| --- | --- | --- |
| Minor variance (e.g., 10-15% cost drift) | Targeted variance analysis on affected cost category only | 1-2 weeks |
| Moderate (e.g., quality trigger, single supplier risk flag) | Partial TCO refresh + supplier corrective action review | 3-4 weeks |
| Major (e.g., supplier financial distress, sole-source disruption) | Full TCO rebuild + alternative sourcing scan | 6-8 weeks, may include interim risk mitigation |
| Strategic (e.g., new technology shift) | Full make-or-buy re-analysis, cross-functional strategic session | Quarterly planning cycle |

### Example

**Example**

A manufacturer's original make-or-buy TCO model assumed a stable resin price for an outsourced injection-molded component. A financial variance trigger fired when actual resin-driven cost rose 18% over two consecutive quarters, exceeding the 15% threshold. This automatically routed the decision back to the sourcing committee, where a partial TCO refresh revealed that in-house molding capacity (added since the original decision) had since become cost-competitive, prompting a transition plan back to internal production. Without the trigger, the outsourcing arrangement would likely have continued unexamined under its original justification.

### Documentation and Audit Trail

Each triggered review should record:

- Which specific trigger fired and the data supporting it
- The review scope selected and rationale for that scope
- Updated TCO assumptions versus original model
- Final disposition (reaffirm, renegotiate, or switch) and named approver

This creates a traceable link between the original decision (see **Sourcing Committees and Decision Rights**) and its ongoing validation, closing the governance loop rather than treating make-or-buy as a one-time analysis.

### Related Topics

- Supplier scorecard design and composite risk scoring
- TCO model assumption sensitivity analysis
- Contract renewal and renegotiation playbooks
- Dual-sourcing and second-source qualification triggers
- Exit and transition planning for reversing a make-or-buy decision