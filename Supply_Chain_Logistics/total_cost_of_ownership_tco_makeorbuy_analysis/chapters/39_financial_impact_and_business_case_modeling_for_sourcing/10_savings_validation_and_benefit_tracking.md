## Savings Validation and Benefit Tracking


### Definition and Scope

Savings validation and benefit tracking is the post-implementation discipline of measuring whether a sourcing decision's projected financial benefits were actually realized, and establishing the ongoing mechanism to monitor benefit delivery over the life of the arrangement. This closes the loop opened by the business case: a projected savings figure used to justify a sourcing decision is an estimate, not a guarantee, and without a structured validation process, organizations frequently cannot determine whether promised value was actually delivered, partially delivered, or eroded over time by factors the original business case did not anticipate.

Scope typically includes:

- Establishing a validated, agreed baseline against which actual results are measured
- Distinguishing hard (cash-realizable) savings from soft (efficiency/avoidance) savings
- Ongoing benefit tracking governance and reporting cadence
- Handling savings leakage and benefit erosion over the contract lifecycle

### Why Post-Implementation Validation Is a Distinct Discipline

A business case's projected savings are built on assumptions about future costs and vendor performance that were reasonable at the time of approval but are rarely tested against actual outcomes without a deliberate tracking mechanism.

**Key Points**

- Without benefit tracking, an organization has no reliable way to distinguish a sourcing decision that delivered as promised from one that did not, which undermines the credibility of future business cases built by the same team or function.
- Benefit tracking should be planned as part of the original business case, not added afterward, since the tracking mechanism depends on having agreed the baseline and measurement methodology before implementation begins, when both parties are still incentivized to agree on fair terms.

### Hard vs. Soft Savings: A Foundational Distinction

- **Hard savings**: Reductions in actual cash expenditure that can be directly traced in financial records — a lower vendor invoice than the prior internal cost, a headcount reduction reflected in payroll, a terminated lease reflected in reduced rent payments. Hard savings are, in principle, auditable against the general ledger.
- **Soft savings**: Value created through efficiency, risk avoidance, or capacity redeployment that does not directly reduce a specific budget line — for example, staff time freed up for higher-value work, reduced risk of a compliance failure, or improved service quality that avoids a future but uncertain cost. Soft savings are real but inherently harder to validate against financial records, since no invoice or payroll reduction directly evidences them.

**Key Points**

- Business cases and post-implementation reviews should report hard and soft savings separately, never combined into a single blended savings figure, since blending obscures how much of the projected benefit is actually verifiable against financial records versus dependent on assumptions about redeployed value.
- A soft savings claim (e.g., "freed-up staff time worth $200,000") only becomes a hard saving if that freed capacity is actually redeployed to eliminate another cost or generate measurable revenue; absent that redeployment, the soft saving remains a theoretical capacity gain rather than a realized financial benefit.

### Benefit Tracking Framework

```mermaid
flowchart TD
    A[Business Case Approved with Projected Savings] --> B[Agree Validated Baseline Before Go-Live]
    B --> C[Define Measurement Methodology and Data Sources]
    C --> D[Classify Projected Benefits as Hard or Soft]
    D --> E[Establish Tracking Cadence e.g. Quarterly]
    E --> F[Compare Actual Results Against Baseline Each Period]
    F --> G{Actual Savings Match Projection?}
    G -- Yes --> H[Confirm Realization; Continue Tracking]
    G -- No, Shortfall --> I[Root Cause Analysis: Leakage or Flawed Assumption?]
    I --> J[Corrective Action or Business Case Assumption Revision]
    G -- No, Exceeds --> K[Validate Genuine Overperformance vs. Baseline Error]
```

### Establishing a Validated Baseline

The single most common failure point in benefit tracking is a baseline that was not rigorously agreed before implementation, since a baseline set after the fact is vulnerable to being adjusted (consciously or not) to make the actual result look more favorable.

**Key Points**

- The baseline should be formally signed off by both the business case sponsor and an independent finance or audit function before implementation begins, precisely because post-hoc baseline agreement removes the objectivity the comparison depends on.
- A baseline should account for expected cost trends that would have occurred regardless of the sourcing decision (e.g., an already-planned salary increase, or known inflation in a specific cost category), since comparing actual outsourced cost only against a static, non-trended baseline can overstate or understate genuine savings.

### Handling Savings Leakage

Savings leakage refers to the gradual erosion of projected benefits over the life of a sourcing arrangement, arising from causes distinct from the original assumptions being simply wrong at the outset:

| Leakage Source | Description |
| --- | --- |
| Scope creep | Additional services or volume added to the vendor relationship over time without corresponding renegotiation of unit pricing |
| Uncontrolled maverick spend | Departments bypassing the negotiated vendor arrangement, purchasing similar services elsewhere at unfavorable terms |
| Price escalation clauses | Contractual annual increases (e.g., tied to inflation indices) that erode the original savings margin over the contract term |
| Failure to decommission internal capability | Retained internal staff or systems that were assumed to be eliminated in the business case but remain in place, duplicating cost |
| SLA non-compliance costs | Recurring but low-severity SLA breaches that individually seem minor but cumulatively erode net benefit when their internal remediation cost is tallied |

[Inference] Failure to fully decommission internal capability is a frequently observed leakage source specifically because the original business case often assumes a clean cutover, while actual transitions sometimes retain partial internal capability "just in case," and that retained capability is not always subsequently eliminated once confidence in the vendor is established; tracking should explicitly verify decommissioning completion rather than assuming it occurred as planned in the business case.

### Example: Post-Implementation Benefit Tracking for an Outsourced Function

A business case projected $500,000 in annual hard savings from outsourcing a support function, based on eliminating 10 internal FTE positions and their associated overhead.

**Quarter 1 tracking review**

- Actual FTE reduction achieved: 8 of 10 positions eliminated (2 retained temporarily for knowledge transfer, as planned)
- Vendor invoice tracking against baseline: on target
- Interim finding: partial savings shortfall expected in Year 1 due to the planned temporary retention, consistent with the original transition plan rather than indicating a genuine problem

**Quarter 4 tracking review (one year post-implementation)**

- All 10 positions confirmed eliminated; full annualized hard savings run-rate achieved
- However, cumulative actual savings for the year were 12% below the annualized projection due to: a mid-year vendor price escalation clause triggering earlier than the business case's discount-rate assumption anticipated, and two departments identified as continuing to use a legacy alternative vendor for overflow work (maverick spend) rather than routing all volume through the negotiated arrangement

**Corrective action taken**: Maverick spend addressed through a policy reminder and procurement system control restricting purchase order creation for that spend category to the approved vendor; price escalation clause impact fed back into the following year's budget as an accepted, monitored cost driver rather than treated as an anomaly.

[Inference] This pattern — savings substantially realized but falling somewhat short of projection due to a combination of a contractual mechanism (price escalation) and a governance gap (maverick spend) — is a commonly observed outcome in benefit tracking; it illustrates why tracking should extend well beyond the initial go-live period, since some leakage sources only become visible after a full annual cycle. These figures are illustrative and not from a specific benchmarked engagement.

### Illustration: Savings Realization Waterfall (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="30" text-anchor="middle" font-size="16" font-weight="bold">Savings Realization Waterfall (svg_diagram)</text>
<line x1="60" y1="270" x2="600" y2="270" stroke="black" stroke-width="2" />
<rect x="80" y="90" width="90" height="180" fill="#d9ead3" stroke="#38761d" />
<text x="125" y="80" text-anchor="middle" font-size="11">Projected</text>
<text x="125" y="290" text-anchor="middle" font-size="10">\$500K</text>
<rect x="190" y="120" width="90" height="30" fill="#f4cccc" stroke="#990000" />
<text x="235" y="115" text-anchor="middle" font-size="10">Price Escalation</text>
<rect x="300" y="150" width="90" height="30" fill="#f9cb9c" stroke="#b45f06" />
<text x="345" y="145" text-anchor="middle" font-size="10">Maverick Spend</text>
<rect x="410" y="180" width="90" height="90" fill="#cfe2f3" stroke="#1155cc" />
<text x="455" y="170" text-anchor="middle" font-size="11">Actual Realized</text>
<text x="455" y="290" text-anchor="middle" font-size="10">\$440K</text>
</svg>

### Common Pitfalls

- Failing to establish and formally sign off a validated baseline before implementation, leaving the later comparison vulnerable to dispute or perceived bias
- Blending hard and soft savings into a single reported figure, obscuring how much of the claimed benefit is actually verifiable against financial records
- Discontinuing benefit tracking shortly after go-live, missing leakage sources such as price escalation and maverick spend that typically only become visible over a full contract cycle
- Assuming a business case's planned decommissioning of internal capability occurred as designed, without independently verifying actual elimination of the retained cost
- Treating a savings shortfall as evidence the sourcing decision failed, without conducting root cause analysis to distinguish genuine underperformance from expected transition-phase timing effects

**Related Topics**

- Baseline Sign-Off Governance and Independence Requirements
- Maverick Spend Detection and Procurement Control Design
- Price Escalation Clause Modeling in Multi-Year Contracts
- Hard vs. Soft Savings Classification Standards
- Post-Implementation Review Governance Cadence
- Decommissioning Verification for Retained Internal Capability