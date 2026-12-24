## Supplier Audits: First, Second, and Third Party


### Overview

Supplier audits are systematic evaluations of a supplier's processes, quality management system, or specific product/process characteristics against defined requirements. They are classified by **who performs the audit relative to the party being audited** — first-party (internal self-audit), second-party (customer auditing its own supplier), and third-party (independent certification body auditing for standards conformance). This classification determines the audit's independence, authority, typical scope, and how its findings should be weighted within a supply chain quality architecture — the same audit finding type carries different evidentiary weight depending on which category produced it, a distinction the compliance-audit evidence architecture covered earlier in this document also depends on but does not itself define.

### The Three Audit Types

| Type | Auditor | Auditee Relationship | Primary Purpose |
| --- | --- | --- | --- |
| **First-party** | The organization's own internal audit function | Self-audit | Verify internal conformance to own QMS/procedures; identify gaps before external exposure |
| **Second-party** | A customer, or a customer's designated representative | Customer auditing its own direct supplier | Verify a specific supplier meets the customer's specific requirements (contractual, quality flow-down, program-specific) |
| **Third-party** | An independent, accredited certification body | Independent — no direct commercial relationship with either the audited organization's customers | Issue or maintain formal certification (e.g., ISO 9001, IATF 16949, AS9100) against the published standard, recognized broadly across the auditee's customer base |

```mermaid
flowchart TD
    A[Audit Scheduled] --> B{Audit Type}
    B -->|First-Party| C[Internal Audit Team Reviews Own Site/Process]
    B -->|Second-Party| D[Customer or Customer Representative Audits Direct Supplier]
    B -->|Third-Party| E[Accredited Certification Body Audits Against Published Standard]
    C --> F[Findings: Internal Nonconformities, Improvement Opportunities]
    D --> G[Findings: Supplier-Specific Requirement Conformance, Program Risk]
    E --> H[Findings: Standard-Clause Conformance, Certification Decision]
    F --> I[Corrective Action Request - Internal]
    G --> J[Corrective Action Request - Customer-Facing, Program Impact]
    H --> K{Major Nonconformity?}
    K -->|Yes| L[Certification Suspended/Withheld Pending Correction]
    K -->|No| M[Certification Maintained, Minor NC Tracked to Closure]
```

### First-Party Audits

**Key Points**

- First-party audits are self-audits — an organization's own internal audit function (or a contracted auditor working on the organization's behalf, but reporting internally rather than to an external certification scheme) evaluates conformance to the organization's own documented QMS procedures and, where applicable, external standard requirements.
- Their primary strategic value is **early detection**: identifying nonconformities before they surface during a second-party customer audit or a third-party certification audit, when the same finding carries greater consequence (customer relationship risk, certification risk) than when caught internally.
- ISO 9001 and its sector-specific derivatives (IATF 16949, AS9100, ISO 13485) explicitly require a functioning internal audit program as part of the standard's own requirements — meaning first-party audits are not merely a best practice but a certification-conformance obligation in their own right, structurally similar to how PPAP is itself an embedded requirement of IATF 16949 certification rather than a separate voluntary practice.

### Second-Party Audits

**Key Points**

- Second-party audits are conducted by, or on behalf of, a customer directly evaluating its own supplier — the customer has a direct commercial relationship and stake in the outcome, distinguishing this from the independence of a third-party audit.
- Scope is typically narrower and more specific than a third-party certification audit: rather than assessing conformance to a generic published standard's full clause structure, a second-party audit commonly focuses on the customer's own specific quality flow-down requirements (as covered earlier in this chapter), program-specific risk areas (capacity, specific process controls for the customer's parts), and verification of PPAP/control plan implementation for that customer's actual production.
- Second-party audits are the primary mechanism by which a prime manufacturer directly verifies that its quality flow-down requirements are being implemented as contracted, rather than relying solely on the supplier's documentary submissions (certificates of conformance, PPAP packages) — providing the on-site verification component of the "audit vs. data receipt" dual-verification pattern already identified under quality flow-down earlier in this chapter.
- **Multi-tier second-party audits** — where a prime's audit team, or its Tier 1 supplier acting on the prime's behalf, extends the audit beyond the direct Tier 1 relationship into Tier 2 or deeper — are used selectively for high-risk or safety-critical sub-tier processes, functioning as the quality-domain equivalent of the deep-tier verification gap already discussed for compliance flow-down and forced-labor traceability: standard second-party audit programs typically reach only the direct Tier 1 relationship, leaving deeper tiers dependent on Tier 1's own second-party (from Tier 1's perspective, acting as first- or second-party toward Tier 2) audit diligence unless the prime specifically extends its own audit reach.

### Third-Party Audits

**Key Points**

- Third-party audits are performed by an independent certification body accredited to assess conformance against a published standard (ISO 9001, IATF 16949, AS9100, ISO 13485) — the certification body has no direct commercial stake in the audited organization's customer relationships, and its findings/certification decisions are intended to be broadly recognized across the organization's entire customer base rather than specific to any one customer relationship.
- Third-party audits follow a defined cycle: an **initial certification audit**, followed by periodic **surveillance audits** (typically shorter, sampling a subset of the QMS) during the certification period, and a full **recertification audit** at the end of the certification cycle — the same audit-type structure already introduced in the `CertificationAuditRecord` data model under the QMS standards item earlier in this chapter.
- A major nonconformity found during a third-party audit can result in certification suspension or withholding, with consequences that cascade to every customer relying on that certification for supplier qualification — a materially broader consequence than a second-party audit finding, which typically affects only the specific customer relationship in which the audit occurred.

### Comparative Audit Characteristics

| Dimension | First-Party | Second-Party | Third-Party |
| --- | --- | --- | --- |
| **Independence** | Low (internal) | Medium (customer has commercial stake) | High (accredited, no direct commercial relationship) |
| **Typical scope** | Own QMS/procedures | Customer-specific requirements, program risk | Full standard clause structure |
| **Consequence of major finding** | Internal corrective action | Program-specific risk escalation, potential sourcing decision impact | Certification suspension/withdrawal, broad customer impact |
| **Frequency driver** | Internal audit schedule/risk-based | Contract terms, program risk tier, post-issue triggers | Fixed certification cycle (initial, surveillance, recertification) |
| **Reusability of findings across relationships** | Internal only | Typically not shared beyond the auditing customer | Broadly reusable — certification recognized across all customers |

### Data Model for Multi-Type Audit Systems

```typescript
interface SupplierAudit {
  auditId: string;
  auditedEntityId: string;
  auditType: 'FIRST_PARTY' | 'SECOND_PARTY' | 'THIRD_PARTY';
  auditingPartyId: string; // internal team, customer, or certification body identifier
  auditCategory?: 'INITIAL' | 'SURVEILLANCE' | 'RECERTIFICATION' | 'FOR_CAUSE'; // primarily third-party, but for-cause applies across types
  scopeDescription: string;
  standardOrRequirementReference: string; // e.g., 'IATF 16949', 'Customer SQA Section 4.2'
  auditDate: string;
  findings: AuditFinding[];
  overallOutcome: 'CONFORMING' | 'MINOR_NC_ONLY' | 'MAJOR_NC_IDENTIFIED';
}

interface AuditFinding {
  findingId: string;
  clauseOrRequirementRef: string;
  severity: 'OBSERVATION' | 'MINOR_NONCONFORMITY' | 'MAJOR_NONCONFORMITY';
  description: string;
  correctiveActionRequestId?: string;
}

interface CorrectiveActionRequest {
  carId: string;
  sourceAuditId: string;
  rootCauseAnalysis?: string;
  correctiveAction: string;
  responsibleParty: string;
  targetClosureDate: string;
  verificationMethod: string;
  status: 'OPEN' | 'CORRECTIVE_ACTION_IMPLEMENTED' | 'VERIFIED_EFFECTIVE' | 'CLOSED';
}

interface AuditProgramSchedule {
  entityId: string;
  auditType: 'FIRST_PARTY' | 'SECOND_PARTY' | 'THIRD_PARTY';
  frequencyBasis: 'FIXED_CYCLE' | 'RISK_BASED' | 'CONTRACTUAL' | 'FOR_CAUSE_TRIGGERED';
  nextScheduledDate: string;
  riskTierIfApplicable?: 'LOW' | 'MEDIUM' | 'HIGH'; // drives frequency for risk-based second-party audits
}

interface MultiTierAuditExtension {
  primeAuditId: string;
  extendedToTier: number;
  extendedToSupplierId: string;
  justification: string; // e.g., 'safety-critical special process', 'field failure investigation'
  conductedBy: 'PRIME_DIRECTLY' | 'TIER1_ON_PRIMES_BEHALF';
}
```

### For-Cause Audits

**Key Points**

- Beyond the scheduled cadence of each audit type, a **for-cause audit** can be triggered outside the normal schedule by a specific triggering event — a field failure investigation, a pattern of incoming-inspection nonconformities, a sudden change in supplier ownership or facility, or a customer complaint — and can apply to any of the three audit types, though it is most commonly a second-party mechanism given the direct program-risk stake involved.
- **[Inference]** For-cause audit triggers should be integrated with the regulatory/quality change-monitoring architecture covered earlier in this document — a detected pattern of nonconformity (analogous to a `RemediationTask` in the change-monitoring model) is itself the kind of signal that should be capable of automatically proposing a for-cause `SupplierAudit` record, rather than requiring a separate, disconnected manual decision process to notice the pattern and schedule the audit.

### Practical Example

A Tier 1 automotive supplier's quality system manages a full audit cycle across all three types for a critical stamped-metal supplier relationship:

1. The Tier 1's own internal audit team conducts a `FIRST_PARTY` audit of its incoming-inspection department, identifying a minor nonconformity in inspection record retention practices — `CorrectiveActionRequest` opened internally, unrelated to any specific external supplier.
2. As part of its annual program-risk-based schedule, the Tier 1 conducts a `SECOND_PARTY` audit of its Tier 2 stamping supplier, scoped specifically to the customer's own quality flow-down requirements (control plan implementation, special characteristic control methods) rather than the full IATF 16949 clause structure — one major nonconformity identified: the poka-yoke sensor specified in the Control Plan for a critical wall-thickness characteristic was found disabled during a recent tooling changeover.
3. Given the safety-critical nature of the finding, a `MultiTierAuditExtension` is triggered, extending the audit to the Tier 2 supplier's own raw-material Tier 3 source to verify the material specification hadn't independently drifted in a way that would compound the disabled-sensor risk — conducted `TIER1_ON_PRIMES_BEHALF` since the ultimate OEM had delegated this authority contractually.
4. Independently, the Tier 2 supplier's `THIRD_PARTY` IATF 16949 surveillance audit occurs on its own fixed certification cycle; the certification body's auditors, sampling a different process area, do not happen to encounter the same poka-yoke issue already caught by the Tier 1's second-party audit — illustrating that third-party certification maintenance does not substitute for customer-specific second-party verification of program-specific control plan implementation.
5. The second-party finding's `CorrectiveActionRequest` requires the sensor's reactivation, a root-cause investigation into the changeover procedure gap, and a verification audit before further production shipment is authorized — closing the loop back into the Control Plan and FMEA revision process covered earlier in this chapter.

### Next Steps

- **Internal Audit Program Design: Risk-Based Scheduling and Auditor Competency Requirements**
- **Second-Party Audit Checklist Development Aligned to Quality Flow-Down Requirements**
- **Certification Body Accreditation and Oversight (IATF Global Oversight, ANAB, UKAS)**
- **Corrective Action Root Cause Analysis Methodology (5-Why, Fishbone, 8D)**
- **For-Cause Audit Triggering Criteria and Escalation Thresholds**
- **Multi-Tier Audit Extension Programs for Safety-Critical Sub-Tier Processes**