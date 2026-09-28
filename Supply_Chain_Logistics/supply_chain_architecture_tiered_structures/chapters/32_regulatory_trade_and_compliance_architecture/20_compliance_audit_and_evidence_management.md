## Compliance Audit and Evidence Management


### Overview

Compliance audit and evidence management is the discipline of capturing, retaining, and organizing the documentary record that proves a compliance determination was made correctly and a compliance process was actually followed — as distinct from the determination itself. Across every regime surveyed in this chapter, the recurring lesson is that liability and defensibility turn substantially on **process evidence**: whether a reasonable, documented procedure was followed at the time, not solely on whether the underlying outcome (a shipment, a payment, a sourcing decision) later proves correct. This item treats evidence management as the architectural layer that makes every other regime's compliance determinations **auditable and defensible**, closing the loop alongside regulatory change monitoring covered previously in this chapter.

### Why Process Evidence, Not Just Outcomes, Matters

**Key Points**

- Several regimes in this chapter explicitly reward or require demonstrated process over pure outcome: the UK Bribery Act's "adequate procedures" affirmative defense is available only with evidence the program was actually followed, not merely documented on paper; OFAC's enforcement guidelines weigh whether an organization had a functioning sanctions compliance program at the time of a violation; CSDDD liability often turns on whether a reasonable due diligence process was followed, not solely on whether harm occurred; UFLPA rebuttal requires documentary evidence of an ongoing due diligence system, not just a conclusion that goods are clean.
- **[Inference]** This pattern recurs because most of these regimes evaluate corporate conduct under a standard closer to negligence/reasonableness than to strict outcome liability (sanctions screening being the clearest partial exception, given OFAC's strict-liability posture) — meaning the evidentiary record of *how* a determination was reached is frequently the single highest-value compliance asset a company can retain, more consequential in an actual investigation than the determination's substantive correctness alone.

### What Counts as Evidence Across Regimes

Evidence types recur across this chapter's regimes with different specific content but a common structural role — proving a process step actually occurred, at a specific time, with a specific input and outcome:

| Evidence Category | Example From This Chapter | Regime |
| --- | --- | --- |
| **Screening/query logs** | Restricted party screening match/clear results with timestamp and list version | Sanctions, ABC (PEP screening) |
| **Documentary chain-of-custody** | Purchase orders, invoices, transport records per supply chain tier | Forced labor (UFLPA rebuttal) |
| **Risk assessment records** | Severity/likelihood/reversibility scoring with rationale | mHREDD (CSDDD/LkSG) |
| **Verified technical data** | Accredited-verifier-signed emissions calculations | CBAM |
| **Third-party declarations** | CMRT/CRT smelter declarations, FMD substance data | Minerals due diligence, RoHS/REACH |
| **Audit reports** | On-site facility validation results | Trusted trader programs (CTPAT/AEO) |
| **Training records** | Completion dates and content for ABC/compliance training | ABC |
| **System-generated artifacts** | SBOM per release, vulnerability scan logs | Cybersecurity/SBOM |
| **Contractual acceptance records** | Signed flow-down clause acknowledgment | Compliance flow-down (this chapter) |
| **Change-triggered re-evaluations** | Revalidation outcome following a list/threshold update | Regulatory change monitoring (this chapter) |

### Evidence Lifecycle Architecture

```mermaid
flowchart TD
    A[Compliance Process Step Executed] --> B[Evidence Artifact Generated: Log, Document, Declaration, Report]
    B --> C[Evidence Captured with Metadata: Timestamp, Source, Process Version]
    C --> D[Evidence Linked to Specific Compliance Determination]
    D --> E[Evidence Stored per Retention Policy]
    E --> F{Retention Trigger}
    F -->|Regulatory Minimum Period| G[Retained per Regime-Specific Requirement]
    F -->|Litigation Hold / Investigation| H[Retained Indefinitely Pending Resolution]
    F -->|Privacy Minimization Applies| I[Retained per Documented Legal-Basis Exception]
    G --> J[Periodic Retrievability Testing]
    H --> J
    I --> J
    J --> K{Audit or Investigation Request}
    K -->|Yes| L[Evidence Retrieved and Assembled into Defense Package]
    K -->|No| M[Continue Standard Retention Cycle]
```

### Retention Period Variance Across Regimes

**Key Points**

- Retention obligations are not uniform, and a compliance evidence architecture built around a single default retention period will systematically over-retain some categories (creating unnecessary privacy exposure, per the data privacy tension already identified in this chapter) and under-retain others (creating an evidentiary gap exactly when needed).
- EAR export transaction records require 5-year retention; UFLPA/forced-labor rebuttal evidence is commonly retained on a multi-year basis given the retroactive nature of CBP inquiries; AD/CVD administrative reviews can reach back 12–18+ months post-entry, meaning entry-level evidence must outlive the cash-deposit period, not just the entry itself; ABC "adequate procedures" evidence is typically retained consistent with the applicable statute of limitations for the relevant offense, which varies by jurisdiction; data privacy regimes impose the opposite pressure — minimization and deletion once the stated purpose is fulfilled.
- **[Inference]** Resolving this variance requires a retention architecture that assigns retention periods **per evidence category and per originating regime purpose**, not a single organization-wide schedule — the same underlying document (e.g., a supplier's beneficial ownership declaration) may need to be retained under one legal basis for ABC purposes and separately evaluated for deletion under a data privacy minimization principle once its ABC purpose has lapsed, exactly the tension already surfaced under the data privacy and localization item in this chapter.

### Data Model for Evidence Management Systems

```typescript
interface EvidenceArtifact {
  evidenceId: string;
  sourceRegime: 'SANCTIONS' | 'EXPORT_CONTROL' | 'ADCVD' | 'FORCED_LABOR' |
                'MHREDD' | 'EUDR' | 'MINERALS_DD' | 'CBAM' | 'CHEMICAL_COMPLIANCE' |
                'DPP_ECODESIGN' | 'TRUSTED_TRADER' | 'ABC' | 'CYBERSECURITY_SBOM' |
                'FLOW_DOWN' | 'REGULATORY_CHANGE';
  evidenceType: 'SCREENING_LOG' | 'DOCUMENTARY_CHAIN_OF_CUSTODY' | 'RISK_ASSESSMENT_RECORD' |
                'VERIFIED_TECHNICAL_DATA' | 'THIRD_PARTY_DECLARATION' | 'AUDIT_REPORT' |
                'TRAINING_RECORD' | 'SYSTEM_GENERATED_ARTIFACT' | 'CONTRACTUAL_ACCEPTANCE' |
                'REVALIDATION_OUTCOME';
  linkedDeterminationId: string; // the specific compliance record this evidence supports
  processVersion: string; // which version of the compliance process produced this
  capturedTimestamp: string;
  sourceSystemOrParty: string;
  documentRef?: string; // pointer to actual file/record
  integrityHash?: string; // for tamper-evidence
}

interface RetentionPolicy {
  evidenceType: string;
  sourceRegime: string;
  retentionBasis: 'REGULATORY_MINIMUM' | 'STATUTE_OF_LIMITATIONS' | 'RETROACTIVE_REVIEW_WINDOW' |
                  'LITIGATION_HOLD' | 'PRIVACY_MINIMIZATION_EXCEPTION';
  retentionPeriodMonths?: number;
  retentionRationale: string;
  reviewDate?: string;
}

interface LitigationHold {
  holdId: string;
  reason: string;
  affectedEvidenceIds: string[];
  imposedDate: string;
  releasedDate?: string;
  overridesStandardRetention: boolean; // true - hold suspends normal deletion schedule
}

interface AuditDefensePackage {
  packageId: string;
  requestingAuthority: string;
  regimeInScope: string;
  assembledDate: string;
  includedEvidenceIds: string[];
  narrativeSummary?: string;
  completenessCheck: {
    allRequiredCategoriesPresent: boolean;
    gapsIdentified: string[];
  };
}
```

### Retrievability as a Distinct Requirement From Retention

**Key Points**

- Retaining evidence is necessary but not sufficient — evidence that exists but cannot be located, reassembled, or produced within an investigation's timeframe functions, in practice, as if it did not exist. Several regimes in this chapter impose short response windows (REACH SVHC disclosure within 45 days, CRA's 24-hour/72-hour incident reporting clock, CBP detention response deadlines under UFLPA) that presuppose evidence can be retrieved quickly, not merely that it exists somewhere in storage.
- Periodic retrievability testing — actually attempting to reconstruct a past compliance determination's full evidentiary package on a sample basis, independent of any live investigation — surfaces retrieval failures (broken document links, deprecated system access, missing metadata linkage) before they matter in a real, time-constrained response scenario.

### Evidence Integrity and Tamper-Evidence

**Key Points**

- Evidence value in a regulatory or civil-liability context depends partly on demonstrable integrity — that a record produced today accurately reflects what was captured at the time, not a later reconstruction. Practices supporting this include immutable/append-only logging for screening and monitoring events, cryptographic hashing of document artifacts at capture time, and clear versioning of the compliance process itself (`processVersion`) so an evidence artifact can be understood in the context of the procedure that was actually in effect when it was generated, particularly important given how frequently the underlying regimes' requirements change (per the regulatory change monitoring item in this chapter).

### Litigation Hold Override of Standard Retention

**Key Points**

- A litigation hold or active investigation suspends normal retention/deletion schedules for affected evidence, regardless of what the standard `RetentionPolicy` would otherwise dictate — this includes overriding privacy-minimization-driven deletion timelines, since preserving evidence relevant to an active or reasonably anticipated legal proceeding generally takes precedence over routine data minimization once a hold is properly issued and scoped.
- **[Inference]** An evidence management architecture should model litigation holds as an explicit, queryable override layer rather than relying on manual process to remember not to delete specific records, since the consequence of an accidental deletion during an active hold (spoliation) can itself independently harm the underlying legal position, separate from and in addition to whatever the hold's originating matter concerns.

### Practical Example

A company's compliance platform assembles a defense package in response to a regulatory inquiry:

1. A national customs authority requests evidence supporting a specific EUDR due diligence statement filed six months earlier.
2. `AuditDefensePackage` created, `regimeInScope: EUDR`; system queries all `EvidenceArtifact` records with `linkedDeterminationId` matching the specific due diligence statement.
3. Retrieved evidence includes: the plot-level geolocation `ThirdPartyDeclaration` data, the satellite forest-cover cross-reference `VerifiedTechnicalData`, and the `ContractualAcceptance` record showing the supplier had formally accepted the relevant flow-down clause requiring geolocation data provision.
4. `completenessCheck` flags a gap: the mass-balance segregation calculation showing how the flagged non-compliant plot's volume was excluded from the filed statement was referenced in the original determination but not separately captured as its own `EvidenceArtifact` at the time.
5. The gap is remediated by reconstructing the calculation from underlying system data (still retrievable, though not originally captured as a discrete evidence artifact) — informing a process change to capture that calculation as an explicit artifact on all future EUDR filings, closing the retrievability gap identified during this real request rather than only during periodic testing.

### Next Steps

- **Immutable Logging and Cryptographic Evidence Integrity for Compliance Systems**
- **Litigation Hold Management: Scoping, Notification, and Release Procedures**
- **Retention Schedule Harmonization Across Regulatory and Privacy-Minimization Requirements**
- **Audit Defense Package Assembly Automation and Completeness Checking**
- **Evidence Retrievability Testing: Sampling Methodology and Failure-Mode Analysis**
- **Statute of Limitations Mapping Across ABC, Sanctions, and Trade Compliance Regimes**