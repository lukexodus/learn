## Requests for Information, Quotation, and Proposal


### Overview

Requests for Information (RFI), Requests for Quotation (RFQ), and Requests for Proposal (RFP) — collectively often abbreviated **RFx** — are the standard structured documents through which an organization formally engages the supplier market once requirements have been defined (see **Requirements Definition and Specification Writing**) and a sourcing strategy has been selected (see **Sourcing Strategy Development**). Each document type serves a distinct purpose in the buy process and is suited to different stages of market engagement and different category characteristics.

### Definitions and Core Distinctions

**Key Points**

- **Request for Information (RFI)**: a preliminary, exploratory document used to gather general information about potential suppliers' capabilities, market offerings, and qualifications — typically not intended to produce a binding price or commitment, but rather to inform subsequent sourcing strategy and narrow the field of potential suppliers before a more formal competitive process.
- **Request for Quotation (RFQ)**: a document used when requirements are well-defined and standardized, requesting suppliers to provide pricing for a clearly specified good or service — RFQs are most appropriate when the primary differentiator among suppliers is price, since the specification leaves little room for solution variation.
- **Request for Proposal (RFP)**: a document used when the buying organization seeks not only pricing but also a proposed approach, solution design, or methodology from suppliers — appropriate when requirements involve genuine solution complexity, multiple valid technical approaches, or significant service/quality differentiation beyond price alone.

### Comparative Framework

| Dimension | RFI | RFQ | RFP |
| --- | --- | --- | --- |
| Primary purpose | Market/capability exploration | Price comparison on defined specification | Solution/approach evaluation plus pricing |
| Typical specification maturity | Requirements may still be evolving | Requirements fully defined and standardized | Requirements defined at functional/performance level, solution approach open |
| Binding commitment expected from supplier | Generally non-binding | Often treated as a binding quotation | Often binding but subject to negotiation |
| Evaluation basis | Qualitative capability assessment | Primarily price, sometimes with basic qualification screening | Multi-criteria: technical approach, price, qualifications, often weighted |
| Typical category fit (per positioning framework) | Any category during market exploration, particularly bottleneck/strategic categories new to the organization | Leverage and non-critical categories with standardized specifications | Strategic and complex leverage categories requiring solution differentiation |
| Process duration | Shorter, exploratory | Shorter to moderate | Longer, given proposal complexity and evaluation depth |

### Illustrative Sequencing and Decision Logic

```mermaid
flowchart TD
    A[Sourcing strategy defined per Sourcing Strategy Development] --> B{Is supplier market/capability landscape well understood?}
    B -->|No, exploratory market scan needed| C[Issue RFI to gather market intelligence]
    C --> D[Narrow supplier field, refine requirements based on RFI responses]
    B -->|Yes, market landscape well understood| D
    D --> E{Is specification fully standardized with price as primary differentiator?}
    E -->|Yes| F[Issue RFQ]
    E -->|No, solution approach or quality differentiation matters| G[Issue RFP]
    F --> H[Evaluate quotations primarily on price and basic qualification]
    G --> I[Evaluate proposals on weighted multi-criteria basis]
    H --> J[Supplier selection and contract negotiation]
    I --> J
```

### RFI Best Practices

**Key Points**

- RFIs should be framed as genuine information-gathering exercises rather than disguised competitive bids — suppliers responding to an RFI generally expect it to inform, not immediately determine, a sourcing decision, and treating RFI responses as de facto binding proposals can damage supplier trust and discourage full participation in future RFI processes.
- RFI content typically includes: general company/capability questions, relevant experience and reference requests, high-level solution approach or capability descriptions, and rough order-of-magnitude cost indicators (explicitly distinguished from binding pricing).
- RFI outcomes commonly inform decisions about **which suppliers to invite** into a subsequent limited RFQ/RFP competition, directly connecting to the competitive approach decisions described in **Sourcing Strategy Development**.

### RFQ Best Practices

**Key Points**

- RFQs depend heavily on requirements-definition quality (see **Requirements Definition and Specification Writing**): because RFQs assume standardized, well-understood specifications, any ambiguity in the underlying specification will manifest as inconsistent or non-comparable supplier quotations.
- RFQ evaluation should extend beyond raw price to include basic supplier qualification screening (financial stability, capacity to deliver required volume, compliance certifications) even though price typically remains the primary differentiator — a lowest-price quotation from a supplier that cannot reliably deliver introduces risk the RFQ process should screen for, not ignore.
- RFQs are well-suited to categories positioned as "leverage" or "non-critical" under a supply positioning framework (see **Sourcing Strategy Development**), where the supplier market is deep, specifications are standardized, and price competition is the primary value-capture mechanism.

### RFP Best Practices

**Key Points**

- RFP evaluation criteria and their relative weighting should be defined and, where feasible, communicated to suppliers **before** proposals are received, ensuring transparent and defensible evaluation and reducing the risk of criteria being adjusted post hoc to favor a particular outcome.
- A common RFP evaluation structure separates **technical/qualitative scoring** (solution approach, qualifications, references, methodology) from **commercial/price scoring**, often weighted according to the category's strategic importance — higher-strategic-importance categories typically weight technical/qualitative factors more heavily relative to price than lower-strategic-importance categories.
- RFPs should explicitly specify the proposal format and required content structure to enable fair, consistent comparison across suppliers — unstructured or inconsistently formatted proposals are substantially harder to evaluate objectively and can introduce evaluator bias toward more polished but not necessarily substantively superior proposals.
- Given the greater complexity and negotiation potential inherent in RFP responses, organizations should anticipate a subsequent **best-and-final-offer (BAFO)** or negotiation round with shortlisted suppliers rather than treating the initial RFP response as final and binding without further discussion.

### Common Failure Modes Across RFx Processes

**Example**

A company issued an RFQ for a complex IT systems integration project, treating it as a standardized specification when the underlying technical approach actually required significant supplier judgment and solution design variation. Because the RFQ format assumed price comparability against an identical scope, the resulting quotations reflected fundamentally different technical approaches and implicit scope assumptions that were not apparent from the price comparison alone, leading to a selection decision based on an artificially simplified price comparison that did not account for materially different solution quality and completeness — a scenario better suited to an RFP structure with weighted technical evaluation criteria than the RFQ format that was actually used.

Other common failure modes:

- **Mismatched document type to category characteristics**: using an RFQ for a category requiring genuine solution differentiation, or conversely using a full RFP process for a simple, standardized purchase where the added process time and complexity are not justified.
- **Evaluation criteria drift**: failing to apply the stated evaluation methodology consistently, or adjusting criteria after proposals are received in ways that appear to favor a predetermined outcome, creating legal and relationship risk, particularly in public-sector or highly regulated procurement contexts.
- **Insufficient supplier qualification screening in RFQ processes**: focusing exclusively on price without adequate screening of supplier capability/financial stability, increasing the risk that supply-risk triggers (see **Post Decision Review Triggers**) will fire shortly after contract award.
- **RFI treated as binding**: using RFI responses to make a final sourcing decision without a subsequent formal competitive process, undermining the RFI's exploratory purpose and potentially exposing the organization to claims of an unfair or non-transparent process, particularly relevant in public-sector procurement.

### Governance Considerations

The choice of RFx document type and the resulting supplier selection outcome should be subject to the governance principles established in **Sourcing Committees and Decision Rights** — particularly for RFPs involving significant spend or strategic categories, where the evaluation methodology, scoring weights, and final selection rationale should be documented and reviewable, supporting both internal governance and, where applicable, external audit or dispute-resolution requirements.

### Example

**Example**

A company sourcing standardized packaging materials — a well-specified, commoditized, high-volume category — issues an RFQ to a pre-qualified pool of suppliers, evaluating quotations primarily on unit price with a baseline qualification screen for quality certification and delivery capacity. For a separate, more complex sourcing need involving a new enterprise software implementation, the same company first issues an RFI to a broader set of potential vendors to understand the current market landscape and capability options, then narrows to a shortlist and issues a full RFP with weighted technical and commercial evaluation criteria, recognizing that solution approach and implementation methodology differences among vendors were far more consequential to the eventual outcome than price differences alone — illustrating how document type selection should track the category's specification maturity and solution-differentiation characteristics rather than defaulting to a single standard process across all sourcing categories.

### Related Topics

- Weighted scoring rubric design for RFP technical and commercial evaluation
- Best-and-final-offer (BAFO) negotiation process design
- Supplier qualification screening criteria for RFQ processes
- Public-sector procurement transparency and evaluation defensibility requirements
- RFx document type selection aligned to supply positioning framework