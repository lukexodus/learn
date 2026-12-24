## Sourcing Event Design Using TCO

### Overview

Sourcing Event Design Using TCO is the practice of structuring a competitive sourcing process — an RFI, RFP, RFQ, or e-auction — so that suppliers are evaluated and compared on a Total Cost of Ownership (TCO) basis from the outset, rather than defaulting to price-only bid comparison after proposals are received. This requires deliberate design decisions made *before* the event is launched: which cost elements suppliers must disclose, how those elements will be scored, and how the evaluation will translate into an award decision. A sourcing event designed without TCO considerations built in typically cannot be retrofitted into a rigorous TCO comparison after the fact, since suppliers will not have submitted the data needed to support one.

### Why TCO Must Be Designed Into the Event, Not Applied After

**Key Points**

- If a Request for Proposal (RFP) only asks suppliers for a unit price, the resulting bids cannot be meaningfully compared on TCO — the necessary cost, quality, and delivery performance data was never requested.
- Retrofitting TCO analysis onto price-only bid responses requires the buyer to estimate missing cost components independently, introducing more uncertainty than if suppliers had been asked to provide the data directly.
- A well-designed sourcing event builds TCO evaluation criteria into the solicitation document itself, ensuring apples-to-apples comparability across bidders on every relevant cost dimension.
- [Confirmed] Designing evaluation criteria before solicitation, rather than after receiving proposals, is a standard principle in structured procurement and is closely tied to the governance requirements discussed under Best Value Evaluation.

### Core Design Components of a TCO-Based Sourcing Event

#### 1. Define the TCO Cost Model Structure Before Solicitation

Establish the specific cost categories the sourcing event will evaluate, drawn from the Total Cost of Acquisition Components and ongoing ownership cost structure relevant to the category:

- Base price/unit cost
- Implementation/onboarding cost
- Ongoing maintenance/support cost
- Quality/defect-related cost assumptions
- Delivery/lead-time performance requirements
- End-of-life/disposal or contract exit cost
- Payment terms

#### 2. Design the Request for Proposal (RFP) to Require Structured Cost Data

Rather than requesting a single lump-sum price, the RFP should require suppliers to submit a structured cost breakdown aligned to the pre-defined TCO model, directly enabling the Cost Breakdown Analysis of Supplier Quotes to be performed consistently across all bidders.

#### 3. Define Non-Price Evaluation Criteria and Weights in Advance

Where qualitative factors (technical approach, past performance, risk) will be blended with quantitative TCO data — as in a Best Value Evaluation approach — the specific criteria and weights should be published or at least finalized internally before proposals are received, to avoid the appearance of tailoring criteria to favor a predetermined outcome.

#### 4. Build in Mechanisms to Validate Supplier-Submitted Cost Data

Design the event to include reference checks, historical performance data requests, or a right to conduct a cost/pricing data review, so that supplier-submitted TCO inputs (e.g., defect rate claims, delivery performance claims) are not accepted purely at face value.

#### 5. Specify the Evaluation and Scoring Methodology

Determine in advance how TCO components will be combined into a final comparison — whether through a Multi-Criteria Decision Analysis method such as a Weighted Sum Model, a full Total Cost of Acquisition roll-up, or a hybrid Best Value Evaluation trade-off framework.

### Sourcing Event Design Process

```mermaid
flowchart TD
    A[Complete Category Classification via Kraljic Matrix] --> B[Define TCO Cost Model Structure for the Category]
    B --> C[Design RFP/RFQ to Request Structured Cost Breakdown Data]
    C --> D[Define Non-Price Evaluation Criteria and Weights]
    D --> E[Define Evaluation and Scoring Methodology]
    E --> F[Publish Solicitation to Qualified Suppliers]
    F --> G[Receive Supplier Proposals with Structured Cost Data]
    G --> H[Validate Submitted Data: References, Historical Performance]
    H --> I[Apply Evaluation Methodology to Calculate Total Cost/Value per Supplier]
    I --> J[Rank Suppliers and Conduct Trade-off Analysis]
    J --> K[Select Award Recipient and Document Rationale]
```

### RFP Structure Template for TCO-Based Sourcing

| RFP Section | TCO-Relevant Content Requested |
| --- | --- |
| Pricing Schedule | Itemized cost breakdown: base price, implementation, training, ongoing support/maintenance (not a single lump sum) |
| Technical Proposal | Solution approach, implementation timeline, integration requirements |
| Past Performance | References with quantifiable delivery performance (OTIF rate) and quality performance (defect/return rate) history |
| Risk and Contingency | Supplier's own risk mitigation approach, business continuity plans, financial stability disclosure |
| Payment Terms | Proposed payment schedule and any early-payment discount or extended-term options |
| Service Level Commitments | Proposed SLA terms for delivery, quality, and support responsiveness, with associated remedies |

### Worked Example: Designing a Sourcing Event for a Strategic Category Item

**Example**

An organization is running a sourcing event for a custom equipment fabrication category, classified as a Strategic item under the Kraljic Portfolio Matrix. The event is designed as follows:

**Pre-Solicitation Design Decisions**:

- TCO cost model includes: base fabrication price, tooling/setup cost, delivery performance requirements (target OTIF ≥ 95%), defect rate ceiling (≤ 1.5%), and a 3-year support/spare-parts commitment.
- Evaluation weighting (Best Value approach): Price/TCO 45%, Technical Approach 25%, Past Performance 20%, Risk/Financial Stability 10%.
- RFP requires itemized cost breakdown (materials, labor, overhead, profit) per the Cost Breakdown Analysis structure, enabling a Should-Cost Modeling comparison against each bid.

**Bids Received and Evaluated**:

| Supplier | Base Price (3-yr volume) | Should-Cost Gap | Historical OTIF | Historical Defect Rate | Technical Score |
| --- | --- | --- | --- | --- | --- |
| Supplier P | $412,000 | +$38,000 (above should-cost) | 91% | 2.8% | 78/100 |
| Supplier Q | $445,000 | +$12,000 | 98% | 0.9% | 92/100 |
| Supplier R | $398,000 | +$51,000 | 85% | 3.4% | 70/100 |

**Output**

Because the sourcing event was designed to require structured cost breakdown and historical performance data upfront, the evaluation team can immediately see that Supplier R's lowest nominal price ($398,000) corresponds to the *largest* should-cost gap (+$51,000) and the weakest delivery and quality performance history — informing a much richer conversation than price alone would allow. Supplier Q, despite the highest nominal price, shows the smallest should-cost gap, the strongest technical score, and superior historical performance, positioning it as the likely best-value award recommendation once quality-adjusted and delivery-adjusted cost impacts (per Quality, Inspection, and Rejection Costs and Supplier Performance and Delivery Reliability Costs methodology) are folded into the full evaluation.

[Inference] This evaluation was only possible because the RFP explicitly required itemized cost breakdown and historical performance data submission at the outset — had the solicitation requested only a total price, this level of comparative insight would not have been available for the award decision.

### Sourcing Event Formats and TCO Applicability

| Event Format | TCO Design Considerations |
| --- | --- |
| Request for Information (RFI) | Used to gather preliminary market and capability data; can include early cost-driver questions to inform later RFP cost model design |
| Request for Proposal (RFP) | Primary vehicle for structured cost breakdown and Best Value trade-off evaluation; most suited to complex, Strategic-category sourcing |
| Request for Quotation (RFQ) | Typically simpler, price-focused; TCO elements can still be incorporated for Leverage-category items (e.g., requiring freight terms and defect rate disclosure alongside price) |
| Reverse (e-)Auction | Price-focused dynamic bidding mechanism; less naturally suited to full TCO evaluation unless pre-qualification has already screened for acceptable quality/delivery thresholds, with the auction focused specifically on price among pre-qualified bidders |

### Common Pitfalls

- **Requesting only a lump-sum price in the RFP**: The single most common design failure — without structured cost data submission requirements, no meaningful TCO comparison can be performed after proposals are received.
- **Defining evaluation weights after seeing proposals**: Establishing or adjusting non-price criteria weights only after reviewing submitted bids undermines the defensibility of the evaluation and risks the appearance of favoritism.
- **Failing to validate supplier-submitted performance claims**: Accepting supplier-reported defect rates or delivery performance without reference checks or historical verification can result in a TCO comparison built on unreliable input data.
- **Using a sourcing event format mismatched to category complexity**: Running a simple RFQ or reverse auction for a genuinely Strategic, high-complexity category forfeits the opportunity to gather the structured cost and performance data such categories warrant.
- **Overloading the RFP with excessive data requests for Leverage/Non-Critical items**: Requiring the full structured cost breakdown and performance documentation appropriate for Strategic items in a low-value, low-risk sourcing event creates unnecessary supplier and buyer administrative burden disproportionate to the category's value.

**Conclusion**

Sourcing Event Design Using TCO ensures that the data needed for a rigorous, multi-dimensional supplier comparison is built into the solicitation process from the start, rather than attempted retroactively on price-only bid responses. By defining the TCO cost model, structuring RFP cost breakdown requirements, establishing evaluation weights in advance, and validating supplier-submitted performance data, procurement organizations can run sourcing events — appropriately scaled to each category's Kraljic classification — that produce genuinely comparable, defensible, and value-optimized award decisions.

**Related Topics**

- Kraljic Portfolio and Category Strategy
- Best Value Evaluation
- Cost Breakdown Analysis of Supplier Quotes
- Should-Cost Modeling
- Supplier Comparison Using TCO
- Contract Pricing Structures and Their Cost Impact