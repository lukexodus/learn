## Source to Pay


### Overview

Source to Pay (S2P) is the end-to-end business process framework encompassing the full lifecycle of procurement activity, from initial supplier identification and sourcing strategy through contract negotiation, purchasing execution, and final invoice payment. It extends beyond the transactional Procure-to-Pay (P2P) cycle by incorporating the upstream strategic sourcing and supplier management activities that determine *which* suppliers and terms feed into the transactional purchasing process in the first place.

### Key Points

- Source to Pay is broader than Procure-to-Pay: **P2P begins where S2P's strategic sourcing work ends** — P2P is the transactional execution layer (requisition through payment), while S2P also includes spend analysis, supplier sourcing/selection, and contract negotiation upstream of any individual purchase.
- **Spend analysis** is typically the starting point of the S2P cycle, categorizing historical purchasing data to identify consolidation opportunities, maverick spend, and negotiation leverage before any new sourcing activity begins.
- **Strategic sourcing** (RFI/RFP/RFQ processes, competitive bidding, supplier evaluation) determines which suppliers win business and at what negotiated terms, feeding directly into contract creation.
- **Supplier Relationship Management (SRM)** and ongoing supplier performance monitoring operate continuously alongside the transactional P2P activity, informing future sourcing cycles based on how well existing suppliers are actually performing.
- The contract created during sourcing becomes the governing reference for all downstream transactional activity — pricing, terms, and compliance rules established during sourcing should flow through automatically into catalog pricing, purchase orders, and invoice matching, rather than being renegotiated at each transaction.

### Source to Pay Process Flow

```mermaid
flowchart TD
    A[Spend Analysis - Categorize Historical Purchasing Data] --> B[Sourcing Opportunity Identified]
    B --> C[Category Strategy Developed]
    C --> D[Supplier Identification and Prequalification]
    D --> E[RFI - Request for Information]
    E --> F[RFP/RFQ - Request for Proposal/Quotation]
    F --> G[Supplier Bid Evaluation and Scoring]
    G --> H[Negotiation]
    H --> I[Supplier Selected]
    I --> J[Contract Negotiation and Creation]
    J --> K[Contract Executed - Terms, Pricing, SLAs Defined]
    K --> L[Contract/Pricing Data Loaded into Procurement System]
    L --> M[eProcurement Catalog Updated with Contract Pricing]
    M --> N[Requisition Created Against Contract/Catalog]
    N --> O[Purchase Order Generated]
    O --> P[Goods/Services Received]
    P --> Q[Invoice Received and Three-Way Matched]
    Q --> R[Payment Processed]
    R --> S[Supplier Performance Data Captured]
    S --> T[Supplier Scorecard Updated]
    T --> A
```

### Source to Pay vs. Procure to Pay Scope

| Phase | Source to Pay | Procure to Pay (Subset) |
| --- | --- | --- |
| Spend analysis | Included — foundational starting point | Not included |
| Category strategy development | Included | Not included |
| Supplier sourcing (RFI/RFP/RFQ) | Included | Not included |
| Contract negotiation | Included | Not included |
| Requisitioning | Included | Included |
| Purchase order creation | Included | Included |
| Goods/invoice receipt | Included | Included |
| Three-way match and payment | Included | Included |
| Supplier performance management | Included | Not included (or only marginally) |

### Spend Analysis Mechanics

**Spend Categorization Approach**

Spend is typically classified using a standardized taxonomy (commonly UNSPSC — United Nations Standard Products and Services Code) to enable meaningful cross-supplier and cross-category comparison:

$$\text{Category Spend Concentration} = \frac{\text{Spend with Top N Suppliers in Category}}{\text{Total Category Spend}} \times 100$$

A high concentration ratio might indicate strong existing supplier consolidation (potentially good for negotiating leverage) or risky over-reliance on few suppliers (a supply continuity risk), depending on context — the ratio alone doesn't determine which interpretation applies.

**Maverick Spend Identification**

$$\text{Maverick Spend \%} = \frac{\text{Off-Contract/Non-Preferred Vendor Spend}}{\text{Total Addressable Spend}} \times 100$$

High maverick spend percentages typically indicate either inadequate catalog/contract coverage for a category (a sourcing gap) or poor compliance enforcement in the transactional process (a P2P control gap) — distinguishing between these two root causes determines whether the fix belongs in sourcing or in P2P governance.

### Strategic Sourcing Document Types

| Document | Purpose | Typical Use Case |
| --- | --- | --- |
| RFI (Request for Information) | Gather general supplier capability information | Early-stage market/supplier landscape research |
| RFP (Request for Proposal) | Solicit detailed proposals including approach, methodology, pricing | Complex categories where solution design matters, not just price |
| RFQ (Request for Quotation) | Solicit specific pricing for well-defined, specified goods/services | Commodity or well-specified categories where price is the primary differentiator |
| RFx (generic term) | Umbrella term covering any of the above formal solicitation types | General reference to the sourcing event category |
| Reverse Auction | Real-time competitive online bidding event, suppliers bid downward | Highly commoditized categories with multiple qualified bidders |

### Supplier Evaluation and Scoring

Sourcing decisions typically weigh multiple criteria beyond price alone, often using a weighted scoring model:

$$\text{Total Supplier Score} = \sum_{i=1}^{n} (\text{Criterion}_i \text{ Score} \times \text{Criterion}_i \text{ Weight})$$

| Criterion | Example Weight |
| --- | --- |
| Price/Total Cost of Ownership | 40% |
| Quality/Technical Capability | 25% |
| Delivery Performance/Reliability | 15% |
| Financial Stability | 10% |
| Sustainability/ESG Compliance | 10% |

### Example — Sourcing Event Scoring

A category manager runs an RFP for a packaging materials contract, receiving bids from three suppliers, each scored 1–10 on the weighted criteria above.

| Criterion (Weight) | Supplier A | Supplier B | Supplier C |
| --- | --- | --- | --- |
| Price/TCO (40%) | 8 | 9 | 6 |
| Quality (25%) | 7 | 6 | 9 |
| Delivery (15%) | 8 | 7 | 8 |
| Financial Stability (10%) | 9 | 5 | 8 |
| ESG Compliance (10%) | 6 | 4 | 9 |

**Supplier A total score:**

$$(8 \times 0.40) + (7 \times 0.25) + (8 \times 0.15) + (9 \times 0.10) + (6 \times 0.10) = 3.2 + 1.75 + 1.2 + 0.9 + 0.6 = 7.65$$

**Supplier B total score:**

$$(9 \times 0.40) + (6 \times 0.25) + (7 \times 0.15) + (5 \times 0.10) + (4 \times 0.10) = 3.6 + 1.5 + 1.05 + 0.5 + 0.4 = 7.05$$

**Supplier C total score:**

$$(6 \times 0.40) + (9 \times 0.25) + (8 \times 0.15) + (8 \times 0.10) + (9 \times 0.10) = 2.4 + 2.25 + 1.2 + 0.8 + 0.9 = 7.55$$

Despite Supplier B offering the lowest price (highest price score), the weighted evaluation places Supplier A slightly ahead overall (7.65 vs. 7.55 vs. 7.05), illustrating why a structured weighted scoring approach can surface a different, and often more holistically sound, decision than simply awarding business to the lowest bidder.

### Contract Lifecycle Management (CLM) Integration

- **Contract repository**: a centralized system storing all negotiated contracts, ideally structured (not just scanned PDFs) so that key terms — pricing, renewal dates, volume commitments, SLAs — can be extracted and referenced programmatically by downstream procurement systems.
- **Contract compliance monitoring**: tracking actual purchasing activity against contracted terms to verify negotiated pricing is being correctly applied and volume commitments are being met (relevant to rebate/tier calculations, similar to the rebate mechanics described in Order-to-Cash contexts, but from the buy side).
- **Renewal and expiration alerting**: automated notifications ahead of contract expiration dates, preventing an organization from inadvertently lapsing into non-contracted (and typically less favorable) pricing when a contract quietly expires without renegotiation.

### Supplier Relationship Management (SRM) and Performance Monitoring

**Supplier Scorecard Components**

| Dimension | Example Metrics |
| --- | --- |
| Quality | Defect rate, return rate, quality audit scores |
| Delivery | On-time delivery %, lead time variance |
| Cost | Price competitiveness vs. market, cost reduction contributions |
| Responsiveness | Issue resolution time, communication quality |
| Compliance | Contract adherence, regulatory/certification compliance |

$$\text{On-Time Delivery \%} = \frac{\text{Deliveries Received On or Before Requested Date}}{\text{Total Deliveries}} \times 100$$

Ongoing supplier scorecarding creates the feedback loop back into future sourcing cycles: a supplier with a strong scorecard is more likely to be retained or preferred in the next sourcing event for a related category, while poor performance data provides objective justification for re-sourcing rather than relying on anecdotal impressions.

### Common Implementation Challenges

- **Fragmented systems across the S2P lifecycle**: sourcing/CLM tools, catalog/eProcurement platforms, and core ERP transactional modules are sometimes implemented as disconnected point solutions, requiring significant integration effort to ensure sourcing outcomes (negotiated pricing, preferred suppliers) actually flow through cleanly into transactional P2P execution.
- **Contract-to-catalog data gaps**: negotiated contract terms not being promptly or accurately reflected in catalog pricing, causing requisitioners to see stale pricing and undermining the commercial value of the sourcing effort.
- **Supplier data fragmentation across sourcing and P2P systems**: the same supplier existing as separate, unlinked records in a sourcing/CLM platform versus the ERP vendor master, complicating both compliance tracking and consolidated supplier performance reporting.
- **Category strategy without stakeholder buy-in**: sourcing decisions made in isolation from actual end-user requirements (e.g., selecting a lowest-cost supplier that internal stakeholders find unacceptable on quality or service) risk high maverick spend post-sourcing, as unsatisfied users route around the negotiated contract.

### System Implementation Notes

- **SAP Ariba**: A comprehensive S2P suite covering spend analysis (Ariba Spend Visibility), sourcing (Ariba Sourcing), contract management (Ariba Contracts), and procurement execution (Ariba Buying), integrated with SAP ERP/S4HANA for the transactional P2P layer.
- **Coupa**: Similarly positioned as a unified S2P platform spanning sourcing, contract lifecycle management, and procurement, with strong analytics/spend visibility capabilities often cited as a core differentiator.
- **Oracle Fusion Procurement**: Sourcing and Procurement Contracts modules handle the strategic sourcing and contract layer, integrated with Purchasing and Payables for the transactional execution layer within the same Oracle Cloud suite.
- **Jaggaer, GEP, Zycus**: Dedicated best-of-breed S2P/sourcing platforms often deployed by organizations seeking deeper sourcing/category management capability than a broader ERP suite's native sourcing module provides, frequently integrated back into a separate core ERP for transactional P2P and financial posting. [Inference: this best-of-breed-versus-suite positioning reflects common industry practice and vendor market segmentation rather than a universal architecture requirement for every organization.]

### Conclusion

Source to Pay extends the transactional discipline of Procure-to-Pay backward into the strategic decisions — spend analysis, supplier sourcing, and contract negotiation — that determine the terms and supplier relationships transactional purchasing then executes against. The framework's effectiveness depends on tight integration across its phases: sourcing outcomes must flow cleanly into catalog and contract data, transactional compliance must be monitored against those negotiated terms, and supplier performance data must feed back into future sourcing decisions, closing the loop rather than treating each phase as an isolated activity.

### Related Topics

- Spend Analysis and UNSPSC Category Taxonomy
- Strategic Sourcing (RFI/RFP/RFQ) Process Design
- Contract Lifecycle Management (CLM) and Compliance Monitoring
- Supplier Relationship Management (SRM) and Scorecarding
- Weighted Supplier Evaluation and Total Cost of Ownership (TCO)
- Maverick Spend Root Cause Analysis
- Reverse Auctions and Competitive Bidding Events
- S2P Platform Landscape (Ariba, Coupa, Jaggaer, GEP, Zycus)