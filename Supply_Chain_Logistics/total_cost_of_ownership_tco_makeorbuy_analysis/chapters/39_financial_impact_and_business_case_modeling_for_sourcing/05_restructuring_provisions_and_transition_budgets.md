## Restructuring Provisions and Transition Budgets


### Definition and Scope

Restructuring provisions are the accounting recognition of costs an organization commits to incurring as a direct consequence of a sourcing decision that changes its operating structure — most commonly workforce reductions, facility closures, or contract termination penalties triggered by moving a function from internal delivery to an external vendor. Transition budgets are the practical financial planning counterpart: the funded, managed budget that covers the actual execution of the change, including but not limited to the items formally recognized as restructuring provisions. Distinguishing the two matters because accounting recognition rules determine *when* a cost hits the financial statements, while the transition budget governs *how* the change is actually resourced and delivered.

Scope typically includes:

- Recognition criteria and timing for restructuring provisions under applicable accounting standards
- Workforce-related transition costs (severance, redeployment, retraining)
- Facility and asset-related transition costs (lease exit, asset write-offs)
- Transition budget structuring and governance separate from steady-state operating budgets

### Restructuring Provision Recognition Principles

Under both IFRS (IAS 37) and US GAAP (ASC 420/712), a restructuring provision cannot simply be recognized the moment a sourcing decision is contemplated; recognition requires that specific conditions be met:

- **Constructive obligation**: The organization must have a detailed formal plan and have raised a valid expectation among those affected (e.g., announcing the plan to employees or their representatives) that it will carry out the restructuring — an internal decision alone, without external communication, is generally insufficient to trigger recognition.
- **Specificity of the plan**: The plan must identify the business or part of the business affected, the location and approximate number of employees affected, the expenditures involved, and when the plan will be implemented.
- **Only direct, incremental costs qualify**: Provisions should include only costs that are both directly attributable to the restructuring and not associated with the ongoing activities of the organization (e.g., severance qualifies; costs of retraining continuing staff for new roles generally do not, and should instead be budgeted as a transition cost rather than provisioned).

**Key Points**

- The distinction between "directly attributable and incremental" versus "ongoing activity" costs determines what can be formally provisioned versus what must simply be budgeted as a transition expense; this distinction has real financial statement timing consequences, not merely a labeling difference.
- A sourcing decision that is still under internal evaluation, without a communicated formal plan, generally does not yet meet the recognition threshold, meaning the associated costs remain part of the business case's financial modeling but are not yet a balance sheet provision.

### Recognition Decision Framework

```mermaid
flowchart TD
    A[Sourcing Decision Made] --> B{Detailed Formal Plan Exists?}
    B -- No --> C[Not Yet Recognizable as Provision; Model in Business Case Only]
    B -- Yes --> D{Valid Expectation Raised via Communication?}
    D -- No --> C
    D -- Yes --> E{Cost is Direct and Incremental to Restructuring?}
    E -- No --> F[Budget as Transition Cost, Not a Provision]
    E -- Yes --> G[Recognize as Restructuring Provision]
    G --> H[Record Liability and Corresponding Expense]
```

### Common Transition Cost Categories

| Category | Typically a Provision? | Notes |
| --- | --- | --- |
| Severance/redundancy payments | Yes, once plan is communicated | Amount must be reliably estimable |
| Notice period pay in lieu | Yes, if contractually determined | Jurisdiction-dependent statutory minimums may apply |
| Lease exit/facility closure costs | Yes, for onerous lease provisions | May also require separate onerous contract assessment |
| Asset write-offs/impairment | Handled as impairment, not restructuring provision | Governed by separate impairment accounting guidance |
| Retraining continuing staff | No | Treated as a transition operating cost, not a provision |
| Retention bonuses for staff needed through transition | Generally no, if tied to future service | Recognized over the service period, not as a restructuring provision |
| Vendor onboarding/transition costs | No | These are transition budget items, unrelated to restructuring accounting |

[Inference] The treatment of retention bonuses is a frequent point of technical accounting judgment: because the payment is typically contingent on the employee continuing to work through a future date, it is generally recognized as compensation expense over the future service period rather than provisioned upfront at the restructuring decision date; the specific accounting treatment should be confirmed with the organization's accounting policy function, since judgment can vary by the precise terms of the retention arrangement.

### Building the Transition Budget

A transition budget is broader than the formal restructuring provision and should be constructed as a distinct, governed budget line separate from ongoing operating budgets, since transition activity is temporary and its cost trajectory does not repeat.

**Typical transition budget components**

- Workforce costs: severance, outplacement services, redundancy consultation costs (where legally required)
- Knowledge transfer: documentation of processes, shadowing periods with the incoming vendor, retained subject-matter-expert time
- Dual-running costs: the period where both the internal function and the vendor are operating in parallel to ensure continuity, which by definition means the organization temporarily pays for both
- Program management: dedicated transition management resource, distinct from the steady-state vendor oversight role that follows

**Key Points**

- Dual-running costs are frequently underestimated because they represent a genuinely temporary state that does not appear in either the "before" or "after" steady-state cost model, yet can be one of the largest single transition cost items, particularly for complex system cutovers.
- A transition budget should have its own governance and burn-rate tracking distinct from ongoing operating budgets, since transition spending is time-bound and does not indicate an ongoing cost run-rate.

### Example: Transition Budget for Insourced Function Moving to Outsourced Model

An organization moving a 20-person internal function to an outsourced vendor develops the following transition budget alongside its formal restructuring provision:

**Restructuring provision (recognized upon plan communication)**

- Severance for 12 staff not retained: calculated per employment contract/statutory formula
- Notice period pay in lieu: per jurisdictional requirement

**Transition budget (separate from provision)**

- Outplacement support services for departing staff
- Retention bonus pool for 5 staff needed through the transition cutover (expensed over the service period, not provisioned upfront)
- Three months of dual-running cost: paying both remaining internal staff and the vendor's initial ramp-up fees concurrently
- Dedicated transition program manager for the six-month cutover period
- Knowledge transfer documentation effort, estimated at a fixed number of subject-matter-expert hours

[Inference] The three-month dual-running period in this example is illustrative; actual dual-running duration depends heavily on the complexity of the function being transitioned and the vendor's own onboarding timeline, and should be estimated based on the specific implementation plan rather than assumed as a standard interval.

### Illustration: Restructuring Provision vs. Transition Budget Boundary (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<text x="320" y="30" text-anchor="middle" font-size="16" font-weight="bold">Provision vs. Transition Budget Boundary (svg_diagram)</text>
<rect x="60" y="70" width="230" height="230" fill="#f4cccc" stroke="#990000" stroke-width="2" />
<text x="175" y="95" text-anchor="middle" font-size="13">Restructuring Provision</text>
<text x="175" y="140" text-anchor="middle" font-size="11">Severance</text>
<text x="175" y="165" text-anchor="middle" font-size="11">Notice Pay</text>
<text x="175" y="190" text-anchor="middle" font-size="11">Lease Exit Costs</text>
<rect x="350" y="70" width="230" height="230" fill="#cfe2f3" stroke="#1155cc" stroke-width="2" />
<text x="465" y="95" text-anchor="middle" font-size="13">Transition Budget Only</text>
<text x="465" y="140" text-anchor="middle" font-size="11">Dual-Running Costs</text>
<text x="465" y="165" text-anchor="middle" font-size="11">Retention Bonuses</text>
<text x="465" y="190" text-anchor="middle" font-size="11">Knowledge Transfer</text>
<text x="465" y="215" text-anchor="middle" font-size="11">Program Management</text>
</svg>

### Common Pitfalls

- Recognizing a restructuring provision before a sufficiently detailed and communicated formal plan exists, resulting in premature or non-compliant financial statement recognition
- Including retraining, dual-running, or vendor onboarding costs within the formal restructuring provision when they should be treated as transition budget items under most accounting standards
- Underestimating dual-running costs by failing to account for the period where both the outgoing internal function and incoming vendor are simultaneously funded
- Failing to separately govern and track the transition budget's burn rate, causing it to be conflated with steady-state operating cost run-rate in later financial reporting
- Overlooking jurisdiction-specific statutory consultation or notice period requirements, which can affect both the timing and the amount of severance-related provisions

**Related Topics**

- IAS 37 / ASC 420 Restructuring Recognition Criteria
- Dual-Running Cost Estimation in Transition Planning
- Redundancy Consultation Requirements by Jurisdiction
- Knowledge Transfer and Documentation Planning for Outsourcing Transitions
- Onerous Lease Contract Assessment
- Retention Bonus Structuring During Organizational Transitions