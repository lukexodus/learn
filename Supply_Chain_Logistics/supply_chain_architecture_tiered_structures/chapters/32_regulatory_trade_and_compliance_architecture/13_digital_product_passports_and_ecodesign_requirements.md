## Digital Product Passports and Ecodesign Requirements


### Overview

The Ecodesign for Sustainable Products Regulation (ESPR, Regulation (EU) 2024/1781) is a framework regulation establishing ecodesign requirements for sustainability, circularity, and environmental performance across nearly all physical product categories placed on the EU market, replacing the Ecodesign Directive of 2009 and expanding its scope and obligations from energy efficiency to product sustainability more broadly. Its central implementation tool is the **Digital Product Passport (DPP)** — a structured, machine-readable data record that follows a product through its value chain. For supply chain architecture, ESPR represents a shift from point-in-time compliance certificates to a **persistent, queryable data object per product/batch/item**, cross-referencing many of the compliance domains already covered elsewhere in this chapter (substances of concern, carbon footprint, origin). [sidley](https://www.sidley.com/en/insights/newsupdates/2024/07/with-ecodesign-for-sustainable-products-regulation)

### Regulatory Structure: Framework Regulation + Delegated Acts

**Key Points**

- ESPR entered into force in July 2024 and, as a regulation, is directly applicable in all EU member states, but functions as a framework regulation, with detailed product requirements introduced gradually through delegated acts adopted by the European Commission. [krogerus](https://www.krogerus.com/articles/news/the-digital-product-passport-new-rules-for-product-data)
- This means ESPR itself does not specify product-level thresholds directly — product-specific rules set out in delegated acts define, among other elements, durability and reliability, reusability and upgradability, reparability, refurbishment and maintenance, presence of substances of concern, energy and resource efficiency, recycled content, remanufacturing, high-quality recycling, and carbon and environmental footprints. [pwc](https://www.pwc.ch/en/insights/sustainability/passport-to-sustainability.html)
- **[Unverified]** Because obligations activate product-category by product-category via delegated acts on a rolling schedule, the applicable requirement set for any given product line must be checked against the current delegated act status for that category rather than assumed from the base regulation text alone.

### Rollout Timeline

One of the first concrete measures took effect 19 July 2026 in the form of a ban applicable to large companies on destroying unsold consumer goods — a prohibition on the destruction of unsold textiles, clothing and footwear, applying to large companies from that date and expected to extend to medium-sized companies from 2030. [qrplanet](https://qrplanet.com/help/article/ecodesign-regulation-espr-ecodesign-for-sustainable-products-regulation)[qrplanet](https://qrplanet.com/help/article/ecodesign-regulation-espr-ecodesign-for-sustainable-products-regulation)

For the DPP mechanism specifically, sources show some variance in reported first-mandatory dates as implementation has progressed: one industry tracker states the Digital Product Passport becomes mandatory for products sold in the EU from 2027, citing a first-mandatory-DPP date of 1 February 2027, while another notes the mandatory introduction is expected from mid-2027, with the first product groups affected being textiles, furniture, tyres and mattresses, with other product groups to follow. **[Unverified]** Given this variance across recent sources and the framework's reliance on category-specific delegated acts, the authoritative first-applicability date and initial product-group list should be verified against the current European Commission ESPR working plan rather than any single source above. [arianee](https://www.arianee.com/en/regulation/espr)[qrplanet](https://qrplanet.com/help/article/ecodesign-regulation-espr-ecodesign-for-sustainable-products-regulation)

```mermaid
flowchart TD
    A[ESPR Framework Regulation in Force - July 2024] --> B[Commission Working Plan Identifies Priority Product Categories]
    B --> C[Delegated Act Adopted per Product Category]
    C --> D[Category-Specific Ecodesign Requirements Defined]
    D --> E{Requirement Type}
    E --> F[Performance Requirements: durability, repairability, recycled content]
    E --> G[Information Requirements: DPP data fields]
    F --> H[Product Must Meet Performance Threshold to Enter EU Market]
    G --> I[DPP Populated and Linked via Data Carrier - QR Code]
    H --> J[Placed on EU Market]
    I --> J
    J --> K[Market Surveillance Authority / Value Chain Actor Queries DPP]
```

### What the DPP Contains

The DPP is a digital record, accessed, for example, via a QR code or similar data carrier, that follows a product throughout its value chain and provides information such as its materials, origin, carbon footprint, durability, repairability and recyclability. More specifically, the DPP includes a unique product identifier, information about materials and substances used, repair and maintenance instructions, dismantling and recycling guidance, and environmental impact data. [krogerus](https://www.krogerus.com/articles/news/the-digital-product-passport-new-rules-for-product-data)[iea](https://www.iea.org/policies/25028)

**Key Points**

- Every product for which ecodesign measures are adopted will have a DPP, unless an equivalent alternative digital system is already in place — for example, the energy labelling database that covers products carrying an energy label — meaning DPP is not universally additive to every existing product-data system; overlap/substitution logic must be checked per category. [krogerus](https://www.krogerus.com/articles/news/the-digital-product-passport-new-rules-for-product-data)
- Required data spans multiple compliance domains already modeled elsewhere in this chapter: substances of concern (overlapping with RoHS/REACH SVHC data), carbon/environmental footprint (overlapping with CBAM-style embedded-impact calculation methodology, though a distinct legal instrument), and material/origin traceability (conceptually adjacent to EUDR geolocation and minerals chain-of-custody, though DPP's traceability granularity is product-material-based rather than plot- or smelter-based).

### Substances of Concern (SoC) Under ESPR

ESPR introduces its own substances-of-concern obligation layer, distinct from but overlapping with REACH SVHC:

The ESPR introduces specific requirements for so-called substances of concern (SoC). [sidley](https://www.sidley.com/en/insights/newsupdates/2024/07/with-ecodesign-for-sustainable-products-regulation)

**[Unverified]** The precise SoC definition, its relationship to the REACH SVHC Candidate List (full overlap, superset, or independently defined list), and category-specific concentration thresholds are determined via delegated act and general-provision detail not captured in the summary sources retrieved here — a compliance architecture should treat ESPR SoC as a **related but not necessarily identical** substance-tracking requirement to REACH Article 33, requiring separate confirmation of list alignment rather than assuming one dataset satisfies both.

### Information vs Performance Requirements

ESPR distinguishes two obligation types per product category:

| Type | Description |
| --- | --- |
| **Performance requirements** | Minimum thresholds a product must meet to be placed on the market (e.g., minimum recycled content, minimum repairability score) |
| **Information requirements** | Data that must be made available, without necessarily mandating a specific performance level |

Information must be made available, as specified for a product category, on product performance; for customers and other actors on how to use, maintain, and repair products; for treatment facilities on disassembly, reuse, refurbishment, recycling, or disposal; and other information that could influence sustainable product choices by customers. If, for some product groups, the Commission decides to impose only information requirements and not performance requirements, the Commission will justify this decision — meaning the two obligation types are not always paired, and a product category could be information-only. [sidley](https://www.sidley.com/en/insights/newsupdates/2024/07/with-ecodesign-for-sustainable-products-regulation)[sidley](https://www.sidley.com/en/insights/newsupdates/2024/07/with-ecodesign-for-sustainable-products-regulation)

### Responsible Party

The business entity first placing a product onto the EU market is responsible for obligations under ESPR, although they will be reliant upon upstream suppliers to provide compliant products and the required data. This mirrors the "operator/importer bears primary legal liability, but data sourcing depends on upstream cooperation" pattern already seen in EUDR and minerals due diligence — reinforcing that deep-tier supplier data cooperation is a recurring structural dependency across this chapter's regimes, not unique to any single one. [bpma](https://bpma.co.uk/?p=12910)

### Data Model for DPP-Aware Supply Chain Systems

```typescript
interface DigitalProductPassport {
  dppId: string;
  uniqueProductIdentifier: string; // per-product or per-batch, category-dependent
  productCategory: string; // maps to applicable delegated act
  dataCarrierType: 'QR_CODE' | 'NFC' | 'RFID' | 'OTHER';
  performanceData: PerformanceRequirementRecord[];
  informationData: InformationRequirementRecord[];
  substancesOfConcern: SocDeclaration[];
  linkedExternalRecords?: {
    scipNotificationId?: string; // REACH SVHC cross-reference
    cbamDeclarationId?: string; // carbon footprint cross-reference, if in CBAM scope
    eudrDueDiligenceStatementId?: string; // if raw material also EUDR-covered
  };
  responsibleEntityId: string; // first placer on EU market
  lastUpdated: string;
}

interface PerformanceRequirementRecord {
  requirementType: 'DURABILITY' | 'REPAIRABILITY' | 'RECYCLED_CONTENT' |
                   'ENERGY_EFFICIENCY' | 'RESOURCE_EFFICIENCY';
  thresholdRequired: number;
  declaredValue: number;
  meetsThreshold: boolean;
  delegatedActReference: string;
}

interface InformationRequirementRecord {
  fieldType: 'MATERIAL_COMPOSITION' | 'REPAIR_INSTRUCTIONS' | 'DISMANTLING_GUIDANCE' |
             'RECYCLING_GUIDANCE' | 'CARBON_FOOTPRINT' | 'ORIGIN';
  value: string;
  sourceDocumentRef?: string;
}

interface SocDeclaration {
  casNumber: string;
  substanceName: string;
  concentrationPercent: number;
  disclosureBasis: 'ESPR_SOC' | 'REACH_SVHC_CROSSREF';
}
```

### Supply Chain Architecture Implications

**Key Points**

- DPP data requirements are **cumulative across a product's upstream supply chain**, not generated solely at final assembly — component and material suppliers must pass structured data (material composition, recycled content percentage, carbon footprint contribution) upstream to the entity ultimately responsible for populating and publishing the passport.
- Because ESPR obligations activate per product category on a rolling delegated-act schedule, a supply chain system's compliance logic should be **category-driven and versioned**, not treated as a single fixed rule set — a product category compliant today under information-only requirements could later be reclassified with added performance thresholds via a subsequent delegated act.
- **[Inference]** The DPP's cross-referencing of carbon footprint, substances of concern, and material origin data suggests supply chain systems built to serve REACH SCIP notification, CBAM embedded-emissions calculation, and EUDR/minerals traceability separately are strong candidates for data-model consolidation under a DPP-oriented product record, since the underlying data collection points (supplier declarations, BOM-level substance/material data, installation or origin identifiers) substantially overlap across these regimes even though each remains a legally distinct obligation.

### Practical Example

A furniture manufacturer (an ESPR-priority category per current working-plan signals) preparing a product line for the EU market:

1. `DigitalProductPassport` record created per product model, `productCategory` mapped to the furniture delegated act once adopted.
2. Upstream timber supplier data is queried — since the wood component is separately EUDR-covered, `linkedExternalRecords.eudrDueDiligenceStatementId` cross-references the existing deforestation-free due diligence statement rather than duplicating origin data collection.
3. `PerformanceRequirementRecord` entries capture recycled-content percentage and a declared repairability score, checked against the delegated act's published thresholds.
4. `SocDeclaration` entries populated from existing supplier FMD/REACH SVHC data already collected for chemical compliance purposes, cross-referenced rather than re-solicited.
5. A QR-code data carrier is generated and affixed to the product, resolving to the published DPP record accessible to consumers, retailers, and market surveillance authorities.

### Next Steps

- **ESPR Working Plan and Delegated Act Tracking for Priority Product Categories**
- **DPP Data Carrier Standards (QR/NFC/RFID) and Interoperability Requirements**
- **Right to Repair and Reparability Scoring Methodology**
- **Cross-Regime Data Consolidation: DPP, SCIP, CBAM, and EUDR Shared Data Architecture**
- **Unsold Goods Destruction Ban: Scope, Large-Company Thresholds, and Reporting**
- **Recycled Content Verification and Certification Chain-of-Custody**