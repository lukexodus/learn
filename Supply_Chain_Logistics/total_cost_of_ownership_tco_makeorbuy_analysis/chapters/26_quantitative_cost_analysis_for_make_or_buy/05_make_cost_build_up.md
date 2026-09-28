## Make Cost Build Up


### Overview

Make Cost Build Up provides the structured, bottom-up methodology for constructing a complete and accurate estimate of the internal "make" alternative's total relevant cost — the counterpart estimation exercise to vendor quote collection on the buy side. Where a buy-side cost is typically obtained as a single negotiated quote from an external party, a make-side cost estimate must be actively assembled component by component, since no external party has already priced the internal option. This topic synthesizes the preceding cost-classification concepts (relevant costs, avoidable fixed costs, opportunity costs) into a single, repeatable build-up procedure specifically for constructing the "make" side of the Incremental Cost Comparison.

Because the make cost estimate is constructed rather than quoted, it is inherently more prone to omission errors (forgetting a genuine cost component) and estimation bias (systematically underestimating effort or overestimating available capacity) than the buy-side figure, making a disciplined, checklist-driven build-up procedure especially valuable.

### Key Points

- **A complete make cost build-up requires systematically walking through every relevant cost category** rather than relying on whatever costs happen to be readily visible in existing accounting reports, since internal costs are often more diffusely distributed across multiple budget lines than a single vendor invoice.
- **Direct costs and indirect/overhead costs must be built up separately**, applying the avoidable/unavoidable distinction rigorously to each before combining them into a total relevant make cost.
- **One-time (non-recurring) costs must be distinguished from ongoing (recurring) costs**, since a build-up that blends the two into a single blended average obscures the true multi-period cost profile needed for accurate Incremental Cost Comparison.
- **Estimation bias is a persistent risk specific to make cost build-up** — internal cost estimates, particularly for internal software or capability development, are well-documented in project management literature as prone to systematic underestimation of effort and timeline relative to actual outcomes. [Inference — the degree and consistency of this underestimation bias varies by organization, project type, and estimation methodology used, and is a widely observed tendency rather than a fixed, universally quantified rate]
- **Contingency and risk buffers** should be explicitly built into the make cost estimate to partially offset this known estimation bias, rather than presenting a single-point estimate as if it carried no uncertainty.

### Make Cost Build-Up Component Checklist

| Cost Category | Recurring or One-Time | Build-Up Method |
| --- | --- | --- |
| Direct labor (avoidable) | Recurring | Headcount × loaded hourly/annual rate × avoidability confirmation |
| Direct materials/consumables | Recurring | Unit consumption rate × unit cost |
| Dedicated equipment/software licenses | Recurring or one-time (purchase) | Lease/subscription cost, or purchase price amortized if relevant to the horizon |
| Avoidable variable overhead | Recurring | Identify specific overhead genuinely tied to and avoidable with this activity (see Avoidable Fixed Costs topic) |
| Opportunity cost of committed capacity | Recurring (for duration of commitment) | Value of next-best forgone alternative use (see Opportunity Cost topic) |
| Initial build/development cost | One-time | Estimated effort (hours/person-months) × loaded rate, plus contingency buffer |
| Training and onboarding cost | One-time (or periodic if turnover is expected) | Estimated hours × loaded rate for staff being trained |
| Ongoing maintenance and support | Recurring | Estimated percentage of initial build effort per period (common industry heuristic ranges exist but vary by domain) [Inference — maintenance-to-build cost ratios vary substantially by software type, complexity, and organization, and any specific percentage should be treated as a rough planning heuristic rather than a precise universal figure] |
| Risk/contingency buffer | Applied to one-time costs primarily | Percentage uplift applied to estimated one-time costs to offset known estimation optimism bias |

### The Build-Up Formula

The total relevant make cost for a given period can be expressed as:

$$C_{\text{make}, t} = L_t + M_t + E_t + OH_{\text{avoidable}, t} + OC_t + B_t \cdot \mathbb{1}[t = t_0] + (1 + r) \cdot B_t \cdot \mathbb{1}[t=t_0]$$

More simply expressed as a sequential build-up:

$$C_{\text{make}, t} = \underbrace{L_t + M_t + E_t}_{\text{avoidable direct costs}} + \underbrace{OH_{\text{avoidable}, t}}_{\text{avoidable overhead}} + \underbrace{OC_t}_{\text{opportunity cost}} + \underbrace{B_t}_{\text{one-time build cost, period 0 only}} \times (1 + r_{\text{contingency}})$$

Where $L_t$, $M_t$, and $E_t$ represent labor, materials, and equipment costs respectively, $OH_{\text{avoidable}, t}$ is genuinely avoidable overhead, $OC_t$ is opportunity cost, $B_t$ is the one-time build cost (applied only in the initial period(s)), and $r_{\text{contingency}}$ is a contingency percentage applied specifically to the more uncertain one-time build estimate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 420" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Make Cost Build-Up Waterfall (svg_diagram)</text>
<rect x="40" y="340" width="70" height="30" fill="#1a7f37" />
<text x="75" y="360" font-size="9" text-anchor="middle" fill="white">Labor</text>
<rect x="115" y="300" width="70" height="70" fill="#2c5f9e" />
<text x="150" y="340" font-size="9" text-anchor="middle" fill="white">Materials</text>
<rect x="190" y="270" width="70" height="100" fill="#b8860b" />
<text x="225" y="320" font-size="9" text-anchor="middle" fill="white">Equipment</text>
<rect x="265" y="240" width="70" height="130" fill="#8e44ad" />
<text x="300" y="305" font-size="9" text-anchor="middle" fill="white">Avoidable OH</text>
<rect x="340" y="180" width="70" height="190" fill="#c0392b" />
<text x="375" y="270" font-size="9" text-anchor="middle" fill="white">Opportunity Cost</text>
<rect x="415" y="100" width="70" height="270" fill="#d35400" />
<text x="450" y="230" font-size="9" text-anchor="middle" fill="white">One-time Build</text>
<rect x="490" y="70" width="70" height="300" fill="#34495e" />
<text x="525" y="220" font-size="9" text-anchor="middle" fill="white">+ Contingency</text>
<line x1="40" y1="380" x2="560" y2="380" stroke="#333" stroke-width="1.5" />
<text x="300" y="400" font-size="12" font-weight="bold" text-anchor="middle">Cumulative Total Relevant Make Cost</text>
</svg>

### Worked Numerical Example

Building an internal document workflow tool over a one-time initial period plus three years of ongoing operation:

**One-time build cost:**

- Estimated development effort: 8 person-months at a loaded rate of $9,000/month = $72,000
- Contingency buffer at 25% (reflecting known optimism bias in internal software effort estimates): $18,000
- Total one-time build cost: $90,000

**Recurring annual costs (Years 1–3):**

- Avoidable maintenance labor: $36,000/year
- Avoidable hosting/infrastructure: $8,000/year
- Opportunity cost of ongoing maintenance developer time (confirmed as constrained, per the preceding topic): $15,000/year
- Total recurring: $59,000/year

| Year | One-Time Cost | Recurring Cost | Total Make Cost |
| --- | --- | --- | --- |
| 1 | $90,000 | $59,000 | $149,000 |
| 2 | — | $59,000 | $59,000 |
| 3 | — | $59,000 | $59,000 |
| **3-Year Total** | **$90,000** | **$177,000** | **$267,000** |

This structured build-up produces a defensible, component-by-component total ready to be placed directly into the Incremental Cost Comparison differential schedule against the corresponding vendor quote, with the one-time and recurring components kept explicitly separate to support accurate multi-period comparison rather than being blended into a single misleading average.

### Worked Example: Government Document Management System

Applying make cost build-up methodology to the workflow/approval routing engine — the platform's primary differentiating, insourced component, per the earlier Strategic Fit chapter:

- **One-time build cost**: Estimated development effort for the initial routing engine (informed by direct code-level investigation of comparable prior systems rather than documentation alone, consistent with the project's stated emphasis on epistemic precision) × loaded developer rate, plus a contingency buffer reflecting the acknowledged tendency for internal software estimates to run over initial projections, particularly for a system encoding nuanced LGU-specific procedural logic likely to surface unanticipated edge cases during implementation.
- **Recurring maintenance cost**: Estimated ongoing developer time to accommodate regulatory and procedural changes, informed by the expected frequency of such changes (a factor directly tied to the Innovation and Knowledge Retention analysis from the Strategic Fit chapter, where this activity's fast-evolving domain was identified as a reason for sustained internal investment).
- **Opportunity cost inclusion**: If the same development team is also responsible for other LGU digital initiatives, the opportunity cost of time committed to this engine (per the preceding topic) must be built into the recurring cost figure, not treated as a free resource merely because salaries are fixed regardless of assignment.
- **Avoidable overhead exclusion**: Any allocated share of general LGU IT department overhead not genuinely tied to and avoidable with this specific activity should be excluded from the build-up, consistent with the Avoidable Fixed Costs framework, even if it appears in departmental accounting reports associated with this system.

### Common Pitfalls

- **Omitting one-time build costs entirely**, particularly training, onboarding, and initial data migration effort, focusing only on ongoing operational cost and thereby understating the true first-period make cost relative to buy.
- **Presenting a single-point estimate without contingency**, especially for novel or complex internal builds, given the well-documented tendency toward optimistic effort estimation in software and capability development.
- **Blending one-time and recurring costs into a single annualized average**, obscuring the true front-loaded cost profile that a proper multi-period Incremental Cost Comparison requires to correctly identify any crossover point between make and buy.
- **Failing to revisit the build-up estimate against actual outcomes** once the make option is implemented, missing an opportunity to calibrate future estimation accuracy and correct for organization-specific optimism bias patterns.

### Mermaid Diagram: Make Cost Build-Up Process

```mermaid
flowchart TD
    A[Identify All Direct Cost Components] --> B[Confirm Avoidability of Each Component]
    B --> C[Estimate Avoidable Overhead per Avoidable Fixed Cost Framework]
    C --> D[Estimate Opportunity Cost of Committed Resources]
    D --> E[Separate One-Time Build Costs from Recurring Operational Costs]
    E --> F[Apply Contingency Buffer to One-Time Cost Estimates]
    F --> G[Assemble Period-by-Period Total Relevant Make Cost]
    G --> H[Feed into Incremental Cost Comparison Schedule]
```

### Conclusion

Make Cost Build Up provides the disciplined, component-by-component procedure for constructing a complete and defensible internal cost estimate, systematically working through direct costs, avoidable overhead, opportunity costs, and clearly separated one-time versus recurring components. Because the make-side estimate must be actively assembled rather than obtained as a single external quote, it carries greater risk of both component omission and systematic optimism bias — particularly for one-time build effort — making explicit contingency buffers and a structured checklist approach essential safeguards. The resulting build-up feeds directly into the Incremental Cost Comparison framework established earlier in this chapter, ensuring the make-side figure entering that comparison reflects the same relevant-cost discipline applied throughout this chapter rather than an unadjusted, potentially incomplete internal estimate.

**Related Topics**

- Relevant Cost Analysis for Make or Buy (Prerequisite Framework)
- Incremental Cost Comparison (Differential Cost Schedule Technique)
- Avoidable Fixed Costs and Overhead Reallocation
- Opportunity Cost of Capacity and Resources
- Buy Cost Build Up and Vendor Quote Normalization
- Estimation Bias and Contingency Planning in Software Development Effort