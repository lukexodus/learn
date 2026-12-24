## Presenting Results to Decision Makers

### Definition and Purpose

Presenting results to decision-makers is the final translation step in the Total Cost of Ownership (TCO) modeling process, converting the interpreted and ranked model output into a communication artifact suited to the audience, purpose, and stakes of the decision at hand. This stage is distinct from interpreting and ranking results, which establishes *what conclusion the analysis supports*; presentation is concerned with *how that conclusion is conveyed* so that a decision-maker — who typically was not involved in model construction and may lack technical modeling background — can understand, trust, and act on it appropriately.

A technically excellent TCO model can still fail to influence a decision if its results are presented in a way that obscures the recommendation, overwhelms the audience with unnecessary detail, or fails to address the specific concerns the decision-maker actually holds. Effective presentation is therefore treated as a distinct competency within the TCO methodology, not an afterthought to the analytical work.

### Understanding the Audience

#### Audience Segmentation

Different stakeholders require different levels of detail and different framing of the same underlying analysis.

| Audience | Primary Concern | Appropriate Level of Detail |
| --- | --- | --- |
| Executive/senior decision-maker | Bottom-line recommendation, strategic risk, and confidence level | High-level summary, one clear recommendation, minimal methodology detail |
| Finance/governance reviewer | Methodological rigor, assumption defensibility, compliance with modeling policy | Full assumption register, discount rate justification, sensitivity results |
| Operational stakeholder (e.g., department head affected by the decision) | Practical implementation impact, what changes for their function | Focus on relevant cost elements and operational implications specific to their area |
| Technical/analyst peer | Model construction, validation approach, calculation logic | Full model access, formulas, validation and peer review record |

**Key Points**

- The same analysis should be presentable at multiple levels of granularity; building a single rigid report format for all audiences typically under-serves at least one of them.
- Leading with the recommendation, followed by supporting evidence, is generally more effective for time-constrained executive audiences than a chronological walkthrough of the modeling process.
- Presenting uncertainty honestly (via the materiality band and sensitivity findings established during interpretation) builds long-term credibility, even though it can feel less persuasive than an unqualified single number.

### Structuring the Presentation

#### Recommended Layered Structure

A presentation structure that layers information from most to least aggregated allows each audience segment to engage at their appropriate depth without requiring separate documents:

1. **Executive summary**: recommendation, primary rationale, and confidence level in 3–5 sentences or bullet points
2. **Decision context**: what decision is being supported, the alternatives considered, and the baseline used
3. **Headline comparison**: ranked TCO figures across alternatives, presented visually
4. **Materiality and confidence**: whether the ranking is robust or falls within an uncertainty band, and what that means for the decision
5. **Sensitivity highlights**: the one or two assumptions most capable of changing the outcome
6. **Qualitative/strategic factors**: non-cost considerations that informed or could inform the final recommendation
7. **Methodology appendix**: cost element list, assumption register, discount rate rationale, validation summary — available for governance/finance review without cluttering the primary narrative
8. **Scope and exclusions**: explicit statement of what was and was not included in the analysis

```mermaid
flowchart TD
    A[Executive Summary + Recommendation] --> B[Decision Context]
    B --> C[Headline Comparison: Ranked TCO]
    C --> D{Gap Within Materiality Band?}
    D -->|No: Robust Result| E[State Clear Recommendation with Confidence]
    D -->|Yes: Inconclusive on Cost Alone| F[Present Qualitative Factors as Tiebreaker]
    E --> G[Sensitivity Highlights]
    F --> G
    G --> H[Methodology Appendix for Governance Review]
    H --> I[Scope and Exclusions Disclosure]
```

### Visualizing TCO Results

Visual presentation choices should match the specific comparison being communicated. Common visualization patterns include:

| Visualization | Best Suited For |
| --- | --- |
| Stacked bar chart by cost category | Showing how each alternative's total is composed across cost elements |
| Waterfall chart | Showing how the baseline cost transforms into an alternative's cost through discrete adjustments |
| Tornado chart | Ranking which assumptions have the largest impact on the outcome (from sensitivity analysis) |
| Line chart over time horizon | Showing cumulative cost trajectory across the analysis period, especially when timing of cash flows differs materially between alternatives |
| Range/error-bar chart | Displaying the optimistic-to-pessimistic scenario range for each alternative simultaneously |

**Example**

A stacked bar chart comparing three sourcing alternatives might show each bar's total height as the alternative's TCO, subdivided into color-coded segments for acquisition cost, implementation cost, operating cost, and risk-adjusted contingency — allowing a decision-maker to see at a glance not just which alternative is cheaper, but *why* (e.g., Alternative B has a lower total driven mainly by lower operating cost, despite a higher acquisition cost segment).

### Illustrative Comparison Chart Structure (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 650 320">
<text x="325" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">TCO Comparison by Cost Category (svg_diagram)</text>
<line x1="80" y1="270" x2="600" y2="270" stroke="#333" stroke-width="2" />
<line x1="80" y1="60" x2="80" y2="270" stroke="#333" stroke-width="2" />
<text x="40" y="275" font-size="11" text-anchor="middle">0</text>
<text x="30" y="70" font-size="11" text-anchor="middle">Cost</text>
<rect x="150" y="220" width="90" height="50" fill="#93c5fd" />
<rect x="150" y="170" width="90" height="50" fill="#60a5fa" />
<rect x="150" y="110" width="90" height="60" fill="#2563eb" />
<text x="195" y="290" font-size="12" text-anchor="middle">Make</text>
<rect x="290" y="235" width="90" height="35" fill="#93c5fd" />
<rect x="290" y="190" width="90" height="45" fill="#60a5fa" />
<rect x="290" y="150" width="90" height="40" fill="#2563eb" />
<text x="335" y="290" font-size="12" text-anchor="middle">Buy - Vendor A</text>
<rect x="430" y="230" width="90" height="40" fill="#93c5fd" />
<rect x="430" y="180" width="90" height="50" fill="#60a5fa" />
<rect x="430" y="140" width="90" height="40" fill="#2563eb" />
<text x="475" y="290" font-size="12" text-anchor="middle">Buy - Vendor B</text>
<rect x="560" y="255" width="14" height="14" fill="#93c5fd" />
<text x="580" y="266" font-size="11">Acquisition</text>
<rect x="560" y="235" width="14" height="14" fill="#60a5fa" />
<text x="580" y="246" font-size="11">Operating</text>
<rect x="560" y="215" width="14" height="14" fill="#2563eb" />
<text x="580" y="226" font-size="11">Risk-Adj.</text>
</svg>

### Framing the Recommendation

#### Leading with Confidence Level, Not Just the Number

Consistent with the materiality band concept established during interpretation, a well-framed recommendation states not only which alternative is preferred but how confidently that preference is held:

- **High confidence**: "Vendor A is recommended; its TCO advantage of $320,000 exceeds the model's estimated uncertainty range and is robust across all tested sensitivity scenarios."
- **Qualified confidence**: "Vendor A and Vendor B are cost-equivalent within the model's uncertainty range; the recommendation for Vendor A rests primarily on lower supplier concentration risk, a factor outside the cost model itself."
- **Low confidence / further data needed**: "The current cost data does not yet support a confident recommendation; the ranking is highly sensitive to the finalized vendor contract terms, which are not yet available."

#### Avoiding Common Framing Errors

| Framing Error | Consequence |
| --- | --- |
| Reporting only a single point estimate with no range | Decision-maker cannot assess how much confidence to place in the number |
| Burying the recommendation at the end of a long methodology walkthrough | Time-constrained executives may not reach the actual conclusion |
| Omitting scope exclusions from the summary | Decision-maker may assume the figure is more comprehensive than it is |
| Using excessive technical jargon with a non-technical audience | Recommendation is not understood or is distrusted due to opacity |
| Presenting qualitative factors as an afterthought when they were actually decisive | Obscures the true basis of the recommendation |

### Handling Questions and Challenges

Because a defensible TCO analysis maintains full traceability back through validation, assumption documentation, and cost element scoping, the presenter should be prepared to trace any specific figure back to its source on request. Maintaining the methodology appendix and underlying assumption register readily accessible (rather than only presenting a static summary slide) allows real-time response to stakeholder challenges such as "why is the vendor's escalation rate assumed at 4%?" or "what would happen if volume were 20% higher?" — the latter of which should already be addressed by the sensitivity analysis performed earlier in the process.

### Written vs. Verbal Presentation Considerations

| Format | Strengths | Considerations |
| --- | --- | --- |
| Written report/memo | Full traceability, permanent record, supports governance archive requirements | Risk of being skimmed or not read in full; requires strong executive summary |
| Slide deck presentation | Supports live discussion, visual emphasis on key comparisons | Risk of oversimplification if methodology nuance is dropped entirely |
| Interactive model walkthrough | Allows real-time "what-if" exploration for engaged stakeholders | Requires stakeholder time and some baseline modeling literacy |

[Inference] The optimal mix of these formats depends on organizational norms and the specific decision's stakes; high-stakes or contested decisions generally benefit from combining a written record (for auditability) with a live presentation (for engagement and challenge), though this should be calibrated to the organization's own governance and communication culture rather than treated as a universal rule.

### Archiving the Presented Result

Consistent with the version control and audit trail discipline established throughout the TCO process, the final presented materials — including the executive summary, the ranked comparison, the stated confidence level, and any qualitative factors cited — should be archived alongside the underlying model, assumption register, and peer review record, preserving the complete decision rationale for future reference.

**Next Steps**

- Interpreting and Ranking Results
- Sensitivity Analysis and Scenario Modeling
- Model Validation and Peer Review
- Make-or-Buy Decision Matrix Construction
- Post-Decision Monitoring and Actuals Tracking