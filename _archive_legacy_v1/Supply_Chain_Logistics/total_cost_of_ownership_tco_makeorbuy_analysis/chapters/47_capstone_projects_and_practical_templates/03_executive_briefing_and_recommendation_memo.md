## Executive Briefing and Recommendation Memo

### Purpose and Positioning in the Make-or-Buy Workflow

The executive briefing and recommendation memo is the terminal deliverable of a Total Cost of Ownership (TCO) & Make-or-Buy analysis. It translates a multi-year, multi-variable financial model into a decision-ready document for an audience that typically has neither the time nor the inclination to review the underlying spreadsheet. The memo's function is not to display analytical rigor for its own sake — it is to compress that rigor into a defensible recommendation that a senior stakeholder can approve, reject, or escalate within minutes of reading the first page.

**Key Points**

- The memo is a decision instrument, not a report; every section should move the reader toward a yes/no/defer outcome.
- It must stand on its own: a reader who skips the appendices should still be able to make an informed decision from the front page alone.
- It should explicitly reconcile quantitative TCO output with qualitative and strategic factors (e.g., core competency, capacity constraints, strategic flexibility) that a pure discounted cash flow comparison cannot capture.

### Standard Structure

A well-formed memo follows a strict information hierarchy, front-loading the conclusion (the "inverted pyramid" style used in journalism and consulting) rather than building up to it.

1. **Header block** — Title, date, author, distribution list, classification/confidentiality marking, and decision requested (e.g., "Approval requested by [date]").
2. **Executive Summary** (typically 150–250 words) — States the recommendation, the primary quantitative justification, and the decision deadline.
3. **Background and Decision Context** — One paragraph on why this analysis was commissioned (e.g., contract renewal, capacity shortfall, cost pressure).
4. **Scope and Assumptions** — What was and was not included in the TCO boundary (see the companion topic on TCO scope definition), the time horizon, and the discount rate used.
5. **Comparative Financial Summary** — The headline TCO comparison, usually as a table and a single supporting chart.
6. **Sensitivity and Risk Assessment** — How robust the recommendation is to changes in key assumptions.
7. **Qualitative and Strategic Factors** — Non-monetized considerations that inform, temper, or override the pure financial result.
8. **Recommendation and Rationale** — The formal recommendation restated with its supporting logic explicitly laid out.
9. **Implementation Considerations** — High-level transition risks, timeline, and resourcing implications if approved.
10. **Appendices** — Full model outputs, detailed assumptions log, and source data references.

### Executive Summary: Construction Rules

The executive summary is the single highest-leverage paragraph in the document. It should be written last, after the analysis is finalized, but placed first in reading order. It must answer four questions in order:

- **What is being decided?** (e.g., "Whether to continue outsourcing payroll processing or bring it in-house.")
- **What is recommended?** (Make, Buy, or a hybrid/phased approach.)
- **Why, in one sentence, using the dominant quantitative driver?** (e.g., "The buy option carries a 12% lower 5-year TCO, driven primarily by avoided capital expenditure on system licensing.")
- **What is needed from the reader?** (Approval, budget allocation, further discussion.)

A common failure mode is writing an executive summary that recaps methodology rather than delivering a conclusion. Methodology belongs in the scope and assumptions section, not the summary.

### The Comparative Financial Summary Table

This is the evidentiary core of the memo. It should present both options side by side across the same cost categories used in the underlying TCO model, typically organized by cost taxonomy (acquisition, operating, transition, and disposal/exit costs).

| Cost Category | Make (In-House) | Buy (Outsource) | Variance |
| --- | --- | --- | --- |
| Initial capital outlay | $2,400,000 | $150,000 | -$2,250,000 |
| Annual operating cost (avg.) | $680,000 | $920,000 | +$240,000 |
| Transition/implementation cost | $180,000 | $240,000 | +$60,000 |
| Contract/exit costs (Year 5) | — | $95,000 | +$95,000 |
| **5-Year Net Present Value (NPV) of TCO** | **$5,820,000** | **$5,120,000** | **-$700,000** |

The bottom line — typically NPV of TCO, or in some organizations Net Present Cost (NPC) — should be visually distinguished (bold, shaded, or otherwise set apart) since it is the figure most readers will anchor on.

**Example**

A brief narrative paragraph should always accompany the table, since raw numbers rarely speak for themselves to a non-technical reader:

"While the buy option carries higher steady-state annual operating costs (+$240,000/year), the avoided upfront capital outlay of $2.25M drives a net 5-year TCO advantage of $700,000 in favor of outsourcing, equivalent to a 12% reduction relative to the make option."

### Sensitivity and Risk Assessment

Because the recommendation typically rests on assumptions with genuine forecast uncertainty (labor cost escalation, vendor price increases, utilization rates, discount rate selection), the memo should disclose how sensitive the conclusion is to those assumptions rather than presenting a single deterministic output as if it were certain.

Common presentation formats:

- **Tornado diagram** (described narratively or as a simple ranked table when full charting is unavailable) ranking input variables by their impact on the NPV differential.
- **Breakeven analysis** — stating the specific assumption value at which the recommendation would flip (e.g., "The buy recommendation holds as long as the vendor's annual price escalation remains below 6.5%; current contract terms cap escalation at 4%.").
- **Scenario table** — Best case / base case / worst case NPV outcomes for both options.

| Scenario | Make NPV | Buy NPV | Recommendation Holds? |
| --- | --- | --- | --- |
| Best case | $5,400,000 | $4,700,000 | Yes |
| Base case | $5,820,000 | $5,120,000 | Yes |
| Worst case | $6,300,000 | $6,050,000 | Yes (narrow margin) |

[Inference] A recommendation whose ranking does not reverse across the plausible scenario range is generally considered robust; a recommendation that flips under moderate assumption changes should be flagged as marginal and may warrant a phased or reversible decision structure rather than a full commitment.

### Qualitative and Strategic Overlay

TCO output answers "which option costs less," not "which option is strategically correct." The memo must explicitly address factors the financial model cannot monetize reliably:

- **Core competency alignment** — Whether the function is a source of competitive differentiation (favors Make) or a commodity support function (favors Buy).
- **Capacity and scalability** — Whether internal capacity constraints make in-house delivery infeasible regardless of cost.
- **Vendor dependency and lock-in risk** — Switching costs, contract exit terms, and single-source exposure.
- **Intellectual property and data control** — Regulatory or competitive sensitivity of the underlying process or data.
- **Organizational change capacity** — Whether the organization can realistically absorb the transition (relevant to change management planning, covered under workforce reskilling considerations when the decision involves headcount shifts).

A short qualitative scoring matrix (e.g., weighted 1–5 scale across factors) is often included here to make the qualitative reasoning as auditable as the financial reasoning.

### Recommendation and Rationale Section

This section restates the recommendation from the executive summary but now supports it with the full weight of the preceding sections, explicitly reconciling quantitative and qualitative findings. If the two point in different directions (e.g., Buy is cheaper but Make better protects a core competency), the memo must say so directly and explain how the recommendation resolves the tension — silence on a known tension undermines the memo's credibility more than acknowledging it.

**Conclusion**

The strength of an executive briefing is measured by how little additional explanation the reader needs to act. A memo that requires a follow-up meeting to clarify "so what are we actually deciding" has failed at its core function, regardless of how sound the underlying TCO model is.

### Document Flow Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.box{fill:#eef2f7;stroke:#4a5a70;stroke-width:1.5;}
.hd{fill:#4a5a70;}
.t{font-family:sans-serif;font-size:13px;fill:#1a1a1a;}
.tw{font-family:sans-serif;font-size:12px;fill:#ffffff;font-weight:bold;}
.arrow{stroke:#4a5a70;stroke-width:1.5;marker-end:url(#arrow);}
\</style\>
<text x="300" y="20" class="t" font-weight="bold" font-size="14">Executive Briefing Document Flow (svg_diagram)</text>
<rect x="20" y="40" width="180" height="40" class="hd" /><text x="30" y="65" class="tw">Executive Summary</text>
<rect x="240" y="40" width="180" height="40" class="box" /><text x="250" y="65" class="t">Background/Context</text>
<rect x="460" y="40" width="180" height="40" class="box" /><text x="470" y="65" class="t">Scope &amp; Assumptions</text>
<rect x="680" y="40" width="180" height="40" class="box" /><text x="690" y="65" class="t">Financial Summary</text>
<rect x="20" y="140" width="180" height="40" class="box" /><text x="30" y="165" class="t">Sensitivity/Risk</text>
<rect x="240" y="140" width="180" height="40" class="box" /><text x="250" y="165" class="t">Qualitative Factors</text>
<rect x="460" y="140" width="180" height="40" class="hd" /><text x="470" y="165" class="tw">Recommendation</text>
<rect x="680" y="140" width="180" height="40" class="box" /><text x="690" y="165" class="t">Implementation</text>
<rect x="350" y="240" width="220" height="40" class="box" /><text x="360" y="265" class="t">Appendices (full model)</text>
<line x1="200" y1="60" x2="240" y2="60" class="arrow" />
<line x1="420" y1="60" x2="460" y2="60" class="arrow" />
<line x1="640" y1="60" x2="680" y2="60" class="arrow" />
<line x1="770" y1="80" x2="770" y2="140" class="arrow" />
<line x1="680" y1="160" x2="640" y2="160" class="arrow" />
<line x1="420" y1="160" x2="460" y2="160" class="arrow" />
<line x1="200" y1="160" x2="240" y2="160" class="arrow" />
<line x1="550" y1="180" x2="480" y2="240" class="arrow" />
</svg>

### Decision Approval Workflow

```mermaid
flowchart TD
    A[Draft Memo Prepared] --> B[Internal Review: Finance/Analytics]
    B --> C{Recommendation Robust Across Scenarios?}
    C -->|Yes| D[Submit to Executive Sponsor]
    C -->|No, Marginal| E[Add Phased/Reversible Option]
    E --> D
    D --> F{Executive Decision}
    F -->|Approved| G[Proceed to Implementation Planning]
    F -->|Rejected| H[Archive with Rationale]
    F -->|Deferred| I[Schedule Re-Review Date]
```

### Common Pitfalls

- **Burying the recommendation** — placing the conclusion at the end rather than the beginning forces the reader to do synthesis work the memo should have done for them.
- **Omitting the "why not the alternative"** — a strong memo explicitly explains why the rejected option was rejected, not only why the chosen option was chosen.
- **False precision** — presenting NPV figures to the dollar when underlying inputs (e.g., five-year labor cost forecasts) carry substantial uncertainty; rounding to a sensible level of precision preserves credibility.
- **Ignoring the tension between quantitative and qualitative findings** rather than addressing it directly.

**Next Steps**

- Financial Model Appendix Structuring and Documentation Standards
- Discount Rate Selection and Net Present Value Methodology for TCO
- Scenario and Sensitivity Analysis Techniques for Capital Decisions
- Transition and Implementation Planning Templates Following a Make-or-Buy Decision
- Vendor Contract Exit Clause Analysis and Lock-In Risk Assessment
- Stakeholder Communication Plans for Contested or Marginal Recommendations