## Vendor Quotations and Requests for Information

### Definition and Purpose

Vendor quotations and Requests for Information (RFIs) are structured mechanisms for eliciting cost and capability data directly from external suppliers to populate the "buy" side of a Total Cost of Ownership (TCO) model. While external data sources and benchmarks covered vendor pricing as one category among several external inputs, this topic addresses the specific process of designing, issuing, and interpreting vendor-originated data collection instruments — a distinct discipline because vendor responses are elicited (shaped by how the request is structured) rather than merely observed, unlike a published benchmark or historical actual.

The central methodological challenge is that vendor responses are inherently self-interested: a vendor's quoted price and represented terms are constructed to win the engagement, not to provide the most complete or comparable cost picture. Well-designed RFIs and quotation requests exist specifically to counteract this by structuring the request so that vendors are compelled to disclose the full cost picture needed for a fair TCO comparison, rather than only the headline figures.

### RFI vs. Formal Quotation: Distinguishing Instruments

| Instrument | Purpose | Typical Stage of Use |
| --- | --- | --- |
| Request for Information (RFI) | Broad, exploratory data gathering on vendor capability, general pricing structure, and market landscape | Early-stage, when scoping alternatives before formal sourcing |
| Request for Quotation (RFQ) | Structured request for specific, itemized pricing against a defined scope | Once scope is well-defined and comparable pricing is needed |
| Request for Proposal (RFP) | Comprehensive request combining pricing, technical approach, and qualitative evaluation criteria | Formal competitive sourcing processes, often required by procurement policy above a spend threshold |
| Informal vendor quote | Ad hoc pricing provided without a structured request process | Lower-stakes or preliminary estimates; carries the least structural protection against incomplete disclosure |

**Key Points**

- An informal quote obtained without a structured request format is the most vulnerable to the asymmetric scrutiny bias identified in common modeling errors, since it places the burden of completeness entirely on the vendor's own initiative.
- The rigor of the request instrument should scale with the materiality of the decision — a low-value, low-risk purchase may reasonably rely on an informal quote, while a multi-year outsourcing decision warrants a structured RFQ or RFP.
- Every vendor request should be designed with the eventual normalization requirements in mind, so that responses can be directly compared against the "make" alternative and against competing vendors without requiring extensive follow-up clarification.

### Designing a TCO-Complete Vendor Request

The core design principle is to structure the request so that its response format mirrors the cost element list used in the internal ("make") analysis, preventing vendors from presenting only favorable headline figures while omitting cost elements that would otherwise surface in a complete comparison.

#### Standard Elements to Request

| Request Element | Purpose | Common Vendor Omission if Not Explicitly Requested |
| --- | --- | --- |
| Itemized base pricing | Establishes the core comparable cost | Bundling into a single opaque figure |
| Volume-tiered pricing | Reveals how cost scales with usage | Providing only a single-volume reference price |
| Contractual escalation/price-increase terms | Reveals long-term cost growth trajectory | Presenting only the first-year price |
| Implementation/onboarding/transition costs | Reveals one-time costs not part of steady-state pricing | Omitting or minimizing setup costs in initial discussions |
| Minimum commitments and overage terms | Reveals cost exposure if usage varies from projections | Silence on what happens outside modeled assumptions |
| Contract exit/termination terms and penalties | Reveals switching cost risk (a common hidden cost) | Rarely volunteered without explicit request |
| Support/maintenance tier options and pricing | Reveals ongoing cost beyond the base service | Quoting only the minimum support tier |
| Service Level Agreement (SLA) terms and associated penalty/credit structure | Informs risk-adjusted costing | Vague or unquantified service commitments |
| References/case studies with comparable scope | Supports validation of claimed performance and cost figures | Selective, favorable-only references |

#### Structuring the Request Document

```mermaid
flowchart TD
    A[Define Internal Cost Element List for the Decision] --> B[Mirror Cost Elements into Vendor Request Structure]
    B --> C[Draft Standardized Pricing Response Template]
    C --> D[Include Explicit Escalation and Contract Term Questions]
    D --> E[Include Explicit Exit/Termination Term Questions]
    E --> F[Distribute Identical Request to All Candidate Vendors]
    F --> G[Receive Vendor Responses]
    G --> H{Response Complete Against Template?}
    H -->|No| I[Issue Follow-Up Clarification Request]
    H -->|Yes| J[Extract Data into Data Requirements Matrix]
    I --> J
    J --> K[Populate Assumption Register with Vendor-Sourced Values]
    K --> L[Proceed to Normalization Against Make Alternative]
```

**Example**

A company evaluating outsourcing its IT help desk function might issue an RFQ requiring vendors to respond using a standardized pricing template rather than free-form proposals:

| Line Item | Vendor A Response | Vendor B Response |
| --- | --- | --- |
| Base per-agent monthly fee | $4,200 | $3,900 |
| Volume discount threshold | 5% at 10+ agents | None offered |
| Annual price escalation clause | 3% fixed | CPI + 1%, uncapped |
| Onboarding/knowledge transfer fee | $25,000 one-time | $40,000 one-time |
| After-hours support surcharge | Included | +20% |
| Minimum contract term | 2 years | 3 years |
| Early termination penalty | 3 months' fees | 6 months' fees |

Without a structured template requiring each of these specific fields, Vendor B's lower headline base fee ($3,900 vs. $4,200) might appear favorable in an unstructured comparison, while the standardized template reveals that Vendor B's uncapped escalation clause, after-hours surcharge, longer minimum term, and steeper termination penalty could result in a materially higher total cost over the actual analysis horizon — precisely the kind of disparity the normalization principles applied later in the model are designed to catch, but which can only be caught if the underlying data was collected completely in the first place.

### Evaluating Vendor Response Reliability

Vendor-provided data warrants a distinct confidence assessment relative to other external sources, reflecting its inherent commercial framing:

| Reliability Indicator | Higher Confidence | Lower Confidence |
| --- | --- | --- |
| Response format | Complete, itemized response to a standardized template | Free-form narrative response omitting requested detail |
| Consistency across sections | Pricing consistent with stated scope and terms elsewhere in the response | Internal inconsistencies between pricing and stated terms |
| Willingness to provide contractual detail | Provides specific, binding contract language for escalation/termination terms | Vague or verbally stated terms not reflected in writing |
| Competitive context | Multiple vendors responding to the same structured request, allowing cross-comparison | Single-source quote with no competitive benchmark |
| Reference verification | References independently contactable and scope-comparable | No references provided or references not comparable in scope |

[Inference] The degree of skepticism warranted toward any single vendor's figures depends on the specific market and procurement context; highly competitive markets with multiple credible bidders generally produce more reliable pricing signals through competitive tension than a sole-source or limited-competition scenario, though this should be assessed case by case rather than assumed.

### Handling Incomplete or Evasive Responses

When a vendor does not fully complete a structured request, this is itself informative data rather than simply a gap to route around:

| Response Pattern | Interpretation | Recommended Action |
| --- | --- | --- |
| Omits requested escalation terms | May indicate an unfavorable clause the vendor prefers not to highlight | Explicit follow-up request; document non-response if unresolved |
| Provides only a range instead of a specific figure | May reflect genuine scope uncertainty or unwillingness to commit | Request the basis for the range; treat with lower confidence in the model |
| Declines to provide termination terms without a signed agreement | Common commercial practice | Request non-binding indicative terms for modeling purposes; flag as provisional in the assumption register |
| Response contains pricing not matching the requested template structure | May indicate an attempt to obscure comparability | Request resubmission in the standard format; treat inconsistent initial figures with caution |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Accepting an informal, unstructured quote for a material decision | Vendor discloses only favorable headline figures, omitting hidden costs |
| Sending different request formats to different vendors | Breaks comparability, undermining fair ranking across alternatives |
| Not explicitly requesting escalation and termination terms | Understates long-term "buy" cost and switching cost risk |
| Treating a vendor's first quote as final without a formal RFQ/RFP process | Forgoes competitive pressure that improves both pricing and disclosure completeness |
| Failing to document vendor responses as "vendor-provided" with appropriate confidence caveats | Later reviewers may mistake vendor claims for independently verified figures |
| Not following up on incomplete responses | Leaves material cost elements unpopulated or based on assumption rather than actual vendor terms |

### Relationship to Downstream Stages

Every data point obtained through a vendor quotation or RFI response should be entered into the assumption register with its source explicitly labeled as vendor-provided, together with the response date and any follow-up clarifications received, consistent with the documentation discipline established during assumption documentation. This labeling is essential input to the normalization process, where vendor-sourced "buy" figures must be checked against the same completeness and symmetry standards applied to internally derived "make" figures, and to model validation, where a peer reviewer should specifically assess whether vendor data was elicited through a sufficiently rigorous request process given the decision's materiality.

**Related Topics**

- External Data Sources and Benchmarks
- Data Requirements Planning
- Normalizing Alternatives for Fair Comparison
- Documenting Assumptions
- Common Modeling Errors and Biases
- Make-or-Buy Decision Matrix Construction