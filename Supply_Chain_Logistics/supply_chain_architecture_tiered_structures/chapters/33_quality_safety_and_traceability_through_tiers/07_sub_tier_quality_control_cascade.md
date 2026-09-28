## Sub Tier Quality Control Cascade


### Overview

The sub-tier quality control cascade is the mechanism — and, more importantly, the recurring failure pattern — by which quality requirements, controls, and verification obligations attenuate as they propagate from a prime manufacturer down through Tier 2, Tier 3, and deeper suppliers. Every prior item in this chapter (quality flow-down, QMS standards, APQP/PPAP, FMEA/control plans, supplier audits, scorecards) has surfaced the same underlying structural tension at its own layer: strong control and visibility at the prime/Tier 1 boundary, and progressively weaker control, visibility, and enforcement at each subsequent tier. This item treats that tension directly, as its own architectural subject, synthesizing the pattern that has recurred throughout this chapter into an explicit cascade model.

### The Recurring Attenuation Pattern

**Key Points**

- Quality flow-down (earlier in this chapter) established that a prime's contractual requirements cascade via a chain of Tier-to-Tier agreements, each dependent on the prior tier actually imposing equivalent obligations on the next — the same unverified-cascade-assumption failure mode already identified for compliance flow-down elsewhere in this document.
- PFMEA ownership (covered under FMEA and Control Plans) cascades to whichever tier controls each specific process step, meaning risk analysis quality at Tier 3 depends on Tier 3's own PFMEA discipline, which the prime cannot directly observe unless specifically extended.
- Second-party audits (covered under Supplier Audits) reach the direct Tier 1 relationship by default; multi-tier audit extension into Tier 2+ is described as selective, reserved for high-risk or safety-critical processes rather than applied uniformly — meaning most of the supply chain's deeper tiers are audited, if at all, only through Tier 1's own audit diligence toward its sub-suppliers.
- Scorecards (covered immediately prior) are generally structured around the prime's direct supplier relationships — a Tier 2 or Tier 3 supplier's performance is typically invisible to the prime's own scorecard system unless specifically escalated by Tier 1 or surfaced through a field-failure investigation that traces back that far.

```mermaid
flowchart TD
    A[Prime: Full Requirement Set, Direct Control, Full Visibility] --> B[Tier 1: Contractually Bound, Directly Audited, Scorecard-Tracked]
    B --> C[Tier 2: Requirements Depend on Tier 1's Own Flow-Down Diligence]
    C --> D[Tier 3: Requirements Depend on Tier 2's Own Flow-Down Diligence]
    D --> E[Tier 4+: Visibility Typically Absent Absent Specific Escalation]
    A -.Strong Direct Verification.-> B
    B -.Attenuated - Depends on Tier 1 Diligence.-> C
    C -.Further Attenuated.-> D
    D -.Visibility Gap.-> E
    E --> F{Field Failure or Recall Investigation}
    F -->|Traces Back Deep| G[Root Cause Found at Previously Invisible Tier]
```

### Why Attenuation Occurs: Structural Drivers

- **Contractual privity limits** — the prime generally has direct contractual standing only with Tier 1; enforcing requirements against Tier 2+ depends on Tier 1's own contracts with its suppliers correctly cascading equivalent terms, a dependency rather than a guarantee.
- **Audit resource constraints** — every audit type covered earlier in this chapter (first-, second-, third-party) consumes finite time and specialist resources; extending second-party audit reach to every sub-tier for every part is generally cost-prohibitive, forcing risk-based selectivity rather than universal coverage.
- **Data system boundaries** — a prime's quality data systems (scorecards, PPAP records, control plan tracking) are typically architected around direct supplier relationships as the primary entity, with sub-tier data, where it exists at all, often held only within Tier 1's own systems rather than surfaced upward by default.
- **Incentive misalignment** — a Tier 1 supplier facing its own commercial pressures may have limited incentive to proactively surface a Tier 2 quality issue that reflects poorly on Tier 1's own performance, absent a specific contractual or cultural mechanism compelling that transparency.

### Cascade Verification Mechanisms

Several mechanisms, some already introduced individually elsewhere in this chapter, function collectively as partial counters to attenuation — none alone is sufficient, and their combination still leaves residual gaps:

| Mechanism | What It Verifies | Coverage Limitation |
| --- | --- | --- |
| **PPAP sub-supplier change notification** | Tier 1 must notify prime of sub-supplier changes affecting an approved part | Only catches *changes*, not steady-state sub-tier quality drift |
| **Multi-tier audit extension** | Direct verification of a specific sub-tier process/facility | Selective by design; not comprehensive by default |
| **Special process approved-source requirements** | Sub-tier process source holds required accreditation (e.g., Nadcap) | Verifies accreditation currency, not full process execution quality |
| **Incoming inspection at each tier** | The specific lot/batch delivered conforms at receipt | Cannot detect sub-tier process issues that don't manifest in the sampled characteristics |
| **Field-failure root-cause investigation** | Retrospectively traces a specific failure to its originating tier | Reactive only — the failure has already occurred and reached the customer/field |

$$\text{Effective Cascade Assurance} = 1 - \prod_{i=1}^{n} (1 - \text{VerificationCoverage}_i)$$

Where each tier $i$'s verification coverage is generally less than complete, and coverage tends to decrease as $i$ increases (deeper tiers), the compounded effective assurance across the full chain degrades multiplicatively rather than remaining constant tier-to-tier — a structurally different behavior from what a naive "each tier is individually well-controlled" assumption would suggest.

### Data Model for Cascade Visibility Systems

```typescript
interface SupplyChainTierNode {
  nodeId: string;
  supplierId: string;
  tier: number;
  parentNodeId?: string; // the tier-1-closer node this supplier feeds into
  processOrMaterialProvided: string;
  visibilityLevel: 'DIRECT_CONTRACTUAL' | 'FLOWED_VIA_UPSTREAM_TIER' | 'UNKNOWN_UNMAPPED';
  lastVerifiedDate?: string;
}

interface CascadeCoverageAssessment {
  assessmentId: string;
  partOrProductId: string;
  tierNodesInScope: SupplyChainTierNode[];
  verificationMechanismsApplied: {
    tier: number;
    mechanism: 'CONTRACTUAL_FLOWDOWN' | 'AUDIT_EXTENSION' | 'APPROVED_SOURCE_CHECK' |
               'INCOMING_INSPECTION' | 'NONE_IDENTIFIED';
    coverageConfidence: 'HIGH' | 'MEDIUM' | 'LOW' | 'NONE';
  }[];
  deepestVerifiedTier: number;
  unverifiedTiersExist: boolean;
}

interface FieldFailureTraceback {
  failureId: string;
  reportedProductId: string;
  investigationStatus: 'IN_PROGRESS' | 'ROOT_CAUSE_IDENTIFIED' | 'INCONCLUSIVE';
  tracedToTier?: number;
  tracedToSupplierId?: string;
  wasTierPreviouslyVisible: boolean; // true if the tier had an existing CascadeCoverageAssessment entry
  wasTierPreviouslyUnmapped: boolean; // true if this investigation is what first surfaced this tier
}

interface CascadeGapRemediation {
  gapId: string;
  sourceAssessmentOrTracebackId: string;
  affectedTier: number;
  remediationAction: 'EXTEND_AUDIT_REACH' | 'REQUIRE_TIER1_SUBTIER_REPORTING' |
                      'ADD_APPROVED_SOURCE_REQUIREMENT' | 'MAP_PREVIOUSLY_UNKNOWN_TIER';
  status: 'PLANNED' | 'IN_PROGRESS' | 'COMPLETE';
}
```

### Risk-Based Cascade Depth Allocation

**Key Points**

- Given that comprehensive deep-tier coverage is generally cost-prohibitive, the practical architectural response — consistent with the risk-tiering logic already used for sanctions/ABC due diligence and mHREDD impact prioritization elsewhere in this document — is to **allocate cascade verification depth by risk** rather than uniformly: safety-critical characteristics, special/key characteristics already flagged in FMEA and Control Plans, and processes requiring approved-source accreditation warrant deeper, more frequent sub-tier verification, while lower-criticality commodity materials may reasonably rely on Tier 1's own attestation with only periodic spot-verification.
- **[Inference]** Because the same underlying part or component can simultaneously carry high risk under a *quality* lens (a special characteristic) and under a *compliance* lens (a conflict mineral, a forced-labor-risk region, an EUDR-covered material), a unified risk-scoring approach that considers both quality-criticality and compliance-criticality together would more efficiently allocate the organization's limited deep-tier audit and traceability resources than treating quality cascade depth and compliance cascade depth as separately-optimized problems, given both draw on the same practical constraint (finite audit/investigation capacity) and often point at overlapping supplier relationships.

### Traceability as the Cascade's Retrospective Backstop

**Key Points**

- Where forward-looking verification mechanisms (audits, approved-source checks) leave gaps at deeper tiers, **traceability data** — lot/batch/serial records maintained at each tier per the traceability-level requirement already established in quality flow-down — functions as the retrospective backstop: even when a Tier 3 issue was not proactively detected, adequate traceability allows a field-failure investigation to trace back to the correct originating tier and, critically, to scope exactly which other lots/products may be similarly affected.
- The quality of this backstop depends entirely on whether traceability data was actually captured with sufficient granularity and linkage across every tier at the time of production — a gap in traceability at any single tier breaks the chain for every tier upstream of that gap, regardless of how well those upstream tiers individually documented their own records, making traceability data integrity itself a cascade-dependent property rather than something any single tier can guarantee independently.

### Practical Example

An automotive Tier 1 supplier's quality system responds to a field-failure investigation that reveals a previously unmapped sub-tier:

1. A `FieldFailureTraceback` is opened following a warranty return pattern; investigation traces the failure through the Tier 1's own records to a Tier 2 fastener supplier, then further, through the Tier 2's material certifications, to a Tier 3 steel mill.
2. `wasTierPreviouslyUnmapped: true` — the Tier 3 mill had no existing `SupplyChainTierNode` record in the prime's cascade visibility system; it was known only within Tier 2's own internal sourcing records, never surfaced upward despite being the material source for a component the Control Plan had designated as carrying a special characteristic.
3. Root cause is identified: a material lot from the Tier 3 mill fell outside specification in a way that Tier 2's own incoming inspection sampling plan was not calibrated to detect, and no approved-source accreditation requirement had been flowed down to this specific material characteristic despite the part's special-characteristic designation.
4. `CascadeGapRemediation` created: `MAP_PREVIOUSLY_UNKNOWN_TIER` to formally add the Tier 3 mill to the visibility system, paired with `ADD_APPROVED_SOURCE_REQUIREMENT` to close the accreditation gap that allowed an unqualified material source to remain in the chain for a special characteristic.
5. The `CascadeCoverageAssessment` for this part is updated, revising `deepestVerifiedTier` and formally acknowledging `unverifiedTiersExist: true` for adjacent components sharing the same Tier 2 fastener supplier, triggering a proactive review of those related parts before a similar failure surfaces reactively rather than through directed investigation.

### Next Steps

- **Supply Chain Mapping Tools for Sub-Tier Visibility (Cross-Reference to Compliance Deep-Tier Tracing)**
- **Risk-Based Audit Depth Allocation Combining Quality-Criticality and Compliance-Criticality Scoring**
- **Traceability System Design for Multi-Tier Lot/Batch Linkage Integrity**
- **Field Failure Investigation Methodology and Tier-of-Origin Root Cause Analysis**
- **Contractual Mechanisms to Incentivize Tier 1 Sub-Tier Transparency**
- **Approved Source List Governance for Special/Key Characteristic Materials**