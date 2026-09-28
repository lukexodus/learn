## Incoming, First Article, and Source Inspection


### Overview

Incoming inspection, first article inspection, and source inspection are the three principal inspection strategies used to verify that received material or parts conform to requirements before they enter production or are accepted into inventory. Each represents a different point of application, depth of scrutiny, and physical location — inspecting after receipt at the buyer's own facility, exhaustively verifying a new or changed part's very first production units, or inspecting at the supplier's facility before shipment. This item synthesizes inspection strategy as the physical-verification counterpart to the documentary and process-control mechanisms (quality flow-down, PPAP, control plans, audits, scorecards, cascade visibility) covered throughout this chapter — inspection is where all of those upstream systems either get confirmed or contradicted by an actual measured part.

### The Three Inspection Strategies Compared

| Dimension | Incoming Inspection | First Article Inspection (FAI) | Source Inspection |
| --- | --- | --- | --- |
| **Location** | Buyer's receiving dock/facility | Buyer's facility (or supplier's, depending on program) | Supplier's facility, before shipment |
| **Scope** | Sample of each received lot, ongoing | Comprehensive, characteristic-by-characteristic, on a specific triggering event | Full or sampled inspection prior to release for shipment |
| **Frequency** | Every lot (per sampling plan) | New part, or per PPAP/design-change triggering events | Per shipment, or per specific high-risk parts/programs |
| **Primary purpose** | Ongoing conformance verification, catch lot-to-lot variation | Comprehensive one-time verification that the full design intent is met | Prevent nonconforming product from ever leaving the supplier, reducing cost of a later rejection/return |
| **Typical driver** | Standard receiving process, risk-based sampling | AS9102 (aerospace), PPAP element (automotive), new/changed part | High-value, long-lead-time, or historically problematic supplier/part combinations |

```mermaid
flowchart TD
    A[Part/Material Produced by Supplier] --> B{Inspection Strategy Applied}
    B -->|Source Inspection| C[Inspected at Supplier Facility Before Shipment]
    C --> D{Conforms?}
    D -->|Yes| E[Released for Shipment]
    D -->|No| F[Rejected/Reworked at Source - Never Shipped]
    B -->|No Source Inspection| E
    E --> G[Received at Buyer Facility]
    G --> H{New/Changed Part - FAI Triggering Event?}
    H -->|Yes| I[First Article Inspection - Comprehensive Characteristic-by-Characteristic]
    H -->|No| J[Incoming Inspection - Sampling Plan Applied]
    I --> K{FAI Conforms?}
    K -->|Yes| L[Production Shipments Authorized per Control Plan]
    K -->|No| M[Rejected - Return to Supplier, Root Cause Investigation]
    J --> N{Sample Conforms?}
    N -->|Yes| O[Lot Accepted into Inventory]
    N -->|No| P[Lot Rejected/Quarantined, Disposition Decision Required]
```

### Incoming Inspection: Ongoing Conformance Verification

**Key Points**

- Incoming inspection applies the sampling plan and acceptance criteria specified in the Control Plan (covered earlier in this chapter under FMEA and Control Plans) at the point of receipt — the `sampleSize`, `sampleFrequency`, and `specificationTolerance` fields already modeled in the `ControlPlanLine` data structure are the direct inputs to how incoming inspection is executed for a given characteristic.
- Sampling plans are typically risk-based rather than uniform across all characteristics — special/key characteristics (as designated in FMEA and Control Plans) commonly warrant 100% inspection or automated verification, while lower-risk characteristics may use statistical sampling (e.g., referencing standards such as ANSI/ASQ Z1.4 acceptance sampling tables) rather than full-lot inspection.
- Incoming inspection functions as the **direct verification** half of the audit-versus-data-receipt dual-verification pattern already established under quality flow-down earlier in this chapter — it confirms the specific delivered lot's conformance, complementing rather than replacing the periodic supplier quality system audits that verify the supplier's underlying process capability more broadly.

### First Article Inspection: Comprehensive One-Time Verification

**Key Points**

- First Article Inspection is a comprehensive, characteristic-by-characteristic verification of a representative first-production unit (or small initial set) against every requirement on the design record — distinct from incoming inspection's sampling approach in that FAI is intended to verify every specified characteristic, not a statistically sampled subset.
- In aerospace, FAI is formalized under **AS9102**, which specifies a standardized reporting format (already referenced as a PPAP-analogous element under the AS9100 item earlier in this chapter) requiring each individual characteristic on the drawing to be numbered, measured, and recorded against its specification, with full traceability of the measurement method and equipment used.
- In automotive, the equivalent verification is embedded within the PPAP submission's dimensional results element (covered earlier in this chapter under APQP/PPAP) rather than existing as a separately named standard — reflecting a structural difference in how the two sectors formalize the same underlying verification concept: aerospace treats FAI as an explicit standalone deliverable and reporting standard, while automotive folds equivalent content into the broader PPAP package.
- FAI is required not only for genuinely new parts but is re-triggered by the same category of events already established as PPAP triggers earlier in this chapter — engineering changes, tooling changes, process/location changes, and sub-supplier changes — since a full FAI verifies that the *new* combination of design, process, and source still satisfies every specified characteristic, not merely the subset that incoming inspection's ongoing sampling plan happens to check.

### Source Inspection: Verification at the Point of Origin

**Key Points**

- Source inspection relocates the verification activity to the supplier's own facility, inspecting parts before they ship — the strategic rationale is cost avoidance: a nonconformance caught at the supplier's dock, before shipment, avoids the cost of shipping, receiving, incoming-inspecting, rejecting, and returning a defective lot, and critically avoids the risk of a defect reaching production before detection if incoming inspection sampling happens to miss it.
- Source inspection is typically reserved for higher-risk scenarios rather than applied universally, given its resource cost (travel, dedicated inspector time at a remote facility): common triggers include a new or unproven supplier relationship, a part with safety-critical or special characteristics, a supplier with a recent history of quality escapes (reflected in a lowered scorecard tier, per the scorecard architecture covered earlier in this chapter), or a long-lead-time/high-value part where a shipment rejection would create significant schedule risk.
- Source inspection can be performed by the buyer's own personnel traveling to the supplier's facility, by a third-party inspection service contracted for this specific purpose, or — in some multi-tier arrangements — by a Tier 1 supplier performing source inspection at its own Tier 2 supplier's facility on behalf of the ultimate prime, directly connecting to the multi-tier audit extension concept and the broader sub-tier quality control cascade pattern covered earlier in this chapter.

### Selecting an Inspection Strategy: Risk-Based Allocation

**Key Points**

- The three strategies are not mutually exclusive alternatives but complementary tools typically layered based on risk — a safety-critical, historically problematic part from a new supplier might reasonably warrant source inspection *and* full FAI on first delivery *and* ongoing incoming inspection at elevated sampling rates thereafter, while a low-criticality commodity part from a long-established, consistently high-scoring supplier might rely on FAI at initial qualification only, followed by minimal incoming inspection sampling.
- **[Inference]** This layered, risk-based allocation logic mirrors the same pattern already established for cascade verification depth allocation (combining quality-criticality and compliance-criticality) under the sub-tier quality control cascade item earlier in this chapter — inspection strategy selection is, in effect, a specific instance of the general risk-based resource allocation principle recurring throughout this chapter's quality architecture, applied here to the choice of *where* and *how thoroughly* to physically verify rather than to audit depth or contract flow-down specifically.

### Data Model for Inspection Strategy Systems

```typescript
interface InspectionPlan {
  planId: string;
  partOrComponentId: string;
  supplierId: string;
  strategiesApplied: ('INCOMING' | 'FIRST_ARTICLE' | 'SOURCE')[];
  riskTierDriver: 'SAFETY_CRITICAL' | 'NEW_SUPPLIER' | 'HISTORICAL_QUALITY_ISSUE' |
                   'HIGH_VALUE_LONG_LEAD' | 'STANDARD_COMMODITY';
}

interface FirstArticleInspectionRecord {
  fairId: string;
  partOrComponentId: string;
  triggerReason: 'NEW_PART' | 'ENGINEERING_CHANGE' | 'TOOLING_CHANGE' |
                 'PROCESS_LOCATION_CHANGE' | 'SUB_SUPPLIER_CHANGE';
  reportFormat: 'AS9102' | 'PPAP_DIMENSIONAL_ELEMENT' | 'OTHER';
  characteristics: CharacteristicResult[];
  overallResult: 'CONFORMS' | 'NONCONFORMANCE_IDENTIFIED';
  linkedPpapSubmissionId?: string; // connects to the APQP/PPAP data model covered earlier
}

interface CharacteristicResult {
  characteristicNumber: string; // corresponds to drawing balloon/callout number
  specification: string;
  measuredValue: string;
  measurementMethod: string;
  passFail: 'PASS' | 'FAIL';
}

interface IncomingInspectionRecord {
  inspectionId: string;
  lotOrBatchId: string;
  partOrComponentId: string;
  samplingPlanReference: string; // links to ControlPlanLine sampleSize/sampleFrequency
  sampleSizeInspected: number;
  lotSize: number;
  results: CharacteristicResult[];
  disposition: 'ACCEPTED' | 'REJECTED' | 'QUARANTINED_PENDING_DISPOSITION';
}

interface SourceInspectionRecord {
  sourceInspectionId: string;
  supplierFacilityId: string;
  inspectedBy: 'BUYER_PERSONNEL' | 'THIRD_PARTY_INSPECTOR' | 'UPSTREAM_TIER_ON_BEHALF';
  performingOnBehalfOfEntityId?: string; // e.g., the ultimate prime, if Tier 1 performs on its behalf
  lotOrBatchId: string;
  results: CharacteristicResult[];
  releasedForShipment: boolean;
}
```

### Disposition of Nonconforming Findings

**Key Points**

- A nonconformance identified at any of the three inspection points requires a disposition decision, not automatic scrap — common dispositions include use-as-is (with engineering concession/waiver for a characteristic deemed acceptable despite the deviation), rework to bring the characteristic into specification, return to supplier, or scrap, with the decision authority typically depending on the severity and whether the characteristic is a designated special/key characteristic (in which case engineering/design-authority sign-off is commonly required for anything other than full conformance or scrap).
- A pattern of incoming-inspection or FAI nonconformance for a given supplier is exactly the kind of signal that should feed the scorecard's `QUALITY` dimension and, where severe or recurring, trigger the for-cause audit mechanism already established under the supplier audit item earlier in this chapter — inspection data should flow into these systems automatically rather than existing as an isolated pass/fail log disconnected from the broader supplier performance and audit architecture.

### Practical Example

A Tier 1 aerospace supplier manages the transition of a new machined bracket from qualification through steady-state production:

1. Given the part's safety-critical designation and a new machining sub-supplier, `InspectionPlan` specifies all three strategies: source inspection on the first three production lots, full FAI per AS9102 on the first article, and elevated incoming inspection sampling thereafter.
2. `SourceInspectionRecord` for the first lot, performed by a contracted third-party inspector at the supplier's facility, identifies one characteristic marginally out of tolerance — `releasedForShipment: false`, preventing the nonconforming lot from ever reaching the buyer's dock.
3. Following supplier correction, a subsequent lot passes source inspection and ships; upon receipt, `FirstArticleInspectionRecord` is generated per AS9102, with every drawing characteristic individually balloon-numbered, measured, and recorded — `overallResult: CONFORMS`, `linkedPpapSubmissionId` connecting this FAI to the broader qualification package (even though, as an aerospace program, the formal deliverable is the standalone AS9102 report rather than an automotive-style PPAP submission).
4. Production ramps; `IncomingInspectionRecord` entries for subsequent lots apply the Control Plan's specified sampling plan, initially at an elevated rate per the risk-based `InspectionPlan`, with a defined step-down to standard sampling contingent on a sustained conformance track record.
5. Six months later, a `IncomingInspectionRecord` disposition of `QUARANTINED_PENDING_DISPOSITION` on a specific lot, combined with two similar findings in the prior quarter, feeds into the supplier's scorecard `QUALITY` dimension and triggers a for-cause second-party audit per the mechanisms established earlier in this chapter, rather than being treated as an isolated, disconnected inspection event.

### Next Steps

- **Acceptance Sampling Plan Design (ANSI/ASQ Z1.4) and Risk-Based Sample Size Selection**
- **AS9102 First Article Inspection Report Structure and Ballooned Drawing Practice**
- **Engineering Concession and Waiver Process for Use-As-Is Dispositions**
- **Source Inspection Program Design: In-House vs Third-Party Inspector Selection**
- **Statistical Process Control Integration with Incoming Inspection Sampling Reduction**
- **Nonconformance Disposition Authority Matrix by Characteristic Criticality**