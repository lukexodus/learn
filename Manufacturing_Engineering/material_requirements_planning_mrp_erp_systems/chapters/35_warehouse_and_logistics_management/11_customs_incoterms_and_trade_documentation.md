## Customs, Incoterms, and Trade Documentation


### Overview

Customs, Incoterms, and trade documentation govern the legal, financial, and procedural requirements for moving goods across international borders. Within an ERP/MRP context, these elements determine landed cost calculations, delivery lead-time assumptions feeding into MRP planning, and the compliance documentation required before inventory can legally enter or exit a country. Getting these wrong doesn't just create logistics delays — it creates regulatory and financial exposure (fines, seized shipments, denied entry) that domestic-only logistics doesn't carry.

### Incoterms (International Commercial Terms)

**Definition**: Incoterms are a standardized set of trade terms published by the International Chamber of Commerce (ICC) that define the division of responsibility, cost, and risk between buyer and seller at each stage of an international (or domestic) shipment. The current version in active use is **Incoterms 2020**; the ICC has historically revised the rules roughly every decade (2000, 2010, 2020), so a future revision is plausible but should be confirmed against the ICC's current published rules rather than assumed.

**The 11 Incoterms 2020 Rules**, grouped by transport mode applicability:

**Rules for Any Mode of Transport**:

- **EXW (Ex Works)**: Seller makes goods available at their premises; buyer bears all risk/cost from that point forward, including export clearance.
- **FCA (Free Carrier)**: Seller delivers goods to a carrier or named place; risk transfers there.
- **CPT (Carriage Paid To)**: Seller pays freight to named destination; risk transfers to buyer once goods are handed to the first carrier.
- **CIP (Carriage and Insurance Paid To)**: Like CPT, but seller also provides insurance covering the buyer's risk during transit.
- **DAP (Delivered at Place)**: Seller delivers goods ready for unloading at named destination; seller bears risk/cost until arrival.
- **DPU (Delivered at Place Unloaded)**: Like DAP, but seller also bears responsibility for unloading at destination.
- **DDP (Delivered Duty Paid)**: Seller bears maximum responsibility — delivers goods with import duties/taxes paid, ready for buyer's use.

**Rules for Sea and Inland Waterway Transport Only**:

- **FAS (Free Alongside Ship)**: Seller delivers goods alongside the vessel at the named port; risk transfers there.
- **FOB (Free on Board)**: Seller delivers goods on board the vessel; risk transfers once goods are loaded.
- **CFR (Cost and Freight)**: Seller pays freight to destination port; risk transfers once goods are loaded onto the vessel.
- **CIF (Cost, Insurance, and Freight)**: Like CFR, but seller also provides insurance for the buyer's transit risk.

**Key Points**:

- Incoterms determine **who books and pays for freight** (relevant to Transportation Management System Integration and carrier selection), **where risk transfers** from seller to buyer, and **who is responsible for export/import customs clearance**.
- Incoterms do **not** address transfer of title/ownership — that is governed separately by the underlying sales contract.
- The choice of Incoterm directly affects landed cost calculation (see Freight Costing topic) since it determines which cost components (freight, insurance, duties) the buyer must add to the base purchase price.

### Responsibility Matrix (Simplified)

| Incoterm | Export Clearance | Main Carriage Cost | Import Clearance | Risk Transfer Point |
| --- | --- | --- | --- | --- |
| EXW | Buyer | Buyer | Buyer | Seller's premises |
| FCA | Seller | Buyer | Buyer | Named place/carrier |
| CPT/CIP | Seller | Seller | Buyer | First carrier |
| DAP/DPU | Seller | Seller | Buyer | Named destination |
| DDP | Seller | Seller | Seller | Named destination (after import clearance) |
| FOB/CFR/CIF | Seller | Seller (CFR/CIF) / Buyer (FOB) | Buyer | On board vessel |

[Inference: this table simplifies nuances present in the full ICC rulebook — e.g., FCA's risk transfer point varies depending on whether delivery occurs at the seller's premises or another named place. Always consult the full Incoterms 2020 rule text for contractual use.]

### Customs Clearance Process

```mermaid
flowchart TD
    A[Goods ready for export] --> B[Export declaration filed with origin customs authority]
    B --> C[Export clearance granted]
    C --> D[Goods transported - ocean/air/rail/truck]
    D --> E[Arrival at destination country]
    E --> F[Import declaration filed with destination customs authority]
    F --> G[Customs valuation & tariff classification review]
    G --> H{Duties/taxes assessed}
    H --> I[Duties/taxes paid]
    I --> J[Customs clearance granted]
    J --> K[Goods released for delivery]
    K --> L[Receipt into ERP inventory / WMS putaway]
```

### Key Trade Documentation

- **Commercial Invoice**: States the transaction value, parties involved, and goods description; forms the basis for customs valuation.
- **Packing List**: Details physical contents, weights, and dimensions of each package/container.
- **Bill of Lading (B/L) or Air Waybill (AWB)**: Contract of carriage and receipt of goods issued by the carrier; an ocean B/L can also serve as a title document depending on whether it's issued as negotiable/order or non-negotiable/straight.
- **Certificate of Origin (COO)**: Certifies the country where goods were manufactured/produced, relevant for preferential tariff treatment under trade agreements.
- **Customs Declaration Forms**: Country-specific import/export declarations (e.g., in the US, entry filings made through **CBP's ACE — Automated Commercial Environment**); specific form numbers and filing procedures vary by country and should be verified against that country's current customs authority guidance.
- **Import/Export Licenses**: Required for controlled goods (dual-use technology, defense articles, certain chemicals) subject to export control regimes.
- **Letters of Credit (L/C)**: A banking instrument guaranteeing payment upon presentation of compliant trade documents, commonly used in international transactions where buyer/seller trust is limited.

### Tariff Classification and Valuation

- **Harmonized System (HS) Code**: A standardized international product classification system (typically 6-digit at the international level, extended to 8–10 digits by individual countries) used to determine applicable duty rates. The item master in the ERP should ideally carry the correct HS code per SKU to support automated customs declaration generation.
- **Customs Valuation**: Most countries base duty calculation on the **transaction value** method (price actually paid or payable for the goods), though alternative valuation methods apply when transaction value can't be determined (e.g., related-party transactions without arm's-length pricing).
- **Duty Rate Determination**: Depends on HS code, country of origin, and applicable trade agreements (e.g., preferential rates under free trade agreements when origin criteria are met).

$$Total\ Landed\ Duty = Customs\ Value \times Duty\ Rate$$

Where $Customs\ Value$ is typically the transaction value (goods price plus, in many jurisdictions, freight and insurance to the port of importation, depending on the valuation basis used) and $Duty\ Rate$ is determined by HS classification and origin. Exact valuation basis (CIF vs. FOB value, for instance) varies by destination country's customs regulations and should be confirmed against that country's current rules.

### Integration with ERP/MRP

- **Item Master Data**: HS/tariff codes, country of origin, and export control classification numbers (ECCN, for US-origin goods) are ideally maintained at the SKU level in the ERP item master to support automated customs documentation generation.
- **Landed Cost Modules**: Many ERPs include a landed cost or "global trade management" module that calculates estimated duties/taxes at PO creation time, feeding more accurate cost projections into MRP's cost-based planning logic.
- **Restricted Party Screening**: Automated screening against denied-party/sanctions lists (e.g., checking customers/suppliers against government watch lists) is often embedded in order processing workflows to prevent inadvertent compliance violations.
- **Free Trade Zone (FTZ) / Bonded Warehouse Logic**: Some ERPs support inventory held in FTZ or bonded status, deferring duty payment until goods formally enter commerce — this requires distinct inventory status tracking separate from standard on-hand inventory.

### Example: Import Scenario Walkthrough

**Scenario**: A US-based manufacturer imports a component from a supplier in Vietnam under FOB Incoterms.

1. Supplier delivers goods on board the vessel at the Vietnamese port; risk transfers to the buyer at that point (per FOB terms), meaning the buyer arranges and pays for ocean freight and insurance from that point forward.
2. Buyer's freight forwarder/customs broker receives commercial invoice, packing list, and bill of lading from the supplier.
3. Upon vessel arrival at the US port, the customs broker files an import entry (in the US, via CBP's ACE system) using the item's HS code, declared value, and country of origin.
4. CBP reviews the entry; duty rate is applied based on HS classification, and whether any preferential trade agreement rate applies is evaluated based on origin documentation.
5. Duties and applicable fees (e.g., Merchandise Processing Fee, Harbor Maintenance Fee in the US context) are paid.
6. Customs releases the shipment; goods move to the buyer's DC and are received into the WMS, triggering putaway.
7. Landed cost (product cost + freight + insurance + duties) is calculated and posted to ERP inventory valuation, feeding into subsequent MRP cost-based decisions for that component.

### Key Performance Indicators (KPIs)

- **Customs clearance cycle time** (time from arrival to release)
- **Duty/tariff cost as % of total landed cost**
- **Customs compliance exception rate** (declarations flagged for review/audit)
- **Documentation accuracy rate** (error-free entries vs. total entries filed)
- **Restricted party screening hit rate** (flagged transactions requiring manual review)

### Common Constraints and Edge Cases

- **Trade agreement qualification complexity**: Claiming preferential duty rates under a free trade agreement typically requires proof that rules-of-origin criteria (e.g., regional value content thresholds) are met — this is often more complex than simply where the goods shipped from.
- **Classification disputes**: HS code assignment can be ambiguous for novel or composite products, and misclassification (even unintentional) can result in penalties.
- **Regulatory volatility**: Tariff rates, trade agreements, and sanctions lists change with political and policy developments — content and rates referenced in training data or general knowledge should always be checked against current official customs authority sources before being relied upon operationally.
- **Multi-jurisdictional shipments**: Goods transiting through multiple countries (e.g., transshipment) may trigger customs obligations in intermediate jurisdictions, not just origin and final destination.
- **Incoterm/contract mismatch risk**: If the Incoterm stated on trade documents doesn't match the actual operational practice (e.g., contract says FOB but seller actually arranges destination delivery), disputes over cost/risk responsibility can arise.

### Related Topics / Next Steps

- Freight Costing, Carrier Selection, and Shipment Tracking (complementary/prerequisite topic)
- Transportation Management System Integration
- Landed Cost Calculation and Inbound Freight Capitalization
- Global Trade Management (GTM) Systems and Restricted Party Screening
- Free Trade Zones and Bonded Warehouse Inventory Management
- Harmonized System (HS) Classification Methodology
- Export Control Compliance (ECCN, Denied Party Lists)