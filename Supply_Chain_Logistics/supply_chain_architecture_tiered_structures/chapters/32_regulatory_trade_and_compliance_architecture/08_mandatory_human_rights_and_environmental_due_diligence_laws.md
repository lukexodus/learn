## Mandatory Human Rights and Environmental Due Diligence Laws


### Overview

Mandatory human rights and environmental due diligence (mHREDD) laws require companies to proactively identify, prevent, mitigate, and account for adverse human rights and environmental impacts across their own operations **and** their supply chains — shifting the legal baseline from voluntary CSR reporting to enforceable, liability-bearing obligations. Unlike forced-labor import bans (which are border-enforcement, goods-focused), mHREDD regimes are corporate-conduct-focused and typically carry civil liability, administrative fines, and in some jurisdictions criminal exposure for non-compliance.

### Comparative Regulatory Landscape

| Regime | Jurisdiction | Scope Trigger | Liability Model |
| --- | --- | --- | --- |
| **EU CSDDD** (Corporate Sustainability Due Diligence Directive, 2024) | EU + non-EU companies with EU-market revenue thresholds | Employee count + net turnover thresholds (phased) | Civil liability + administrative supervisory fines |
| **German LkSG** (Supply Chain Due Diligence Act, 2023) | Companies with ≥1,000 employees in Germany | Own operations + direct suppliers (indirect suppliers on risk-trigger) | Administrative fines, public procurement exclusion |
| **French Devoir de Vigilance** (2017) | Large French companies (~5,000+ employees domestic / 10,000+ global) | Full value chain | Civil liability, injunctive relief |
| **Norwegian Transparency Act** | Companies meeting size thresholds operating in Norway | Full supply chain | Fines + mandatory information requests from public |
| **UK Modern Slavery Act** | Companies with UK turnover above threshold | Disclosure-based (not full due diligence duty) | Reputational/disclosure — no fines for inadequate substance |

**Key Points**

- **Disclosure-based** regimes (UK Modern Slavery Act) require a published statement but do not mandate that the underlying due diligence actually be effective — "comply or explain."
- **Substantive due diligence** regimes (CSDDD, LkSG, Devoir de Vigilance) mandate an actual risk-management process with enforceable legal consequences for inadequate implementation, not just disclosure.

### EU CSDDD Core Obligations

The CSDDD (Directive (EU) 2024/1760) establishes a due diligence duty modeled on the **OECD Due Diligence Guidance** cycle, applicable across a company's "chain of activities" (upstream suppliers and, more narrowly than initially proposed, certain downstream activities like distribution/disposal):

1. **Integrate due diligence into policies and risk management systems.**
2. **Identify actual and potential adverse impacts** — human rights (per an annexed list referencing international instruments) and environmental (climate, biodiversity, pollution).
3. **Prevent and mitigate potential impacts**, or **bring to an end / minimize** actual impacts.
4. **Establish and maintain a grievance/notification mechanism.**
5. **Monitor effectiveness** of measures taken.
6. **Publicly communicate** on due diligence (annual reporting).
7. **Climate transition plan** — companies must adopt a plan aligned with limiting global warming to 1.5°C, consistent with the Paris Agreement.

```mermaid
flowchart TD
    A[Integrate DD into Policy & Governance] --> B[Identify Actual/Potential Adverse Impacts]
    B --> C{Impact Severity and Likelihood Assessment}
    C --> D[Prioritize Impacts - Severity over Discovery Order]
    D --> E[Prevent/Mitigate Potential Impacts]
    D --> F[End/Minimize Actual Impacts]
    E --> G[Establish Grievance Mechanism]
    F --> G
    G --> H[Monitor Effectiveness of Measures]
    H --> I[Public Reporting / Communication]
    I --> J[Annual Cycle Review]
    J --> B
```

### Scope: "Chain of Activities" vs Full Value Chain

**Key Points**

- CSDDD's final text narrowed scope from the originally proposed "full value chain" to a **"chain of activities"** concept — covering a company's own operations, subsidiaries, and business partners in its upstream chain (direct and indirect suppliers), plus limited downstream activities (product distribution, transport, storage, disposal by direct business partners).
- This differs materially from earlier drafts and from national laws like LkSG, which frontload indirect-supplier obligations only when risk indicators arise, versus baseline direct-supplier obligations.

**[Unverified]** CSDDD's phased applicability thresholds and exact transposition deadlines vary by company size band and are subject to ongoing EU member-state transposition; organizations should verify current thresholds against the latest official text and national transposing legislation rather than relying on initially proposed figures, given the directive underwent a notable "Omnibus" simplification process after initial adoption.

### Risk Prioritization Methodology

Where a company cannot address all identified impacts simultaneously, due diligence regimes generally require prioritization based on:

$$\text{Priority Score} = f(\text{Severity}, \text{Likelihood}, \text{Reversibility})$$

- **Severity** — scale, scope, and irremediable character of the impact.
- **Likelihood** — probability of occurrence given current controls.
- **Reversibility** — whether the affected party/environment can be restored to its prior state.

This is distinct from purely commercial risk prioritization (e.g., spend-based supplier segmentation) — a low-spend, high-severity-risk supplier (e.g., artisanal mineral sourcing) can rank above a high-spend, low-risk supplier under mHREDD prioritization logic.

### Data Model for mHREDD-Aware Supply Chain Systems

```typescript
interface DueDiligenceEntity {
  entityId: string;
  entityType: 'OWN_OPERATION' | 'DIRECT_SUPPLIER' | 'INDIRECT_SUPPLIER' | 'DOWNSTREAM_PARTNER';
  chainOfActivitiesTier: number;
  jurisdiction: string;
  applicableRegimes: ('CSDDD' | 'LKSG' | 'DEVOIR_DE_VIGILANCE' | 'NORWAY_TRANSPARENCY')[];
}

interface AdverseImpactRecord {
  id: string;
  entityId: string; // links to DueDiligenceEntity
  category: 'HUMAN_RIGHTS' | 'ENVIRONMENTAL';
  impactType: string; // e.g., 'forced labor', 'unsafe working conditions', 'pollution', 'deforestation'
  status: 'POTENTIAL' | 'ACTUAL';
  severity: 1 | 2 | 3 | 4 | 5;
  likelihood: 1 | 2 | 3 | 4 | 5;
  reversibility: 'REVERSIBLE' | 'DIFFICULT' | 'IRREVERSIBLE';
  priorityScore: number; // derived
  mitigationPlan?: MitigationAction[];
  identifiedDate: string;
  resolvedDate?: string;
}

interface MitigationAction {
  actionType: 'POLICY_CHANGE' | 'SUPPLIER_ENGAGEMENT' | 'CONTRACT_CLAUSE' |
              'CAPACITY_BUILDING' | 'CONTRACT_SUSPENSION' | 'DISENGAGEMENT';
  description: string;
  targetCompletionDate: string;
  status: 'PLANNED' | 'IN_PROGRESS' | 'COMPLETE' | 'INEFFECTIVE';
}

interface GrievanceRecord {
  id: string;
  submittedBy: 'AFFECTED_PERSON' | 'UNION' | 'CIVIL_SOCIETY_ORG' | 'EMPLOYEE';
  relatedEntityId: string;
  description: string;
  status: 'OPEN' | 'UNDER_INVESTIGATION' | 'RESOLVED' | 'ESCALATED';
  submittedDate: string;
}
```

### Contractual and Procurement Architecture Implications

**Key Points**

- Due diligence obligations increasingly flow into procurement contract clauses — supplier codes of conduct, audit rights, remediation cooperation clauses, and (controversially, in some regimes) contractual cascading of due diligence duties to sub-suppliers.
- Overreliance on **contractual assurances alone** (without verification) is explicitly disfavored under CSDDD/OECD guidance — contracts must be paired with monitoring, and disengagement (contract termination) is framed as a last resort after prevention/mitigation attempts, not a default first response, since abrupt disengagement can itself worsen impacts on affected workers.
- **Civil liability provisions** (CSDDD, Devoir de Vigilance) mean supply chain and legal/compliance systems must retain auditable evidence trails of due diligence process — not just outcomes — since liability often turns on whether a reasonable process was followed, not solely whether harm occurred.

### Distinguishing mHREDD From Adjacent Controls

**[Inference]** mHREDD regimes function as an upstream, process-oriented layer that is structurally complementary to (not a substitute for) point-in-time border controls: forced labor import bans (Section 307/UFLPA) intercept specific *goods* at the border based on origin evidence, while mHREDD imposes an ongoing *corporate governance* duty to identify and address risk regardless of whether any specific shipment is ever detained. A company can be UFLPA-clean on a given shipment while still being non-compliant with CSDDD's process obligations, and vice versa.

### Practical Example

A DMS/procurement platform supporting a company in CSDDD scope processes a new raw-material supplier in a high-deforestation-risk region:

1. Supplier onboarding triggers a mandatory `AdverseImpactRecord` risk screen tagged `ENVIRONMENTAL` / `deforestation`, based on region-level risk indexing.
2. Severity and likelihood are scored; given regional deforestation prevalence, priority score exceeds the internal escalation threshold.
3. Procurement is blocked from PO issuance until a `MitigationAction` plan is logged — e.g., satellite-monitoring verification clause added to the supply contract, third-party certification requirement.
4. A `GrievanceRecord` channel is linked to the supplier relationship, accessible to affected community members via the company's public grievance mechanism.
5. Annual due diligence report auto-generates from aggregated `AdverseImpactRecord` and `MitigationAction` data across all in-scope suppliers, supporting the CSDDD public communication obligation.

### Next Steps

- **OECD Due Diligence Guidance for Responsible Business Conduct (Methodology Deep Dive)**
- **CSDDD Climate Transition Plan Requirements and Paris Alignment Metrics**
- **Supplier Code of Conduct Contract Clause Design and Cascading Obligations**
- **Grievance Mechanism Architecture (UN Guiding Principles Effectiveness Criteria)**
- **Comparative Analysis: LkSG Risk-Trigger Model vs CSDDD Chain-of-Activities Model**
- **Deforestation-Specific Due Diligence (EU Deforestation Regulation / EUDR)**