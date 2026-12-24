## Avoidable Fixed Costs and Overhead Reallocation


### Overview

Avoidable Fixed Costs and Overhead Reallocation addresses one of the most consistently mishandled elements within Incremental Cost Comparison: the treatment of fixed costs and allocated overhead when an activity is being considered for outsourcing. Because fixed costs by definition do not vary directly with output volume, and because overhead is typically allocated to activities through accounting conventions rather than direct causal measurement, determining which fixed and overhead costs would genuinely disappear (avoidable) versus which would simply be reallocated to remaining activities without any real reduction in total organizational spend (unavoidable) is frequently the single largest source of error in Make-or-Buy cost comparisons.

This topic extends the avoidable/unavoidable distinction introduced in Relevant Cost Analysis into a dedicated, deeper treatment specifically for fixed and overhead costs, because these categories are disproportionately prone to misclassification relative to variable direct costs, which are usually more straightforwardly traceable to a specific activity.

### Key Points

- **Fixed cost avoidability depends on whether the underlying resource can actually be eliminated or redeployed to generate value elsewhere** — not merely on whether the cost is currently associated with the activity on an accounting basis.
- **Allocated overhead is often unavoidable in the short-to-medium term** — general corporate overhead (executive salaries, shared facility costs, enterprise software licenses used across many functions) typically persists at the same total organizational level regardless of any single activity's sourcing decision, even though accounting allocation formulas assign a portion of it to that activity.
- **The "step-fixed" cost pattern** is critical to model correctly — some costs behave as fixed only within a certain volume range and then step up or down at threshold points (e.g., a facility lease that could be terminated only if enough activities are simultaneously outsourced to vacate an entire floor); avoidability of such costs depends on whether the specific decision crosses a relevant threshold.
- **Overhead reallocation does not create real savings** — when a fixed overhead cost is unavoidable and one activity is removed from the cost base, the accounting system simply reallocates that same total overhead across the remaining activities at a higher per-unit rate, which can create a misleading appearance that remaining activities have become more expensive, when in fact total organizational cost is unchanged.
- **Committed versus discretionary fixed costs** matter for avoidability timing — discretionary fixed costs (e.g., a training budget, a renewable annual software subscription) can typically be avoided relatively quickly, while committed fixed costs (e.g., a multi-year facility lease, already-purchased specialized equipment with no resale market) may only become avoidable at contract renewal or asset disposal, not immediately.

### Classifying Fixed and Overhead Costs by Avoidability

| Cost Category | Typical Avoidability | Key Test |
| --- | --- | --- |
| Dedicated activity-specific staff salaries | Avoidable, if genuinely terminated or reassigned to revenue-generating work elsewhere | Would headcount actually be reduced, or merely reassigned within a fixed total headcount budget? |
| Dedicated equipment/software licensed specifically for this activity | Avoidable if cancellable and has no alternative use | Can the license be terminated or the equipment sold/repurposed? |
| Allocated share of general corporate overhead (executive compensation, finance/HR shared services) | Generally unavoidable in the short term | Would total corporate overhead spend actually decrease, or would the same total simply be reallocated across fewer activities? |
| Facility lease (partial floor/space used by this activity) | Avoidable only if the specific decision enables lease reduction or non-renewal | Does removing this activity free enough space to actually reduce total leased square footage, or does the space simply sit idle/get repurposed internally? |
| Already-purchased specialized equipment | Sunk cost; only its disposal/salvage value and ongoing avoidable maintenance are relevant | Is there a genuine resale market, and is ongoing maintenance cost separable from the sunk purchase? |
| Enterprise software license shared across many activities | Generally unavoidable unless license is priced per-seat/per-activity and can be reduced | Does the licensing agreement's pricing structure allow cost reduction proportional to this specific activity's removal? |

### Overhead Reallocation Mechanics

A common accounting pattern illustrates why naive overhead allocation figures mislead Make-or-Buy analysis. Suppose total unavoidable overhead $OH$ is allocated across $n$ activities based on a volume driver (e.g., labor hours):

$$\text{Allocated Overhead per Activity} = \frac{OH}{\sum_{i=1}^{n} V_i} \times V_j$$

Where $V_j$ is activity $j$'s volume of the allocation driver. If activity $j$ is outsourced and removed from the internal cost base while $OH$ itself remains genuinely unchanged (unavoidable), the same total $OH$ is now divided among $n-1$ activities:

$$\text{New Allocated Overhead per Remaining Activity} = \frac{OH}{\sum_{i \neq j} V_i} \times V_i$$

Since the denominator has shrunk while the numerator ($OH$) is unchanged, each remaining activity's allocated overhead rate increases — creating the illusion that removing activity $j$ made the remaining activities more expensive, when in reality total organizational overhead spend is identical to before the decision. This mechanical reallocation effect must be explicitly recognized and excluded from the Make-or-Buy comparison for activity $j$, since it reflects an accounting artifact rather than a genuine cost consequence of the sourcing decision.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Overhead Reallocation Illusion (svg_diagram)</text>

<text x="150" y="60" font-size="13" font-weight="bold" text-anchor="middle">Before Outsourcing</text>

<rect x="50" y="75" width="200" height="50" fill="`#eaf2ff`" stroke="`#2c5f9e`" />

<text x="150" y="105" font-size="11" text-anchor="middle">Total Overhead: $100,000</text>

<rect x="50" y="140" width="60" height="40" fill="#e6ffe9" stroke="#1a7f37" />
<text x="80" y="165" font-size="9" text-anchor="middle">Act. A</text>
<text x="80" y="178" font-size="8" text-anchor="middle">\$33k</text>
<rect x="120" y="140" width="60" height="40" fill="#e6ffe9" stroke="#1a7f37" />
<text x="150" y="165" font-size="9" text-anchor="middle">Act. B</text>
<text x="150" y="178" font-size="8" text-anchor="middle">\$33k</text>
<rect x="190" y="140" width="60" height="40" fill="#ffe6e6" stroke="#c0392b" />
<text x="220" y="165" font-size="9" text-anchor="middle">Act. C</text>
<text x="220" y="178" font-size="8" text-anchor="middle">\$34k</text>
<text x="220" y="200" font-size="9" text-anchor="middle">(outsourced)</text>

<text x="450" y="60" font-size="13" font-weight="bold" text-anchor="middle">After Outsourcing C</text>

<rect x="350" y="75" width="200" height="50" fill="`#eaf2ff`" stroke="`#2c5f9e`" />

<text x="450" y="105" font-size="11" text-anchor="middle">Total Overhead: $100,000</text>

<text x="450" y="120" font-size="9" text-anchor="middle">(UNCHANGED - unavoidable)</text>

<rect x="380" y="140" width="80" height="40" fill="#ffe6e6" stroke="#c0392b" />
<text x="420" y="165" font-size="9" text-anchor="middle">Act. A</text>
<text x="420" y="178" font-size="8" text-anchor="middle">\$50k (was \$33k)</text>
<rect x="470" y="140" width="80" height="40" fill="#ffe6e6" stroke="#c0392b" />
<text x="510" y="165" font-size="9" text-anchor="middle">Act. B</text>
<text x="510" y="178" font-size="8" text-anchor="middle">\$50k (was \$33k)</text>

<text x="450" y="220" font-size="10" text-anchor="middle" font-style="italic">Same total cost, redistributed — not a real saving from Act. C's removal</text>

</svg>

### Worked Numerical Example

An internal team's fully allocated annual cost per financial statements is $500,000, comprising:

- Direct avoidable salaries and consumables: $310,000
- Allocated share of finance/HR shared services overhead: $80,000 (unavoidable — this shared service supports many other departments and its total cost would not change if this one activity were outsourced)
- Allocated share of building lease: $60,000 (unavoidable in the short term — the specific space would sit unused or be repurposed by another department rather than triggering a lease reduction)
- Depreciation on specialized equipment purchased for this activity: $50,000 (sunk; equipment has no resale market and no alternative use)

**Naive comparison** against a vendor quote of $420,000/year might appear to show the internal option is more expensive by $80,000/year, favoring buy.

**Correct avoidable-cost comparison:**

$$\text{Relevant Make Cost} = \$310,000 \text{ (avoidable only)}$$



$$\text{Relevant Buy Cost} = \$420,000$$

Once the $80,000 unavoidable shared-services allocation, $60,000 unavoidable lease allocation, and $50,000 sunk depreciation are correctly excluded, the true relevant comparison shows the internal option costing $310,000 versus the vendor's $420,000 — a $110,000/year advantage in favor of continuing to make internally, the opposite conclusion from the naive fully-allocated comparison.

### Worked Example: Government Document Management System

Applying avoidable fixed cost and overhead analysis to a records/workflow platform's sourcing decisions for a local government unit:

- **Workflow/approval routing engine team**: If the LGU's IT department salaries are allocated across this platform and several other unrelated systems the department maintains, and if outsourcing this specific engine would not result in any actual headcount reduction (since staff would simply be reassigned to other departmental priorities), then the allocated salary overhead attributed to this activity in departmental accounting reports is unavoidable and should be excluded from the Make-or-Buy comparison — only a genuine headcount reduction (if pursued) would make this cost avoidable.
- **Server room / data center facility costs**: If the LGU's on-premises data center houses infrastructure for multiple systems beyond just the document management platform, and migrating this platform's storage to a commodity cloud provider would not by itself allow the LGU to close or downsize the data center (since other systems still require it), then the allocated facility cost attributed to this platform is unavoidable and irrelevant to the storage sourcing decision — only the specific avoidable costs of the servers dedicated exclusively to this platform (power, dedicated hardware maintenance) are relevant.
- **Enterprise software licenses**: If the LGU holds an enterprise-wide license for a database platform used by this system and several others, and the license cost is fixed regardless of how many systems use it (a common enterprise licensing structure), then the portion of that license cost allocated to this specific platform in internal accounting is unavoidable, since discontinuing this one system's use of the database would not reduce the enterprise license fee.
- **Dedicated development hardware**: If specific workstations or development servers were purchased specifically to support this platform's build and could be redeployed or sold if the platform's internal development were discontinued, the ongoing maintenance cost (though not the sunk purchase price) is genuinely avoidable and should be included in the relevant cost comparison.

### Common Pitfalls

- **Using fully-allocated per-unit cost figures directly from financial or management accounting reports** without decomposing them into avoidable and unavoidable components, since these reports are typically designed for financial reporting and performance measurement purposes, not for Make-or-Buy decision support.
- **Assuming all currently-allocated costs would disappear upon outsourcing** — the most common and costly error, systematically overstating the savings from outsourcing by including overhead that would simply be reallocated rather than eliminated.
- **Ignoring step-fixed cost thresholds** — failing to recognize that a facility lease or shared resource might genuinely become avoidable if this decision, combined with other simultaneous or planned outsourcing decisions, crosses a threshold (e.g., vacating enough space to actually downsize a facility), even though it would not be avoidable in isolation.
- **Failing to distinguish committed from discretionary fixed costs** — treating a multi-year lease or long-term contract as immediately avoidable when in fact it can only be avoided at renewal or through a costly early-termination penalty that should itself be included as a relevant transition cost.

### Mermaid Diagram: Fixed Cost and Overhead Avoidability Assessment

```mermaid
flowchart TD
    A[Identify Fixed/Overhead Cost Allocated to Activity] --> B{Would Total Organizational Spend Actually Decrease if Activity is Outsourced?}
    B -- No --> C[Unavoidable: Exclude from Comparison - Reallocation Only]
    B -- Yes --> D{Is Cost Committed or Discretionary?}
    D -- Discretionary --> E[Avoidable Now: Include in Comparison]
    D -- Committed --> F{Contract/Asset Reaches Renewal or Disposal Point?}
    F -- Yes --> G[Avoidable at That Point: Include with Correct Timing]
    F -- No --> H[Unavoidable Until Renewal: Include Only Early-Termination Cost if Pursued]
    C --> I[Compile Final Avoidable Cost Set for Incremental Comparison]
    E --> I
    G --> I
    H --> I
```

### Conclusion

Avoidable Fixed Costs and Overhead Reallocation demands a rigorous, resource-level test for every fixed and overhead cost item before it enters a Make-or-Buy incremental comparison: would total organizational spend genuinely decrease, or would the cost simply be reallocated across remaining activities without any real reduction? Allocated corporate overhead, shared facility costs, and enterprise-wide licenses are frequently unavoidable in the short-to-medium term despite appearing as substantial line items in activity-specific accounting reports, while dedicated, activity-specific fixed costs are more likely to be genuinely avoidable if the underlying resource can be eliminated or redeployed. Correctly applying this distinction — including proper handling of step-fixed cost thresholds and committed-versus-discretionary timing — frequently reverses the conclusion that naive, fully-allocated cost comparisons would otherwise produce.

**Related Topics**

- Relevant Cost Analysis for Make or Buy (Prerequisite Framework)
- Incremental Cost Comparison (Differential Cost Schedule Technique)
- Activity-Based Costing for Make-or-Buy Analysis
- Step-Fixed Cost Modeling and Capacity Threshold Analysis
- Committed versus Discretionary Fixed Cost Classification
- Full Absorption Costing versus Marginal/Differential Costing