## Ethics and Integrity in Cost Modeling


### Overview

Ethics and Integrity in Cost Modeling addresses the professional and analytical standards required to ensure that Total Cost of Ownership (TCO) and Make-or-Buy models produce honest, defensible conclusions rather than serving as post-hoc justification for a predetermined outcome. This topic synthesizes and grounds several threads developed elsewhere in this curriculum — cognitive bias, organizational politics, persuasive communication — into an explicit standard of analytical integrity that should govern how a cost model is built, not merely how its conclusions are subsequently communicated.

### Core Concepts

**Analytical Integrity**

The property of a cost model whose structure, assumptions, and conclusions are determined by the genuine evidence and objectives of the analysis, rather than being shaped — consciously or unconsciously — to arrive at a predetermined or politically favored outcome.

**Motivated Reasoning**

A psychological tendency, distinct from but related to the cognitive biases discussed in Cognitive Biases in Cost and Sourcing Decisions, in which an analyst unconsciously seeks out, weighs, and interprets evidence in ways that support a conclusion they are already motivated to reach — often without the analyst's conscious awareness that their reasoning process has been directionally influenced, distinguishing it from deliberate manipulation.

**Analytical Transparency**

The practice of making a model's assumptions, data sources, methodology, and limitations fully visible and available for scrutiny, enabling independent verification and informed disagreement rather than requiring stakeholders to accept conclusions on trust alone.

### Common Integrity Failures in Cost Modeling

**Reverse-Engineering from a Predetermined Conclusion**

- Building or adjusting a model specifically to produce a cost comparison favoring an outcome the analyst or their organization already favors for other reasons (e.g., organizational politics as discussed in Organizational Politics and Incentive Conflicts), rather than allowing the model's structure to be determined by genuine cost drivers.

**Selective Scope or Boundary Definition**

- Defining the system boundary of a TCO or Life Cycle Assessment (see Life Cycle Assessment Integration) narrowly enough to exclude cost categories that would disadvantage a preferred alternative, while including categories that favor it — a subtler and often unintentional version of the boundary-mismatch bias discussed in that topic.

**Asymmetric Rigor Application**

- Applying more skeptical scrutiny, conservative assumptions, or detailed sensitivity analysis to the disfavored alternative while extending more generous assumptions or less scrutiny to the favored one — often occurring gradually and incrementally rather than as a single deliberate choice, making it a form of motivated reasoning rather than necessarily conscious manipulation.

**Cherry-Picked Comparators or Benchmarks**

- Selecting comparator organizations, industry benchmarks, or historical reference points (e.g., for reference class forecasting, as discussed in Anchoring, Optimism Bias, and Escalation of Commitment) that happen to support a preferred conclusion, rather than the most representative or methodologically appropriate comparators available.

**Unstated or Buried Assumptions**

- Embedding consequential assumptions (e.g., a specific discount rate, a specific shadow price, a specific adoption timeline) deep within a model without prominent disclosure, such that a reviewing stakeholder is unlikely to identify and scrutinize the assumption that most drives the model's conclusion.

### Standards and Practices Supporting Integrity

**Explicit Assumption Documentation**

- Maintaining a clear, accessible log of every material assumption embedded in the model, including the rationale for each and, where relevant, the range of alternative values considered — directly supporting the analytical transparency principle and the audience-facing communication practices discussed in Communicating TCO Results Persuasively.

**Independent Review and Challenge**

- Subjecting a cost model to review by parties without a stake in its outcome, structurally paralleling the independent evaluation committees and devil's advocacy techniques discussed in Conflict of Interest and Procurement Integrity and Cognitive Biases in Cost and Sourcing Decisions — independent review is a check against both deliberate manipulation and unconscious motivated reasoning, since the latter is by definition difficult for the affected analyst to self-detect.

**Symmetric Treatment of Alternatives**

- Applying identical rigor, scrutiny, sensitivity analysis, and data quality standards across all Make-or-Buy alternatives being compared — connecting directly to the system-boundary consistency principle discussed in Life Cycle Assessment Integration and the data-quality-disclosure principle discussed in Supply Chain Emissions Accounting.

**Pre-Registration of Methodology**

- Documenting and, where feasible, committing to the analytical methodology, key assumptions, and evaluation criteria before conducting the detailed comparative analysis — reducing the opportunity for the methodology itself to be adjusted mid-process in response to preliminary results that point toward or away from a preferred conclusion, conceptually parallel to pre-registration practices used in scientific research to guard against similar motivated-reasoning risks.

### Integrity Safeguard Framework

```mermaid
flowchart TD
    A[Define Analysis Scope and Methodology] --> B[Pre-Register Key Assumptions Before Detailed Analysis]
    B --> C[Apply Symmetric Rigor Across All Alternatives]
    C --> D[Document All Material Assumptions Explicitly]
    D --> E[Conduct Analysis]
    E --> F[Independent Review by Non-Stakeholder Party]
    F --> G{Asymmetric Treatment or Undisclosed Assumptions Found?}
    G -->|Yes| H[Revise for Symmetric Rigor / Full Disclosure]
    H --> F
    G -->|No| I[Finalize with Transparent Methodology Disclosure]
    I --> J[Present with Explicit Uncertainty per Communicating TCO Results Persuasively]
```

### Distinguishing Motivated Reasoning from Legitimate Analytical Judgment

Every cost model requires genuine analytical judgment — selecting a discount rate, a shadow price, a comparator set, a system boundary — and the exercise of this judgment is not itself an integrity failure. The distinguishing question is whether the judgment was made independently of, and prior to, knowledge of which alternative it would favor, or whether it was selected (consciously or not) because it produced a preferred result. In practice, this distinction is best supported procedurally — through pre-registration, symmetric rigor, and independent review — rather than relying on an analyst's individual self-assessment of their own objectivity, since motivated reasoning is characteristically difficult for the affected individual to detect in themselves.

### Key Points

- **Motivated reasoning is distinct from deliberate fraud or manipulation** in that it typically occurs without the analyst's conscious awareness, making self-policing alone an insufficient safeguard — this is precisely why structural mechanisms (independent review, pre-registration, symmetric rigor requirements) are necessary complements to individual professional integrity rather than substitutes for a trustworthy analyst.
- **Asymmetric rigor is often the most subtle and common integrity failure**, since it can occur gradually through a series of individually reasonable-seeming judgment calls (a slightly more conservative assumption here, a slightly more generous one there) rather than as a single identifiable act of manipulation — systematic, symmetric application of methodology standards is the primary defense.
- **System boundary and scope decisions carry the same integrity risk in general TCO modeling as in the Life Cycle Assessment context** discussed in Life Cycle Assessment Integration — a boundary drawn to exclude an inconvenient cost category is a substantive integrity issue even when it is never explicitly disclosed as a deliberate choice.
- **Analytical transparency and persuasive communication (as discussed in Communicating TCO Results Persuasively) are complementary, not competing, disciplines** — genuine transparency about assumptions and uncertainty, presented clearly and calibrated to the audience, builds durable credibility, whereas persuasive technique used to obscure a lack of underlying analytical integrity is likely to be discovered and to damage credibility more severely than a plainly presented, honest limitation would have.
- Pre-registration of methodology is a strong safeguard against motivated reasoning but requires organizational discipline to implement consistently, since the temptation to adjust methodology after seeing preliminary results is precisely the moment at which pre-registration provides its greatest protective value — and also the moment at which it is most tempting to bypass.

### Example

An analyst tasked with comparing an in-house ("Make") document management system against a vendor platform ("Buy") documents the intended methodology, discount rate, and key assumptions before conducting the detailed comparison, in a memo reviewed by a colleague with no stake in the outcome. Partway through the analysis, preliminary figures suggest the in-house option — which the analyst's own department currently operates — appears less favorable than initially expected. Rather than revisiting the discount rate or narrowing the system boundary to exclude a cost category that disadvantages the in-house option, the analyst adheres to the pre-registered methodology, applies identical sensitivity analysis rigor to both alternatives, and submits the model for independent review before finalizing conclusions. The independent reviewer confirms that the same assumptions and rigor were applied symmetrically to both alternatives, and the final presentation explicitly discloses the key assumptions driving the result, consistent with the transparency principles discussed in Communicating TCO Results Persuasively — preserving the analytical integrity of the conclusion even though it did not favor the analyst's own department.

### Related Topics

- Motivated Reasoning and Unconscious Bias in Professional Judgment
- Pre-Registration Methodology in Analytical and Scientific Practice
- Conflict of Interest and Procurement Integrity
- Organizational Politics and Incentive Conflicts
- Communicating TCO Results Persuasively