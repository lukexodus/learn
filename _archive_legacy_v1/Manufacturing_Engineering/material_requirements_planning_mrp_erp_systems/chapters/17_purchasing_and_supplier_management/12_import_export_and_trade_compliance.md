## Import, Export, and Trade Compliance


### Definition and Purpose

Import, Export, and Trade Compliance encompasses the regulatory frameworks, documentation requirements, and control processes governing the cross-border movement of goods, technology, and services. Within Purchasing and Supplier Management, trade compliance determines the legal feasibility, cost structure, and lead time reliability of international sourcing decisions — non-compliance carries material financial penalty, shipment seizure, and legal risk, making it a hard constraint on global sourcing strategy rather than a peripheral administrative concern.

### Core Regulatory Domains

**Import Compliance**

Governs goods entering a country, primarily concerned with correct classification, valuation, and duty/tax assessment.

**Export Compliance**

Governs goods, technology, and technical data leaving a country, primarily concerned with preventing transfer to restricted destinations, entities, or end-uses (particularly for dual-use or military-relevant technology).

**Sanctions and Restricted Party Screening**

Cuts across both import and export: prohibits or restricts transactions with specific countries, entities, or individuals designated by regulatory authorities (e.g., OFAC in the U.S., EU sanctions lists, UN Security Council sanctions).

### Harmonized System (HS) Classification

**Definition:** An internationally standardized numerical classification system (maintained by the World Customs Organization) used to categorize traded products, forming the basis for duty rate determination, trade statistics, and regulatory control applicability.

**Structure**

- **HS Code (6 digits):** Internationally standardized at the 6-digit level across all participating countries
- **National Tariff Extensions (8–10 digits):** Country-specific extensions beyond the 6-digit international standard (e.g., HTS in the U.S., CN in the EU) determining exact duty rates

**Example:** HS Code 8471.30 covers portable automatic data processing machines weighing not more than 10 kg — the specific duty rate applied depends on the importing country's national tariff schedule extension and any applicable trade agreement preferences.

**Key Points**

- Incorrect HS classification is among the most common sources of customs delay, duty overpayment/underpayment penalty, and audit exposure — classification should be treated as a controlled, auditable process rather than an ad hoc determination made at time of shipment.

### Customs Valuation

Duties are typically assessed as a percentage of the **customs value** of imported goods, which is not always simply the invoice price — valuation methodology (commonly the "transaction value" method under WTO valuation agreements) must account for:

$$Customs\ Value = Transaction\ Price + Assists + Royalties/License\ Fees\ (if\ condition\ of\ sale) + Packing\ Costs - Certain\ Excludable\ Charges$$

**Assists** refer to goods or services the buyer provides free or at reduced cost to the supplier for use in producing the imported goods (e.g., tooling, dies, molds, design work) — these must be added to declared value even though no separate invoice exists for them, a frequently overlooked compliance gap.

### Trade Agreements and Preferential Duty Rates

Free Trade Agreements (FTAs) and preferential trade programs can reduce or eliminate duties for qualifying goods, but require documented compliance with **rules of origin** — criteria determining whether a product sufficiently originates within the agreement's member countries to qualify for preferential treatment.

**Rules of Origin — Common Qualification Tests**

| Test Type | Criterion |
| --- | --- |
| Wholly Obtained | Product is entirely grown, mined, or manufactured within the originating country with no foreign inputs |
| Tariff Shift | Non-originating inputs must undergo a sufficient change in HS classification during production |
| Regional Value Content (RVC) | A minimum percentage of the product's value must originate within the agreement region |

$$RVC\% = \frac{Value\ of\ Originating\ Materials}{Total\ Product\ Value} \times 100$$

Failure to maintain adequate documentation supporting origin claims (supplier certificates of origin, bill of materials cost breakdowns) exposes the importer to retroactive duty assessment and penalties upon audit, even if the goods genuinely qualified — the compliance failure is evidentiary, not necessarily substantive.

### Export Controls and Restricted Party Screening

**Export Control Classification:** Determines whether an item, technology, or software is subject to export licensing requirements based on its technical characteristics and destination — governed in the U.S. by frameworks such as the Export Administration Regulations (EAR) and International Traffic in Arms Regulations (ITAR), with equivalent frameworks in other jurisdictions.

**Restricted Party Screening:** Before engaging a new supplier, customer, or shipping to a new destination, organizations screen counterparties against government-maintained denied/restricted party lists to identify prohibited transactions.

$$Screening\ Scope = Direct\ Counterparty + Beneficial\ Owners + Shipping/Freight\ Intermediaries + Named\ Destination\ Country$$

**Key Points**

- Restricted party screening is not a one-time check at supplier onboarding — sanctions lists are updated frequently, and best practice treats screening as an ongoing, periodically re-run control against the active supplier/customer master data, not a point-in-time gate.

### Trade Compliance Process Flow

```mermaid
flowchart TD
    A[New Supplier or Cross-Border Transaction Identified] --> B[Restricted Party Screening]
    B --> C{Match Found?}
    C -->|Yes| D[Hold Transaction, Escalate to Compliance/Legal]
    C -->|No| E[HS Classification of Item]
    E --> F[Determine Applicable Duty Rate and Trade Agreement Eligibility]
    F --> G{Preferential Rate Claimed?}
    G -->|Yes| H[Verify Rules of Origin Documentation]
    G -->|No| I[Standard MFN Duty Rate Applied]
    H --> J[Calculate Customs Value Including Assists/Royalties]
    I --> J
    J --> K[Prepare Import/Export Documentation]
    K --> L[Customs Entry Filing / Export Declaration]
    L --> M{Customs Hold or Audit Selected?}
    M -->|Yes| N[Provide Supporting Documentation]
    M -->|No| O[Cleared for Shipment/Release]
    N --> O
    O --> P[Landed Cost Finalized]
```

### Trade Compliance Control Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">Trade Compliance Control Points in Procurement (svg_diagram)</text>
<rect x="30" y="60" width="160" height="70" rx="6" fill="#fde2e2" stroke="#991b1b" />
<text x="110" y="88" text-anchor="middle" font-size="11" font-weight="bold">Supplier Onboarding</text>
<text x="110" y="105" text-anchor="middle" font-size="9">Restricted Party Screen</text>
<text x="110" y="118" text-anchor="middle" font-size="9">Country Risk Check</text>
<rect x="220" y="60" width="160" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="300" y="88" text-anchor="middle" font-size="11" font-weight="bold">Item Master Setup</text>
<text x="300" y="105" text-anchor="middle" font-size="9">HS Classification</text>
<text x="300" y="118" text-anchor="middle" font-size="9">Export Control Class</text>
<rect x="410" y="60" width="160" height="70" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="490" y="88" text-anchor="middle" font-size="11" font-weight="bold">PO/Contract Creation</text>
<text x="490" y="105" text-anchor="middle" font-size="9">Origin Documentation</text>
<text x="490" y="118" text-anchor="middle" font-size="9">Trade Agreement Terms</text>
<rect x="600" y="60" width="160" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="680" y="88" text-anchor="middle" font-size="11" font-weight="bold">Customs Entry</text>
<text x="680" y="105" text-anchor="middle" font-size="9">Valuation Declaration</text>
<text x="680" y="118" text-anchor="middle" font-size="9">Duty Calculation</text>
<line x1="190" y1="95" x2="220" y2="95" stroke="#333" marker-end="url(#arrow6)" />
<line x1="380" y1="95" x2="410" y2="95" stroke="#333" marker-end="url(#arrow6)" />
<line x1="570" y1="95" x2="600" y2="95" stroke="#333" marker-end="url(#arrow6)" />
<rect x="150" y="200" width="500" height="90" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-dasharray="4,2" />
<text x="400" y="225" text-anchor="middle" font-size="11" font-weight="bold">Continuous, Recurring Controls (Not One-Time Gates)</text>
<text x="400" y="248" text-anchor="middle" font-size="9">Periodic Re-Screening of Active Suppliers Against Updated Sanctions Lists</text>
<text x="400" y="264" text-anchor="middle" font-size="9">Periodic Classification Review as Tariff Schedules and Product Specs Change</text>
<line x1="110" y1="130" x2="220" y2="200" stroke="#991b1b" stroke-dasharray="3,3" />
<line x1="300" y1="130" x2="330" y2="200" stroke="#1e40af" stroke-dasharray="3,3" />
</svg>

### Documentation Requirements

| Document | Purpose |
| --- | --- |
| Commercial Invoice | States transaction value, parties, and goods description for customs valuation |
| Packing List | Details physical contents, weights, and dimensions of the shipment |
| Certificate of Origin | Certifies country of origin, often required for preferential trade agreement claims |
| Bill of Lading / Airway Bill | Transport contract and title document for the shipment |
| Export License (if required) | Government authorization for controlled technology/destination combinations |
| Import Permit/License (if required) | Government authorization for regulated or restricted product categories |

### Integration with MRP and Sourcing Systems

1. **Landed Cost Accuracy:** HS classification and applicable duty rates are foundational inputs to the Landed Cost calculation, meaning trade compliance data quality directly affects the accuracy of standard costs and TCO comparisons feeding sourcing decisions (see Landed Cost and Total Cost of Ownership).
2. **Lead Time Reliability:** Customs hold risk (from incorrect documentation, restricted party matches, or classification disputes) introduces lead time variability that should be reflected in the material master's planned delivery time and safety stock parameters for imported items, since MRP otherwise assumes deterministic lead time performance.
3. **Sourcing Feasibility Gating:** Export control classification and sanctions status function as a hard gate on sourcing strategy — a technically and commercially attractive supplier may be entirely unusable if trade compliance screening fails, meaning compliance screening should occur before (not after) a supplier is added to the source list.
4. **Duty Drawback and Free Trade Zone Considerations:** For manufacturers that import components and re-export finished goods, duty drawback programs and Foreign Trade Zone (FTZ) usage can materially affect the true landed cost comparison between domestic and imported sourcing options, and should be incorporated into TCO analysis for applicable categories.

### Common Implementation Pitfalls

- **Static Classification Data:** HS classifications and export control determinations that are never revisited as product specifications or tariff schedules change create latent compliance exposure that only surfaces during a customs audit.
- **Ignoring Assists in Valuation:** Failing to declare the value of buyer-provided tooling, dies, or design assistance in customs valuation is a common and often unintentional understatement of dutiable value, carrying retroactive penalty risk.
- **Point-in-Time Screening Only:** Screening suppliers against restricted party lists only at initial onboarding, without periodic re-screening, misses subsequent sanctions designations affecting already-active suppliers.
- **Rules of Origin Documentation Gaps:** Claiming preferential trade agreement duty rates without maintaining the underlying bill-of-materials and supplier origin documentation needed to substantiate the claim exposes the importer to retroactive duty assessment upon audit.
- **Treating Compliance as Purely a Logistics Function:** Excluding procurement and sourcing decision-makers from trade compliance awareness can result in sourcing commitments made to suppliers or regions that are subsequently found non-compliant, after contractual commitments are already in place.

**Related Topics**

- Landed Cost and Total Cost of Ownership
- Supplier Risk Management
- Sourcing Strategies and Make vs. Buy Analysis (Global vs. Local Sourcing)
- Supplier Selection, Evaluation, and Scorecards
- Strategic Sourcing and Contract Management