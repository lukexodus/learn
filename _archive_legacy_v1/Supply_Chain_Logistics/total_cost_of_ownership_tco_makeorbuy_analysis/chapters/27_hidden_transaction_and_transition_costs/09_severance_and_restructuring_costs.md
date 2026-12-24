## Severance and Restructuring Costs


### Definition and Scope

Severance and restructuring costs are the one-time costs incurred when a make-or-buy decision requires a reduction, reallocation, or reorganization of the internal workforce and associated organizational structure — most commonly when an activity previously performed internally is outsourced (reducing internal headcount), when internal production is consolidated or discontinued in favor of external sourcing, or when a facility, production line, or department is closed as a direct consequence of the make-or-buy decision.

**[Confirmed]** Severance and restructuring costs are a distinct and separately reportable cost category under most accounting standards, including under U.S. GAAP (where restructuring charges are typically governed by guidance on exit or disposal cost obligations) and under International Financial Reporting Standards (IFRS, where such costs generally fall under provisions for restructuring). This means these costs frequently carry specific accounting recognition and disclosure requirements distinct from the operating cost categories discussed elsewhere in the make-or-buy cost framework.

### Relationship to Other Hidden Cost Categories

**Key Points**

- Severance and restructuring costs overlap with, but are distinct from, the workforce transition component discussed under transition and knowledge transfer costs; this category expands that component into a fuller treatment of the direct workforce and facility-related costs of a restructuring event, including the accounting and legal dimensions.
- Unlike retained organization costs (which represent an ongoing cost of the staff who remain after a make-or-buy transition), severance and restructuring costs represent the one-time cost of separating from the staff and infrastructure that do not remain.
- [Inference] The magnitude of severance and restructuring cost is generally proportional to the scale of the internal function being displaced and the applicable labor market and legal environment, meaning a decision to outsource a large, long-tenured internal department typically carries substantially higher severance and restructuring cost exposure than outsourcing a small or recently established function.

### Components of Severance and Restructuring Cost

#### 1. Severance Payments

Direct cash payments made to employees whose positions are eliminated as a result of the make-or-buy decision, typically calculated based on tenure, position level, and applicable severance policy or legal requirement.

$$C_{severance} = \sum_{e=1}^{N} (Tenure_e \times SeveranceRate_e \times Salary_e)$$

Where $N$ is the number of affected employees, and $SeveranceRate_e$ reflects the applicable severance formula (e.g., weeks of pay per year of service) for employee $e$.

**[Unverified]** Statutory minimum severance requirements, notice periods, and collective bargaining agreement provisions vary substantially by jurisdiction and industry, and any specific severance calculation should be verified against current applicable local labor law and any relevant collective agreements rather than assumed from a generic formula.

#### 2. Notice Period and Garden Leave Costs

Cost of continuing to pay affected employees during a statutory or contractual notice period, whether or not the employee continues to perform productive work during that period.

$$C_{notice\_period} = N_{affected} \times W_{avg\_salary} \times T_{notice\_period}$$

#### 3. Outplacement and Career Transition Services

Cost of providing outplacement support, career counseling, resume assistance, and job placement services to affected employees, often offered as part of a severance package to support workforce transition and mitigate reputational risk.

$$C_{outplacement} = N_{affected} \times C_{outplacement\_per\_employee}$$

#### 4. Retention Bonuses for Transition-Critical Staff

Cost of retention incentives paid to key employees whose continued presence is needed to support the transition period (e.g., knowledge transfer, training the incoming party) even though their own position will ultimately be eliminated.

$$C_{retention\_bonus} = N_{retained\_for\_transition} \times C_{retention\_bonus\_per\_employee}$$

**[Inference]** Retention bonuses represent a cost that is specifically incurred because of the transition process itself — without a pending restructuring, this cost would not exist — and are frequently underestimated in initial business cases because the need for transition-period retention incentives is not always anticipated at the point the original make-or-buy decision is made.

#### 5. Facility Closure and Lease Termination Costs

Cost of closing, decommissioning, or terminating the lease on a facility (manufacturing plant, office space, warehouse) that becomes redundant as a direct result of the make-or-buy decision, including any early lease termination penalties.

$$C_{facility\_closure} = C_{lease\_termination\_penalty} + C_{decommissioning} + C_{asset\_disposal\_or\_writedown}$$

#### 6. Asset Impairment and Write-Off

Accounting cost of impairing or writing off equipment, tooling, or other fixed assets that become unusable or of substantially reduced value as a direct consequence of discontinuing internal production.

$$C_{asset\_writeoff} = \sum_{a=1}^{m} (BookValue_a - SalvageValue_a)$$

**[Confirmed]** Asset impairment is typically recognized in financial statements as a non-cash charge when the carrying value of an asset exceeds its recoverable value, and is a standard consideration in restructuring accounting under both GAAP and IFRS frameworks.

#### 7. Pension and Benefits Settlement or Curtailment Costs

**[Unverified]** For organizations with defined-benefit pension plans or other long-term employee benefit obligations, a significant workforce reduction can trigger pension curtailment or settlement accounting, the specific cost impact of which depends heavily on the plan's funded status and applicable actuarial and accounting standards, and should be assessed by qualified actuarial and accounting professionals rather than estimated generically.

#### 8. Legal and Advisory Costs for Restructuring

Cost of legal counsel to ensure compliance with applicable labor law (including collective consultation requirements in some jurisdictions), and cost of restructuring advisory services if external consultants are engaged to design or execute the restructuring plan.

$$C_{legal\_restructuring} = C_{legal\_counsel} + C_{restructuring\_advisory}$$

### Aggregate Severance and Restructuring Cost Formula

$$C_{restructuring,total} = C_{severance} + C_{notice\_period} + C_{outplacement} + C_{retention\_bonus} + C_{facility\_closure} + C_{asset\_writeoff} + C_{pension\_settlement} + C_{legal\_restructuring}$$

This is typically a one-time cost recognized at or near the point of the make-or-buy transition decision, and should be incorporated into the total cost of ownership comparison either as an upfront cash outflow in a net present value analysis or amortized over an initial period for internal management reporting purposes.

$$NPV_{adjustment} = -\frac{C_{restructuring,total}}{(1+r)^{0}}$$

Where the restructuring cost is typically treated as occurring at or near time zero (the point of transition) in a discounted cash flow comparison between the make and buy alternatives, consistent with standard capital budgeting treatment of upfront transition-related outflows.

### Restructuring Cost as a Barrier to Decision Reversal

**[Inference]** Because severance and restructuring costs are frequently substantial and largely irrecoverable once incurred (severance payments made, facilities closed, assets disposed of), they function as a significant switching cost that increases the effective cost of reversing a make-or-buy decision. This dynamic is conceptually related to the sunk cost and asset specificity considerations discussed elsewhere in transaction cost economics: an organization that outsources a function and undergoes a full restructuring event faces a materially higher cost to reinsource that function later than if it had never restructured, because the workforce, physical infrastructure, and institutional knowledge base would need to be substantially rebuilt.

### Restructuring Cost Timeline and Recognition

```mermaid
flowchart TD
    A[Make-or-Buy Decision Requires Workforce/Facility Reduction] --> B[Restructuring Plan Developed]
    B --> C[Legal Review: Notice Requirements, Consultation Obligations]
    C --> D[Employee Notification and Notice Period Begins]
    D --> E[Retention Bonus Arrangements for Transition-Critical Staff]
    D --> F[Outplacement Services Offered to Affected Employees]
    D --> G[Severance Payment Calculation and Disbursement]
    B --> H[Facility Closure / Lease Termination Process]
    H --> I[Asset Disposal or Write-Off Assessment]
    G --> J[Restructuring Charge Recognized in Financial Statements]
    I --> J
    J --> K[Restructuring Cost Incorporated into Make-or-Buy NPV Comparison]
```

### Restructuring Cost Composition (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Restructuring Cost Composition (svg_diagram)</text>
<rect x="60" y="60" width="600" height="40" fill="#e57373" stroke="#333" />
<text x="360" y="85" text-anchor="middle" font-size="12">Severance Payments</text>
<rect x="60" y="105" width="450" height="30" fill="#f0b27a" stroke="#333" />
<text x="285" y="125" text-anchor="middle" font-size="11">Notice Period Costs</text>
<rect x="60" y="140" width="200" height="30" fill="#f5d76e" stroke="#333" />
<text x="160" y="160" text-anchor="middle" font-size="11">Outplacement</text>
<rect x="60" y="175" width="150" height="30" fill="#a8d5ba" stroke="#333" />
<text x="135" y="195" text-anchor="middle" font-size="10">Retention Bonuses</text>
<rect x="60" y="210" width="350" height="30" fill="#a8c6d5" stroke="#333" />
<text x="235" y="230" text-anchor="middle" font-size="11">Facility Closure / Lease Termination</text>
<rect x="60" y="245" width="280" height="30" fill="#c9a8d5" stroke="#333" />
<text x="200" y="265" text-anchor="middle" font-size="11">Asset Impairment / Write-Off</text>
<rect x="60" y="280" width="180" height="30" fill="#cccccc" stroke="#333" />
<text x="150" y="300" text-anchor="middle" font-size="11">Legal / Advisory</text>
</svg>

### Worked Example

A firm decides to discontinue an internal manufacturing line of 35 employees and outsource the corresponding production to an external supplier.

| Component | Amount |
| --- | --- |
| Severance payments (35 employees, avg. 2 weeks/year tenure, avg. 8 years, avg. $1,800/week) | $806,400 |
| Notice period costs (6-week statutory notice, all 35 employees) | $226,800 |
| Outplacement services (35 employees at $2,500 each) | $87,500 |
| Retention bonuses (5 key staff retained 4 months for transition support, $8,000 each) | $40,000 |
| Facility lease early termination penalty | $150,000 |
| Equipment write-off (book value less salvage value) | $95,000 |
| Legal and restructuring advisory fees | $45,000 |
| **Total restructuring cost** | **$1,450,700** |

This one-time cost of $1,450,700 must be weighed against the projected ongoing annual savings from the outsourcing arrangement to determine the payback period and net present value of the make-or-buy transition:

$$\text{Payback Period (years)} = \frac{C_{restructuring,total}}{\text{Annual Net Savings}}$$

If the projected annual net savings from outsourcing (after accounting for retained organization, coordination, quality oversight, and other hidden costs addressed elsewhere in this framework) is $450,000/year, the simple payback period is:

$$\text{Payback Period} = \frac{1{,}450{,}700}{450{,}000} \approx 3.2 \text{ years}$$

### Common Pitfalls

- **Excluding restructuring cost from the make-or-buy net present value analysis**: Evaluating projected annual savings without weighing them against the substantial one-time restructuring outlay overstates the near-term attractiveness of an outsourcing decision and can produce a misleadingly short apparent payback period.
- **Underestimating jurisdiction-specific severance and notice obligations**: Applying a generic or assumed severance formula rather than verifying actual statutory minimums, collective bargaining requirements, and notice period obligations in the relevant jurisdiction can lead to significant unanticipated cost exposure or legal liability.
- **Failing to budget retention bonuses for transition-critical staff**: Not anticipating the need to retain key departing employees temporarily to support knowledge transfer can result in a poorly executed transition or the unplanned cost of emergency retention incentives negotiated under time pressure.
- **Treating asset write-offs as a non-cash accounting formality with no decision relevance**: While asset impairment is a non-cash charge, it reflects genuine economic value destruction (assets that could have been sold, redeployed, or continued generating value) and should be weighed as a real cost of the restructuring decision, not dismissed because no cash changes hands at the point of recognition.

### Next Steps

- Transition and Knowledge Transfer Costs
- Retained Organization Costs
- Net Present Value (NPV) and Payback Period Analysis for Make-or-Buy Transitions
- Asset Impairment and Write-Off Accounting Treatment (GAAP/IFRS)
- Labor Law Compliance in Workforce Restructuring Across Jurisdictions
- Total Cost of Ownership (TCO) Aggregation Across Hidden Cost Categories