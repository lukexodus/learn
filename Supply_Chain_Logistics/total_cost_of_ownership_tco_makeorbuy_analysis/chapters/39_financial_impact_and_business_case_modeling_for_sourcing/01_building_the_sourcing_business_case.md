## Building the Sourcing Business Case


### Definition and Scope

A sourcing business case is the structured analytical document that translates a make-or-buy or vendor-selection recommendation into a decision-ready package for organizational approval. It consolidates Total Cost of Ownership analysis, risk assessment, and strategic rationale into a form that governance bodies (executive committees, boards, or in regulated sectors, supervisory reviewers) can evaluate and approve. Unlike a standalone TCO calculation, a business case must address *why now*, *why this option*, and *what happens if we do nothing*, framing the sourcing decision within the organization's broader financial and strategic planning cycle.

Scope typically includes:

- Problem/opportunity statement and current-state baseline
- Options analysis (make, buy, hybrid, status quo)
- Financial modeling (TCO, ROI, payback period, NPV)
- Risk assessment and mitigation planning
- Implementation roadmap and governance/approval requirements

### Core Structure of a Sourcing Business Case

While formats vary by organization, most sourcing business cases follow a common structural logic:

```mermaid
flowchart TD
    A[Executive Summary] --> B[Current State / Problem Statement]
    B --> C[Options Considered]
    C --> D[Financial Analysis per Option]
    D --> E[Risk Assessment per Option]
    E --> F[Recommended Option with Rationale]
    F --> G[Implementation Plan and Timeline]
    G --> H[Governance and Approval Requirements]
    H --> I[Success Metrics / Post-Implementation Review Plan]
```

**Key Points**

- The Executive Summary is written last but placed first, since decision-makers frequently read only this section before deciding whether to engage with the full document.
- A credible business case always presents the status quo ("do nothing") as an explicit option with its own cost trajectory, not merely as an implicit baseline, since regulators and auditors increasingly expect this comparison to be documented rather than assumed.

### Financial Modeling Components

A rigorous sourcing business case typically layers several distinct financial lenses rather than relying on a single metric:

- **Total Cost of Ownership (TCO)**: The full multi-year cost of each option, including acquisition, transition, operating, and exit costs, as covered in prior TCO analysis.
- **Return on Investment (ROI)**: Expressed as a ratio or percentage, comparing net benefit to the investment required.

$$ROI = \frac{\text{Net Benefit} - \text{Total Investment}}{\text{Total Investment}} \times 100\%$$

- **Payback Period**: The time required for cumulative savings or benefits to equal the initial investment, particularly relevant when transition costs are front-loaded (common in outsourcing arrangements with significant onboarding investment).

$$\text{Payback Period} = \frac{\text{Initial Investment}}{\text{Annual Net Cash Flow}}$$

- **Net Present Value (NPV)**: Discounts future cash flows to present-day value, accounting for the time value of money across a multi-year comparison horizon.

$$NPV = \sum_{t=0}^{n} \frac{CF_t}{(1+r)^t}$$

Where $CF_t$ is the net cash flow in period $t$, $r$ is the discount rate, and $n$ is the analysis horizon in years.

[Inference] The choice of discount rate $r$ materially affects which option appears favorable under NPV analysis, particularly when comparing a high-upfront-cost "make" option against a lower-upfront, higher-recurring-cost "buy" option; organizations typically use their weighted average cost of capital or a treasury-specified hurdle rate, and the specific rate should be sourced from internal finance policy rather than assumed.

### Example: Business Case Financial Summary Table

A hypothetical three-year comparison for outsourcing a support function, illustrating how these metrics are typically presented side by side:

| Metric | Option A: Status Quo (Make) | Option B: Outsource (Buy) |
| --- | --- | --- |
| Year 0 investment | $0 | $250,000 (transition cost) |
| Year 1 net cost | $400,000 | $310,000 |
| Year 2 net cost | $410,000 | $300,000 |
| Year 3 net cost | $420,000 | $295,000 |
| 3-year TCO | $1,230,000 | $1,155,000 |
| Payback period | N/A | ~2.8 years |
| 3-year NPV (at 8% discount rate) | -$1,057,000 | -$1,021,000 |

[Inference] In this illustrative example, Option B shows a lower 3-year TCO and a less negative NPV, which would typically favor the buy decision on financial grounds alone; a complete business case would still weigh this against the qualitative risk factors (vendor dependency, transition risk, quality control) covered elsewhere in the document before finalizing a recommendation. These figures are illustrative and do not represent benchmarked industry costs.

### Risk Assessment Integration

A business case should quantify risk exposure alongside cost, typically through a risk-adjusted view rather than treating risk as a purely narrative section:

- **Risk-adjusted cost**: Applying a probability-weighted cost to identified risks (e.g., a 15% probability of a 6-month implementation delay, costed at the daily rate of the delay) rather than listing risks without financial translation.
- **Sensitivity analysis**: Testing how the recommended option's financial advantage holds up under varied assumptions (e.g., vendor price increases of 10% in year 2, or a 20% higher-than-estimated internal transition cost).
- **Break-even analysis**: Identifying the volume or cost threshold at which the recommended option's advantage disappears, giving decision-makers a concrete sense of the margin of safety in the recommendation.

**Key Points**

- A business case that presents only a single-point financial estimate without sensitivity analysis is more vulnerable to being invalidated by a single incorrect assumption; presenting a range strengthens the credibility of the recommendation.
- Risk-adjusted cost calculations should be shown as a supplement to, not a replacement for, the raw TCO figures, so reviewers can see both the base case and the risk adjustment separately.

### Illustration: Business Case Approval Flow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="30" text-anchor="middle" font-size="16" font-weight="bold">Business Case Approval Flow (svg_diagram)</text>
<rect x="40" y="70" width="130" height="60" fill="#d9ead3" stroke="#38761d" />
<text x="105" y="105" text-anchor="middle" font-size="12">Draft &amp; Analyst</text>
<text x="105" y="120" text-anchor="middle" font-size="12">Review</text>
<rect x="220" y="70" width="130" height="60" fill="#fff2cc" stroke="#bf9000" />
<text x="285" y="105" text-anchor="middle" font-size="12">Finance</text>
<text x="285" y="120" text-anchor="middle" font-size="12">Validation</text>
<rect x="400" y="70" width="130" height="60" fill="#f9cb9c" stroke="#b45f06" />
<text x="465" y="105" text-anchor="middle" font-size="12">Risk/Compliance</text>
<text x="465" y="120" text-anchor="middle" font-size="12">Sign-off</text>
<rect x="220" y="200" width="130" height="60" fill="#f4cccc" stroke="#990000" />
<text x="285" y="235" text-anchor="middle" font-size="12">Executive/Board</text>
<text x="285" y="250" text-anchor="middle" font-size="12">Approval</text>
<line x1="170" y1="100" x2="220" y2="100" stroke="black" stroke-width="2" />
<line x1="350" y1="100" x2="400" y2="100" stroke="black" stroke-width="2" />
<line x1="465" y1="130" x2="285" y2="200" stroke="black" stroke-width="2" />
</svg>

### Common Pitfalls

- Omitting the status quo as an explicit, costed option, which weakens the credibility of the recommendation and can draw scrutiny from financial reviewers
- Presenting a single-point cost estimate without sensitivity analysis, leaving the recommendation vulnerable to a single incorrect input assumption
- Failing to align the business case's financial horizon with the actual contract term being proposed, which can distort ROI and payback period comparisons
- Treating the business case as a one-time document rather than a baseline for the post-implementation review that should measure actual results against projected figures
- Underrepresenting transition and exit costs relative to recurring operating costs, especially for outsourcing options with complex onboarding

**Related Topics**

- Sensitivity Analysis and Scenario Modeling Techniques
- Net Present Value and Discount Rate Selection in Capital Planning
- Post-Implementation Review and Benefits Realization Tracking
- Risk-Adjusted Cost Modeling
- Governance Structures for Sourcing Decision Approval
- Break-Even Analysis in Outsourcing Contracts