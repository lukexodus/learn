## Retained Organization Costs


### Definition and Scope

Retained organization costs are the costs of the internal staff, management layers, and organizational infrastructure that a firm must continue to maintain **after** outsourcing a function or activity, in order to manage the supplier relationship, retain critical institutional knowledge, and preserve the organizational capability to oversee, coordinate with, and if necessary reintegrate the outsourced function. This cost category is frequently the most underestimated element of a "buy" or outsourcing decision because organizations commonly assume that transferring an activity to an external supplier eliminates the associated internal headcount and overhead entirely.

**[Confirmed]** In outsourcing and business process management literature, the retained organization is a well-established concept, typically referring to the subset of roles and capabilities that must remain in-house even after a function is outsourced, distinct from both the transferred/eliminated roles and the supplier's own delivery organization.

### Why Full Headcount Elimination Is Rarely Realistic

**Key Points**

- Even when an activity is fully outsourced, the buying organization typically retains responsibility for governance, contract management, quality assurance, strategic decision-making, and integration with adjacent internal processes.
- [Inference] The retained organization tends to be proportionally smaller than the original internal function, but the reduction ratio is highly dependent on the nature of the outsourced activity — a fully commoditized, low-touch service (e.g., basic facilities cleaning) typically requires minimal retained organization, whereas a complex, integrated function (e.g., IT infrastructure or finance and accounting outsourcing) can require a retained organization of 10-20% of the original headcount or more, though such ratios vary substantially by function and should be validated against the specific scope being outsourced rather than assumed universally.
- Retained organization costs are frequently omitted from initial outsourcing business cases because the projected savings calculation is often based on the assumption of full headcount elimination, which overstates the realized savings once the retained organization is accounted for.

### Categories of Retained Organization Roles

#### 1. Governance and Relationship Management

Roles responsible for the overall supplier relationship, contract oversight, and executive-level accountability for the outsourced function's performance.

$$C_{governance\_roles} = \sum_{r=1}^{n} (FTE_r \times W_r)$$

Where $FTE_r$ is the number of full-time-equivalent staff in governance role $r$ and $W_r$ is the fully loaded annual compensation for that role.

#### 2. Demand Management and Service Integration

Roles responsible for translating internal business requirements into service requests directed at the supplier, and integrating the supplier's output back into internal workflows, particularly relevant in IT and business process outsourcing contexts.

$$C_{demand\_mgmt} = FTE_{demand\_mgmt} \times W_{demand\_mgmt\_rate}$$

#### 3. Retained Subject Matter Expertise

Roles retained specifically to preserve institutional knowledge of the process, technology, or domain, both to enable effective oversight of the supplier and to safeguard the organization's ability to reintegrate the function internally if the outsourcing arrangement is terminated.

**[Inference]** This category represents an insurance-like cost against the risk of capability atrophy: if all subject matter expertise is allowed to leave the organization upon outsourcing, the cost and difficulty of switching suppliers or reversing the outsourcing decision later increases substantially, a phenomenon related to the lock-in risk associated with high asset specificity discussed in transaction cost economics.

$$C_{SME\_retention} = FTE_{SME} \times W_{SME\_rate}$$

#### 4. Quality Assurance and Compliance Oversight

Roles responsible for verifying that the supplier's output meets internal quality, regulatory, and compliance requirements — distinct from the supplier's own internal quality processes.

$$C_{QA\_oversight} = FTE_{QA} \times W_{QA\_rate}$$

#### 5. Vendor Performance Analytics and Reporting

Roles or systems dedicated to consolidating, analyzing, and reporting on supplier performance data to internal stakeholders, feeding into the broader monitoring and governance cost categories.

$$C_{analytics} = FTE_{analytics} \times W_{analytics\_rate} + C_{reporting\_systems}$$

#### 6. Redundant Overhead and Facilities

**[Unverified]** In some cases, physical infrastructure, licenses, or systems originally supporting the internal function are not immediately decommissioned upon outsourcing, either due to transition timing, regulatory retention requirements, or contractual wind-down periods — this residual overhead cost is highly situation-specific and should be assessed against the specific transition plan rather than assumed as a standard percentage.

### Aggregate Retained Organization Cost Formula

$$C_{retained,total} = C_{governance\_roles} + C_{demand\_mgmt} + C_{SME\_retention} + C_{QA\_oversight} + C_{analytics} + C_{residual\_overhead}$$

This figure represents an ongoing annual cost that must be added to the external supplier price when calculating the true total cost of the "buy" alternative:

$$C_{buy,fully\_loaded} = P_{external} + C_{retained,total} + TC_{transaction} + C_{qualification,unit} + C_{governance,unit}$$

Where $TC_{transaction}$, $C_{qualification,unit}$, and $C_{governance,unit}$ represent the transaction, qualification, and contract governance cost categories addressed elsewhere in this cost framework.

### Net Savings Calculation Incorporating Retained Organization Cost

A common analytical error in outsourcing business cases is calculating projected savings as simply the difference between the fully loaded internal cost and the external supplier price:

$$\text{Naive Savings} = C_{internal,fully\_loaded} - P_{external} \quad \text{[incorrect if retained org is ignored]}$$

The corrected calculation subtracts the retained organization cost from the naive savings figure:

$$\text{True Net Savings} = (C_{internal,fully\_loaded} - P_{external}) - C_{retained,total}$$

**[Inference]** In cases where the retained organization cost is large relative to the gross savings figure, this correction can substantially reduce or even eliminate the apparent business case for outsourcing, which is why retained organization cost estimation is considered a critical due-diligence step before finalizing a buy decision for a previously internal function.

### Retained Organization Structure Diagram

```mermaid
flowchart TD
    A[Original Internal Function: 100% Headcount] --> B{Outsourcing Decision Executed}
    B --> C[Headcount Transferred or Eliminated]
    B --> D[Retained Organization]
    D --> E[Governance and Relationship Management]
    D --> F[Demand Management and Service Integration]
    D --> G[Retained Subject Matter Expertise]
    D --> H[Quality Assurance and Compliance Oversight]
    D --> I[Vendor Performance Analytics]
    E --> J[Sum: Total Retained Organization Cost]
    F --> J
    G --> J
    H --> J
    I --> J
    J --> K[Add to External Supplier Price]
    K --> L[True Fully Loaded Buy Cost]
```

### Headcount Transition Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Headcount Before and After Outsourcing (svg_diagram)</text>

<text x="180" y="60" text-anchor="middle" font-size="13" font-weight="bold">Before Outsourcing</text>

<rect x="80" y="80" width="200" height="180" fill="`#a8c6d5`" stroke="#333" stroke-width="2" />

<text x="180" y="175" text-anchor="middle" font-size="14">100% Internal Headcount</text>

<text x="580" y="60" text-anchor="middle" font-size="13" font-weight="bold">After Outsourcing</text>

<rect x="480" y="220" width="200" height="40" fill="`#a8d5ba`" stroke="#333" stroke-width="2" />

<text x="580" y="245" text-anchor="middle" font-size="12">Retained Org (~15%)</text>

<rect x="480" y="80" width="200" height="130" fill="none" stroke="#999" stroke-width="1" stroke-dasharray="4,4" />
<text x="580" y="145" text-anchor="middle" font-size="12" fill="#999">Transferred / Eliminated (~85%)</text>
<line x1="290" y1="170" x2="470" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="380" y="290" text-anchor="middle" font-size="11" font-style="italic">Retained percentage varies significantly by function complexity — illustrative only</text>

</svg>

### Worked Example

A firm's internal accounts payable (AP) function has 20 FTEs at a fully loaded cost of $65,000/year each, for a total internal cost of $1,300,000/year. The firm outsources AP processing to a business process outsourcing (BPO) provider quoting $780,000/year.

**Naive savings calculation:**

$$\text{Naive Savings} = 1{,}300{,}000 - 780{,}000 = \$520{,}000$$

However, the firm determines it must retain the following roles:

| Retained Role | FTEs | Fully Loaded Cost | Total |
| --- | --- | --- | --- |
| AP Governance Manager | 1.0 | $95,000 | $95,000 |
| Vendor Performance Analyst | 1.0 | $70,000 | $70,000 |
| QA/Compliance Reviewer | 1.5 | $68,000 | $102,000 |
| Retained SME (escalations) | 1.0 | $65,000 | $65,000 |
| **Total retained organization cost** | **4.5 FTE** |  | **$332,000** |

**True net savings:**

$$\text{True Net Savings} = 520{,}000 - 332{,}000 = \$188{,}000$$

The corrected savings figure ($188,000) is 64% lower than the naively calculated figure ($520,000), illustrating the material impact of properly accounting for retained organization cost in the make-or-buy business case.

### Common Pitfalls

- **Assuming 100% headcount elimination**: Building the outsourcing business case on the assumption that all internal FTEs associated with a function are eliminated, without identifying which roles must be retained for governance, oversight, and knowledge continuity.
- **Underestimating subject matter expertise attrition risk**: [Inference] Allowing all technical or domain expertise to exit the organization at the point of outsourcing can significantly increase the cost and risk of a future insourcing reversal or supplier transition, since the knowledge required to specify, evaluate, and transition the function must then be rebuilt or acquired externally.
- **Treating retained organization cost as temporary/transitional only**: Some retained organization costs (particularly governance and QA oversight) are steady-state costs that persist for the life of the outsourcing arrangement, not a short-term transition cost that disappears after a stabilization period.
- **Failing to revisit retained organization sizing over time**: [Inference] As a supplier relationship matures and processes stabilize, the required retained organization size may change; a static retained organization cost estimate fixed at the outset of the contract may not reflect actual costs incurred in later contract years.

### Next Steps

- Contract Management and Governance Costs
- Search, Negotiation, Monitoring, and Enforcement Costs (Transaction Cost Framework)
- Reintegration and Insourcing Reversal Cost Analysis
- Knowledge Transfer and Institutional Knowledge Retention Strategies
- Total Cost of Ownership (TCO) Net Savings Calculation Methodology
- Organizational Design Models for Outsourced Function Governance