## Maverick Spend and Policy Compliance

### Overview

Maverick spend refers to purchasing activity that occurs outside established procurement policy, negotiated contracts, or approved buying channels — transactions where an organization's own employees bypass the sourcing and procurement controls the organization has put in place. Policy compliance is the inverse measurement: the degree to which actual purchasing behavior adheres to defined procurement policy, preferred-supplier agreements, and approved process. The two concepts are structurally linked throughout this entire chapter — maverick spend is not a standalone problem but the observable symptom of gaps in every upstream mechanism discussed so far: catalog coverage, contract-to-catalog handoff integrity, requisition workflow design, and tail spend management.

### Categories of Maverick Spend

| Category | Description |
| --- | --- |
| Off-Contract Purchasing | Buying a category with an active negotiated agreement, but from a non-preferred/non-contracted supplier |
| Non-Catalog Purchasing | Free-text requisitioning for items available through an established catalog/punchout channel |
| Unauthorized Supplier Selection | Selecting an unqualified or unvetted supplier bypassing the supplier onboarding/qualification process entirely |
| Approval Bypass | Circumventing required approval workflow (including threshold-splitting behavior discussed in purchase order management) |
| Specification Deviation | Purchasing outside negotiated specifications/SKUs in ways that avoid existing contract pricing |
| Card-Based Uncontrolled Spend | P-card or expense-based purchasing used for items that should route through formal requisition channels, bypassing sourcing/compliance controls |

### Root Cause Architecture

Maverick spend is rarely a single-cause phenomenon; it typically emerges from a combination of structural and behavioral factors traceable to upstream process gaps:

```mermaid
flowchart TD
    A[Maverick Spend] --> B[Structural Causes]
    A --> C[Behavioral Causes]

    B --> B1[Poor Catalog Coverage<br/>needed item not available]
    B --> B2[Broken Contract-to-Catalog<br/>Handoff — negotiated terms<br/>never operationalized]
    B --> B3[Cumbersome Requisition/<br/>Approval Process]
    B --> B4[Unmanaged Tail Spend<br/>no controlled channel exists]

    C --> C1[Lack of Policy Awareness<br/>or Training]
    C --> C2[Urgency/Speed Pressure<br/>overriding process adherence]
    C --> C3[Existing Personal Supplier<br/>Relationships / Habit]
    C --> C4[Perceived Lack of<br/>Consequence for Non-Compliance]
```

**Key Points**

- Structural causes are addressed through the process and system architecture discussed throughout this chapter (catalog/punchout coverage, CLM-to-catalog integration, requisition workflow design, tail spend channel enablement)
- Behavioral causes require complementary governance, communication, and incentive-alignment approaches beyond system architecture alone

### Measurement Framework

#### Contract Compliance Rate

$$\text{Contract Compliance Rate} = \frac{\text{Spend Through Approved Contracts/Catalogs}}{\text{Total Addressable Spend}} \times 100$$

As introduced in spend analysis and catalog architecture, this is the primary top-line metric for maverick spend measurement, requiring reliable spend classification and an accurate, current contract/catalog repository to calculate meaningfully.

#### Maverick Spend by Category and Root Cause

Effective measurement disaggregates the top-line compliance rate into actionable detail:

$$\text{Category Compliance Rate}_i = \frac{\text{On-Contract Spend}_i}{\text{Total Spend}_i} \times 100$$

Category-level breakdown identifies where compliance gaps concentrate — informing whether the appropriate intervention is catalog expansion, contract renegotiation, tail spend channel enablement, or targeted behavioral communication for a specific business unit or category.

#### Non-Catalog Requisition Ratio

$$\text{Non-Catalog Ratio} = \frac{\text{Non-Catalog Requisition Count}}{\text{Total Requisition Count}}$$

A leading indicator distinct from the lagging contract compliance rate — elevated non-catalog requisitioning signals structural coverage gaps before they fully manifest as measured off-contract spend.

### Detection Mechanisms

#### Cross-Referencing Spend Against Contract Repository

The core detection method: comparing transactional spend data (from spend classification) against the active contract/catalog repository (from CLM) to identify spend on categories with existing agreements that occurred through non-compliant channels.

#### Three-Way Match Exception Analysis

As discussed in three-way match and invoice processing, a high volume of "no matching PO" or "no valid contract reference" invoice exceptions is itself a direct maverick spend detection signal, surfacing at the invoice processing stage rather than requiring separate retrospective analysis.

#### Requisition-Level Flagging

Real-time flagging at requisition creation — non-catalog requisition for an item/category with existing catalog coverage triggers an immediate compliance flag and can route to additional approval scrutiny (per the approval workflow design discussed in purchase order management) rather than only being discovered in retrospective reporting.

#### Supplier Master Cross-Reference

Identifying transactions with suppliers not present in the qualified supplier master (per supplier onboarding and qualification) as a distinct, higher-risk category of maverick spend — indicating not just off-contract purchasing but purchasing from an entirely unvetted entity.

### Policy Compliance Governance Framework

#### Policy Design Principles

- **Clarity and Accessibility**: Procurement policy documented in accessible, easily referenced form (not buried in lengthy governance documents) at the point of need — ideally surfaced directly within the requisitioning interface itself
- **Proportional Rigor**: Policy requirements scaled to transaction risk/value (consistent with the tiered governance principle applied throughout supplier onboarding, requisition approval, and tail spend management), avoiding uniform heavy-handed requirements that drive workaround behavior
- **Friction Minimization for Compliant Paths**: The compliant purchasing path (catalog, punchout, marketplace) should be the path of least resistance relative to non-compliant alternatives — policy compliance is difficult to sustain if the compliant channel is materially slower or more cumbersome than the workaround

#### Enforcement Mechanisms

| Mechanism | Approach |
| --- | --- |
| System-Enforced Controls | Hard-blocking or requiring additional approval for detected non-compliant requisition patterns |
| Soft Nudges | Warning messages/guidance at point of non-compliant requisition creation without hard blocking, preserving flexibility for genuine exceptions |
| Post-Transaction Review | Retrospective audit sampling of non-catalog/off-contract transactions with corrective feedback to requesters |
| Escalating Consequence Models | Repeated non-compliance by an individual/department triggering progressively stricter approval requirements or manager notification |
| Exception/Waiver Process | Formal, documented pathway for legitimate exceptions (e.g., genuine emergency need, specialized one-off requirement) preventing policy rigidity from forcing informal workarounds |

#### Governance Ownership

Maverick spend and compliance monitoring typically sits with a dedicated procurement governance/compliance function (distinct from category management, which focuses on sourcing strategy) or is integrated into the spend analysis team's ongoing reporting responsibility, with escalation pathways to category managers and business unit leadership for persistent category- or department-level compliance gaps.

### Intervention Strategy by Root Cause

| Root Cause | Primary Intervention |
| --- | --- |
| Poor catalog coverage | Catalog/punchout expansion (per catalog and marketplace buying architecture) |
| Broken contract-to-catalog handoff | CLM-to-P2P integration fix (per contract lifecycle management) |
| Cumbersome approval process | DOA/workflow redesign reducing friction for compliant low-risk purchases (per requisition and PO management) |
| Unmanaged tail spend | Tail spend channel enablement — P-card, marketplace (per tail spend management) |
| Policy awareness gaps | Training, point-of-need policy guidance embedded in requisition interface |
| Urgency/speed pressure | Expedited-but-compliant fast-track process for genuine urgent need, reducing incentive to bypass process entirely |
| Weak consequence perception | Defined escalation model and leadership visibility into department-level compliance metrics |

### Common Failure Modes and Mitigations

**Treating Maverick Spend as Purely a Behavioral/Discipline Problem**

Attributing all non-compliance to employee behavior and responding only with policy communication/training, while ignoring structural gaps (poor catalog coverage, cumbersome approval workflow) that make compliance genuinely difficult.

*Mitigation:* Root-cause disaggregation (per the structural/behavioral framework above) before selecting intervention — structural gaps require structural fixes, not additional policy memos.

**Compliance Metrics Without Category-Level Granularity**

Reporting only a single top-line compliance percentage without breaking down by category or business unit, obscuring where the actual gaps concentrate and preventing targeted intervention.

*Mitigation:* Category- and department-level compliance reporting as standard practice, directly informing where catalog expansion, contract renegotiation, or targeted communication should be prioritized.

**Overly Rigid Enforcement Driving Shadow Workarounds**

Hard-blocking controls without a legitimate exception pathway pushing genuine edge-case needs into informal, entirely untracked workarounds (e.g., personal expense reimbursement instead of formal purchasing) that are harder to detect than a flagged non-catalog requisition.

*Mitigation:* Formal, appropriately-scrutinized exception/waiver process preserving visibility even for legitimate deviations from standard process.

**Static Policy Not Reflecting Structural Improvements**

Compliance policy and enforcement approach not updated as catalog coverage, punchout integration, and tail spend channels expand over time, continuing to apply outdated friction/restriction to categories that now have genuinely convenient compliant alternatives.

*Mitigation:* Periodic policy review aligned to the ongoing catalog coverage and CLM integration improvements discussed throughout this chapter, tightening enforcement proportionally as compliant alternatives genuinely improve.

**No Feedback Loop from Compliance Data to Category Strategy**

Maverick spend detection treated as a compliance/audit exercise in isolation, disconnected from category strategy and catalog investment prioritization.

*Mitigation:* Direct routing of maverick spend findings back into spend analysis and category strategy prioritization (as demonstrated in the spend analysis example), treating detected compliance gaps as a primary input for where to invest catalog/contract coverage next.

### Example

**Scenario:** A manufacturing organization launching a structured maverick spend reduction initiative following a spend analysis finding $22M in off-contract spend.

1. **Root Cause Analysis**: Category-level breakdown of the $22M reveals three distinct patterns — $9M in the MRO category traced to poor catalog coverage (structural), $7M in IT hardware traced to a broken contract-to-catalog handoff following a recent supplier renegotiation (structural), and $6M scattered across multiple categories traced to a pattern of habitual purchasing from long-standing personal supplier relationships despite existing preferred-supplier agreements (behavioral)
2. **Structural Interventions**: MRO catalog coverage expanded via punchout integration (addressing the $9M gap); IT hardware CLM-to-catalog integration repaired, automatically republishing updated pricing following the supplier renegotiation (addressing the $7M gap)
3. **Behavioral Intervention**: Department-level compliance reporting introduced, providing visibility to business unit leadership on non-compliant purchasing patterns; point-of-need policy guidance embedded directly in the requisition interface flagging when a non-catalog request has an available catalog alternative
4. **Exception Process**: Formal waiver pathway established for genuine urgent/specialized needs, preventing rigid enforcement from driving informal workarounds
5. **Outcome**: Contract compliance rate rises from 74% to 91% within three quarters; category-level reporting confirms the structural interventions (catalog and CLM integration fixes) drove the majority of the improvement, while department-level visibility combined with the exception process reduced the behavioral component without generating a corresponding rise in informal, harder-to-detect workaround purchasing

### Related Topics

- Spend Analysis and Spend Classification
- Contract Life Cycle Management (contract-to-catalog handoff)
- Catalog, Marketplace, and Punchout Buying
- Purchase Requisition and Purchase Order Management
- Three Way Match and Invoice Processing (exception-based detection)
- Tail Spend Management
- Supplier Onboarding and Qualification (unauthorized supplier detection)
- Segregation of Duties and Procurement Fraud Controls
- Source-to-Contract and Procure-to-Pay Process Architecture