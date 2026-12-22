## Sub Tier Approval and Change Notification Rights

### Overview

**Sub tier approval rights** are contractual powers that let a buyer (typically an OEM or a Tier 1 supplier) accept or reject a supplier's proposed use of, or change to, a lower-tier supplier before the change takes effect. **Change notification rights** are the corresponding obligations on suppliers to inform the buyer of defined changes within defined timeframes, whether or not approval is required.

Together they let a buyer retain control over a supply chain with which it has no direct contract.

Terminology refresher used throughout:

- **Tiering:** Tier 1 suppliers sell directly to the OEM, Tier 2 suppliers sell to Tier 1, Tier 3 suppliers sell to Tier 2, and so on.
- **Privity of contract:** Only parties to a contract can ordinarily enforce it. The OEM has no direct contract with Tier 2 or Tier 3, so control must be built from flow-down clauses and supplementary agreements.
- **Flow-down clause:** A provision that obliges a supplier to impose equivalent requirements on its own suppliers.

### Why These Rights Exist

| Risk Driver | How an Uncontrolled Sub Tier Change Causes Harm |
| --- | --- |
| Quality and safety | A new material source or process may alter fit, form, function, or reliability without the buyer's validation |
| Regulatory compliance | Approved-source requirements, device or drug master files, and certifications may be invalidated |
| Traceability | Recalls and containment depend on knowing which sub tier supplied which lot |
| Security and integrity | Counterfeit parts, unvetted ownership, and sanctioned entities can enter the chain |
| Ethical and legal exposure | Forced labor, conflict minerals, and environmental violations can surface at deep tiers |
| Continuity | A hidden single-source dependency or a relocation can cause line-down events |
| Commercial | Unannounced changes can undermine pricing, intellectual property, or exclusivity arrangements |

A simple exposure model illustrates the value of notification:

$$R = P(\text{change}) \times P(\text{undetected}) \times I$$

Here $R$ is expected loss, $P(\text{change})$ is the probability that a sub tier makes a material change in the period, $P(\text{undetected})$ is the probability the buyer is not informed, and $I$ is the impact if the change causes a defect or disruption. Notification rights reduce $P(\text{undetected})$. Approval rights reduce the impact $I$ by gating the change behind validation.

### Rights Spectrum

Rights are not binary. Contracts typically grade them by the criticality of the change.

| Class | Right Type | Mechanism | Silence Means | Typical Use |
| --- | --- | --- | --- | --- |
| A | Prior approval (consent) | Supplier submits a request and may not implement until written approval is received | Not approved | New manufacturing site, new sub tier source for critical material, new sub tier on a directed-buy part |
| B | Notification with objection window | Supplier notifies and the buyer may object within a set period | Deemed no objection after the window | Process parameter changes, ownership changes, non-critical sub tier substitutions |
| C | Notification only | Supplier informs the buyer within a set period | Not applicable | Like-for-like equipment replacement, minor facility updates |
| D | Information on request | Supplier discloses on audit or inquiry | Not applicable | Contact updates, low-risk administrative data |

**Key Points**

- The default for silence differs by class. In prior-approval regimes, silence is never consent.
- Class assignment should be risk-based, using the part's criticality, regulatory status, and qualification history, not a single blanket rule.
- Rights should be written to apply to changes at any depth, not only the supplier's direct vendors.

### What Triggers a Right: Change Taxonomy

| Category | Examples |
| --- | --- |
| Entity | Adding, removing, or replacing a sub tier supplier; merger, acquisition, change of control; insolvency or restructuring |
| Location | New or relocated manufacturing site; transfer of a process between plants |
| Process | Process parameters, equipment, tooling, software, test or inspection method, cleaning or sterilization method |
| Material | Raw material grade, composition, source, or additive package |
| Design | Specification, drawing, form, fit, or function |
| Further subcontracting | A sub tier outsourcing part of its scope to its own supplier |
| Compliance | Loss or lapse of certification, change in regulatory status, sanctions or export-control exposure |
| Lifecycle | End-of-life, last-time-buy, discontinuation |
| Capacity and commercial | Capacity constraints, single-sourcing, plant closure |

### Determining Approval vs. Notification

A weighted scoring approach is commonly used to assign the class:

$$S = \sum_{i=1}^{n} w_i s_i$$

where $s_i$ is a 1–5 score for dimension $i$ and $w_i$ is its weight. Reasonable dimensions include:

- Impact on form, fit, or function
- Safety or regulatory criticality
- Degree of invalidation of existing qualification
- Traceability impact
- Supplier concentration risk
- Novelty of the new source (such as no prior audit history)

An illustrative threshold scheme is $S \ge 4.0$ for Class A, $3.0 \le S < 4.0$ for Class B, $2.0 \le S < 3.0$ for Class C, and below that for Class D. [Inference: threshold values are illustrative and should be calibrated to the organization's risk appetite and industry.]

Override rules usually apply regardless of score. For example, any new manufacturing site for a safety-critical part is Class A.

### Legal and Contractual Foundations

Because the OEM lacks privity with lower tiers, control is built from several mechanisms.

| Mechanism | Description |
| --- | --- |
| Flow-down clauses | Tier 1 must include equivalent approval and notification obligations in its purchase agreements and require its suppliers to do the same |
| Approved Supplier List (ASL) / Approved Vendor List (AVL) | A buyer-maintained list of authorized sources. Use of an unlisted source requires approval |
| Directed buy (customer-nominated source) | The OEM selects the sub tier supplier and instructs Tier 1 to buy from it. A tripartite agreement or quality agreement often covers all three parties |
| Quality agreements | A technical contract specifying responsibilities, change control, audit rights, and notification timelines |
| Third-party beneficiary or direct covenants | A clause or side agreement allowing the OEM to enforce specified obligations directly against a sub tier |
| Audit and access rights | Right to audit Tier 1 and, where flowed down, Tier 2 and beyond |
| Step-in and transition rights | Rights to take over or redirect supply (for example, tooling ownership and the ability to move production) if a sub tier fails or changes unacceptably |
| Records and traceability obligations | Retention of change records and lot genealogy |

Contract enforceability, scope of third-party rights, and remedies vary by jurisdiction and contract. This is not legal advice, and counsel should review actual clause language.

### Industry and Standards Context

| Sector | Representative Requirements |
| --- | --- |
| Aerospace and defense | AS9100-series quality management requirements call for flow-down of requirements to external providers, including notification of changes to processes, products, external providers, or manufacturing location, and approval where required. Counterfeit-part prevention standards (such as AS5553 for electronic parts) add source-control expectations |
| Automotive | The AIAG Production Part Approval Process (PPAP) lists changes that require customer notification or resubmission, such as a new or additional production location, new tooling, a different construction or material, or a change of sub-supplier affecting approval status. IATF 16949 also addresses customer-directed sources |
| Medical devices | ISO 13485 purchasing controls call for supplier agreements under which the supplier notifies the organization of changes to purchased product before implementation when those changes could affect conformance |
| Electronics components | JEDEC J-STD-046 defines customer notification for product and process changes by electronic component suppliers. A 90-day notice period is commonly cited. [Unverified: confirm minimum notice and response periods against the current revision.] Product discontinuance practices are addressed in a companion JEDEC standard |
| Pharmaceutical | Regulators expect change control and supplier qualification for starting materials and excipients. Agreements typically require pre-implementation notification of site, process, or material changes [behavior varies by regulatory region] |

Clause numbering and exact wording differ between standard revisions, so verify against the current edition.

### Cascading Control Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 770 330" width="770" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="770" height="330" fill="#ffffff" />
<text x="385" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Notification and Approval Flow Across Tiers (svg_diagram)</text>
<rect x="20" y="100" width="130" height="70" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="85" y="130" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Tier 3</text>
<text x="85" y="150" text-anchor="middle" font-size="11" fill="#111111">Originates change</text>
<rect x="220" y="100" width="130" height="70" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="285" y="130" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Tier 2</text>
<text x="285" y="150" text-anchor="middle" font-size="11" fill="#111111">Reviews and relays</text>
<rect x="420" y="100" width="130" height="70" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="485" y="130" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Tier 1</text>
<text x="485" y="150" text-anchor="middle" font-size="11" fill="#111111">Reviews and relays</text>
<rect x="620" y="100" width="130" height="70" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="685" y="130" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">OEM</text>
<text x="685" y="150" text-anchor="middle" font-size="11" fill="#111111">Approves or objects</text>
<line x1="152" y1="125" x2="218" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="352" y1="125" x2="418" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="552" y1="125" x2="618" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="218" y1="150" x2="152" y2="150" stroke="#b00020" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="418" y1="150" x2="352" y2="150" stroke="#b00020" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="618" y1="150" x2="552" y2="150" stroke="#b00020" stroke-width="1.5" marker-end="url(#arr)" />
<text x="385" y="215" text-anchor="middle" font-size="12" fill="#111111">Black arrows (upper): change notification or approval request moves toward the OEM</text>
<text x="385" y="235" text-anchor="middle" font-size="12" fill="#b00020">Red arrows (lower): approval, objection, or conditions move back toward the originator</text>
<text x="385" y="270" text-anchor="middle" font-size="12" fill="#111111">Each hop is governed by a flow-down clause; each relaying tier consumes review time</text>
<text x="385" y="290" text-anchor="middle" font-size="12" fill="#111111">Contract privity exists only between adjacent tiers, plus any direct OEM side agreement</text>
</svg>

#### Notice-Period Cascade Mathematics

The OEM requires a minimum notice of $T_{OEM}$ days before a change takes effect. Every relaying tier needs time $\delta_i$ to review and forward the notice. The notice a Tier $k$ supplier must give its immediate customer is therefore:

$$T_k = T_{OEM} + \sum_{i=1}^{k-1} \delta_i$$

For example, if $T_{OEM} = 180$ days and $\delta_i = 15$ days per tier:

- Tier 1 notifies the OEM at least $180$ days ahead.
- Tier 2 notifies Tier 1 at least $195$ days ahead.
- Tier 3 notifies Tier 2 at least $210$ days ahead.

A contract that sets a flat notice period at every tier without this cascade will produce late notifications at the OEM even when each tier complies with its own clause.

The notice period must also be long enough to allow qualification:

$$T_{notice} \ge T_{eval} + T_{qual} + T_{bridge}$$

where $T_{eval}$ is the buyer's review time, $T_{qual}$ is the time to validate the changed product, and $T_{bridge}$ is the time required to build bridge inventory so that supply continues during validation.

### Process Workflow

```mermaid
flowchart TD
    A["Sub tier change identified"] --> B{"Change in scope of notification rights?"}
    B -->|"No"| Z["Record in internal change log"]
    B -->|"Yes"| C["Classify change A, B, C, or D"]
    C --> D{"Class"}
    D -->|"A"| E["Submit prior approval request with evidence"]
    D -->|"B"| F["Send notification and open objection window"]
    D -->|"C or D"| G["Send notification or log for disclosure"]
    E --> H["Buyer technical and quality review"]
    H --> I{"Approved?"}
    I -->|"No"| J["Reject or request more data"]
    J --> E
    I -->|"Yes"| K["Validation, sample approval, requalification"]
    F --> L{"Objection raised?"}
    L -->|"Yes"| H
    L -->|"No"| K
    G --> M["Update records and supplier master data"]
    K --> N["Authorize implementation date and effectivity lot"]
    N --> O["Update ASL, BOM, traceability, and PLM records"]
    O --> P["Post-change monitoring and audit"]
    M --> P
```

```mermaid
sequenceDiagram
    participant T3 as Tier 3
    participant T2 as Tier 2
    participant T1 as Tier 1
    participant OEM as OEM
    T3->>T2: Change notice with evidence and effective date
    T2->>T2: Impact assessment and classification
    T2->>T1: Relayed notice or approval request
    T1->>T1: Impact assessment and classification
    T1->>OEM: Formal change request
    OEM->>OEM: Technical, quality, and regulatory review
    OEM-->>T1: Approval, conditional approval, or rejection
    T1-->>T2: Decision relayed
    T2-->>T3: Decision relayed
    T3->>T3: Implement only after approval
```

### Contractual Clause Design

#### Illustrative Clause Elements

The wording below is an illustration of structure, not a drop-in clause. Counsel should adapt it.

```text
Supplier shall not, and shall require each of its sub-tier suppliers at every
level not to, implement any Class A Change without the Buyer's prior written
approval. Supplier shall deliver a Change Request no fewer than [T_k] days
before the proposed effective date, including: description of change,
reason, affected part numbers, risk assessment, validation plan and data,
proposed effectivity (date or lot), and identity and location of each
affected sub-tier supplier. Failure of the Buyer to respond shall not
constitute approval. Supplier shall flow down this clause, including the
notice-period cascade, to each sub-tier supplier.
```

#### Elements to Specify

| Element | Recommended Content |
| --- | --- |
| Definitions | Change classes, tier definitions, "sub-tier supplier" to any depth |
| Notice period | Cascaded by tier, with the stated basis |
| Content of notice | Minimum data package (see the data record below) |
| Response SLA | Buyer's target response time and escalation path |
| Silence rule | Explicit per class (not approved for Class A, deemed no objection for Class B) |
| Effectivity | Date-based, lot-based, or serial-number-based cut-in |
| Emergency changes | Expedited notification and temporary deviation with containment |
| Cost allocation | Who bears requalification, testing, and bridge inventory costs |
| Flow-down obligation | Mandatory inclusion in sub tier contracts, with proof on request |
| Audit rights | Access to sub tier records and facilities |
| Confidentiality | Handling of sub tier identity and commercial terms |
| Remedies | Containment, cost recovery, suspension, termination |

### Handling Emergency and Unplanned Changes

Events such as a fire, regulatory shutdown, or insolvency at a sub tier may not allow the standard notice period. Practical provisions include:

- **Expedited notice:** a short window (commonly within one to a few business days; actual periods vary by contract) for notifying the buyer.
- **Temporary deviation or concession:** limited by time, quantity, or lot, with defined acceptance conditions.
- **Enhanced containment:** additional inspection, segregation of affected lots, and mandatory traceability reporting.
- **Follow-up requalification:** the interim concession does not replace full approval of a permanent change.

### Data Record for a Change Notification

A structured record supports automation, auditability, and cascaded visibility.

```json
{
  "change_id": "CHG-2027-000142",
  "originating_tier": 3,
  "originator": { "legal_name": "Example Resin Co.", "duns": "000000000", "site_id": "PLANT-A" },
  "chain_of_custody": ["Tier 3", "Tier 2", "Tier 1", "OEM"],
  "change_type": "new_manufacturing_site",
  "class": "A",
  "affected_parts": ["RES-1001", "MOD-2040", "ASM-9000"],
  "description": "Transfer of resin compounding from Plant A to Plant B",
  "justification": "Capacity consolidation",
  "risk_assessment": { "form_fit_function_impact": "possible", "regulatory_impact": "yes" },
  "validation_plan": "Three-lot capability study, accelerated aging, first article",
  "proposed_effective_date": "2027-09-01",
  "effectivity_basis": "lot",
  "notice_dates": {
    "tier3_to_tier2": "2027-02-03",
    "tier2_to_tier1": "2027-02-18",
    "tier1_to_oem": "2027-03-05"
  },
  "status": "submitted",
  "decision": null,
  "decision_deadline": "2027-04-04"
}
```

### Automating Notice Deadlines

The Python sketch below classifies a change and calculates the cascaded notification deadlines. Class definitions, notice values, and relay times are illustrative and would be replaced by contract-specific values.

```python
from datetime import date, timedelta

RIGHTS = {
    "A": {"right": "PRIOR_APPROVAL", "notice_days": 180},
    "B": {"right": "NOTIFY_WITH_OBJECTION_WINDOW", "notice_days": 90},
    "C": {"right": "NOTIFY_ONLY", "notice_days": 30},
    "D": {"right": "INFORMATION_ONLY", "notice_days": 0},
}

CHANGE_CLASS = {
    "new_manufacturing_site": "A",
    "sub_tier_supplier_replaced": "A",
    "raw_material_source_changed": "A",
    "process_parameter_change": "B",
    "ownership_change": "B",
    "equipment_replaced_like_for_like": "C",
    "address_or_contact_update": "D",
}

def cascade_schedule(change_type, effective, origin_tier, relay_days=15):
    cls = CHANGE_CLASS[change_type]
    base = RIGHTS[cls]["notice_days"]
    schedule = []
    for tier in range(origin_tier, 0, -1):
        required = base + relay_days * (tier - 1)
        schedule.append({
            "from_tier": tier,
            "to": "OEM" if tier == 1 else f"Tier {tier - 1}",
            "days_before_effective": required,
            "notify_by": effective - timedelta(days=required),
        })
    return cls, schedule

cls, plan = cascade_schedule("new_manufacturing_site", date(2027, 9, 1), origin_tier=3)
print(f"Class {cls} ({RIGHTS[cls]['right']})")
for step in plan:
    print(f"Tier {step['from_tier']} -> {step['to']}: "
          f"{step['days_before_effective']} days before effective, "
          f"notify by {step['notify_by']}")
```

**Output**

```text
Class A (PRIOR_APPROVAL)
Tier 3 -> Tier 2: 210 days before effective, notify by 2027-02-03
Tier 2 -> Tier 1: 195 days before effective, notify by 2027-02-18
Tier 1 -> OEM: 180 days before effective, notify by 2027-03-05
```

### Worked Example

**Scenario:** An OEM buys an engine sensor module from a Tier 1 assembler. The assembler buys a molded housing from a Tier 2 molder, which buys engineering resin from a Tier 3 compounder. The compounder plans to move production to a new plant.

1. **Detection:** The Tier 3 compounder's internal change control flags a manufacturing location change. Under the flowed-down clause this is a Class A change, requiring prior approval.
2. **Cascaded notice:** With an OEM minimum of 180 days and 15 days of relay time per tier, the compounder notifies the molder at least 210 days before the proposed effective date.
3. **Relay and assessment:** The molder reviews molding-process sensitivity to the new resin lot, adds its own data, and forwards the request to the assembler within its relay window. The assembler assesses module-level effects and submits the formal change request to the OEM.
4. **OEM review:** The OEM's quality and engineering teams review the data package and require three-lot capability data and accelerated-aging results. The OEM approves conditionally, subject to first-article validation on production tooling.
5. **Validation and effectivity:** Validation passes. The OEM authorizes lot-based effectivity so that the first post-change lot is identifiable throughout the chain.
6. **Record updates:** The ASL, bill of materials, traceability system, and supplier master data are updated at each tier.
7. **Monitoring:** The OEM runs heightened inspection on the first several production lots after cut-in.

**Failure variant:** The compounder moves production without notice. The defect is discovered at the OEM's incoming inspection. Because the notice obligation was flowed down, the OEM can invoke containment, root-cause analysis, and cost recovery against Tier 1, which in turn recovers from Tier 2 and Tier 3 through the flowed-down remedies. Recovery depends on the contracts actually being aligned at every tier.

### Visibility, Confidentiality, and Competitive Concerns

| Challenge | Mitigation |
| --- | --- |
| Tier 1 treats sub tier identity as commercially sensitive | Non-disclosure agreements, tiered disclosure (identity to named quality staff only), or a trusted third party that holds the supplier map |
| Disclosure may expose pricing | Share identity and process data, not commercial terms |
| Entity ambiguity | Use standard identifiers such as D-U-N-S numbers or Legal Entity Identifiers, and site-level IDs |
| Competition-law sensitivity in information sharing | Restrict shared data to quality and compliance needs [Inference: legal review is advisable in concentrated markets] |
| Supplier fatigue and low-value notices | Risk-based classes so that routine changes do not create noise |

### Enforcement and Remedies

| Stage | Action |
| --- | --- |
| Detection | Audits, incoming inspection, lot genealogy comparison, certificate and registration checks, supplier map reconciliation |
| Containment | Quarantine or hold of product made after the unnotified change; sort or rework; stock review |
| Investigation | Root-cause analysis covering both the technical cause and the notification failure |
| Corrective action | Formal corrective action request, process fixes, retraining |
| Financial | Recovery of sorting, scrap, line-down, recall, and requalification costs, subject to contract limits |
| Commercial | Probation or controlled-shipment status, suspension of new business, supplier scorecard impact |
| Termination | Termination for material breach after repeated or serious non-compliance |

Enforceability and recoverable damages depend on governing law and contract terms.

### Governance and Tooling

**RACI Summary**

| Activity | Supplier Quality | Procurement | Engineering | Regulatory | Legal |
| --- | --- | --- | --- | --- | --- |
| Define change classes | A/R | C | C | C | I |
| Review change requests | R | I | A/R | C | I |
| Approve Class A changes | A | I | R | C | I |
| Maintain ASL | A/R | R | C | C | I |
| Draft and maintain flow-down clauses | C | R | I | C | A |
| Audit and enforcement | A/R | R | C | C | C |

(R = responsible, A = accountable, C = consulted, I = informed)

**Tooling:**

- PLM and ECO/ECR systems for engineering change linkage.
- QMS and supplier portals for change request intake, status, and electronic signature.
- SRM and supplier master data for site-level records and certification tracking.
- Supply chain mapping and risk monitoring platforms for deep-tier visibility.
- Traceability systems linking lot and serial numbers to sub tier sources.

### Metrics

| KPI | Definition |
| --- | --- |
| Notification compliance rate | Changes notified within the required period divided by total changes detected |
| Unapproved change escapes | Count of Class A changes found to have been implemented without approval |
| Approval cycle time | Mean time from complete submission to decision |
| Notice lead-time adequacy | Share of changes where actual notice $\ge T_k$ |
| Sub tier visibility | Percentage of spend or critical parts with identified Tier 2 and Tier 3 sources |
| Flow-down coverage | Percentage of Tier 1 contracts verified to contain compliant flow-down clauses |
| Post-change defect rate | Defects in the first lots after an approved change, relative to baseline |

### Common Pitfalls

- **Flat notice periods:** ignoring the relay time at each tier, which produces late notice at the OEM.
- **Silence treated as consent:** causes unvalidated changes to proceed.
- **Notification without a data package:** a notice that lacks evidence cannot support a decision.
- **Rights written only at Tier 1:** without flow-down, deeper tiers owe the OEM nothing enforceable.
- **Overbroad scope:** classifying everything as Class A overwhelms reviewers and encourages workarounds.
- **No effectivity definition:** without date or lot cut-in, changed and unchanged material cannot be separated.
- **Stale ASL:** approvals that are never re-verified, so authorized sources drift from actual sources.
- **Ignoring ownership changes:** a change of control at a sub tier can alter security, compliance, and continuity risk without any change in process.
- **Weak enforcement:** clauses with no audits or consequences lose practical force.

### Implementation Checklist

1. Define the supply chain tiers and critical parts that require sub tier control.
2. Establish a change taxonomy and risk-based classification (A through D) with override rules.
3. Set notice periods, including the cascade computation, and response SLAs.
4. Draft flow-down clauses, quality agreement templates, and directed-buy tripartite agreements.
5. Build the ASL and approved-location lists, using stable identifiers.
6. Implement intake, workflow, and decision records in the QMS, PLM, or supplier portal.
7. Define emergency change and temporary deviation procedures.
8. Verify flow-down by sampling Tier 1 contracts and requesting evidence of sub tier agreements.
9. Run audits and reconciliations against the supplier map.
10. Track the KPIs above and review classification thresholds periodically.

**Key Points**

- Approval rights gate a change before implementation, while notification rights provide visibility. Both are graded by risk.
- Because the OEM lacks privity beyond Tier 1, the structure depends on flow-down clauses, ASLs, directed-buy agreements, and audit access.
- Notice periods must be cascaded by tier to account for relay time, and must also cover evaluation, qualification, and bridge inventory.
- Silence rules, effectivity definitions, and data-package requirements determine whether the rights work in practice.
- Enforcement through audits, containment, and remedies turns written rights into operational control.

**Conclusion**

Sub tier approval and change notification rights extend a buyer's control past the boundary of its direct contracts. They work when the clauses are risk-graded, flowed down to every relevant tier, backed by cascaded notice periods and structured data, and enforced through audits and consequences. Contract and regulatory details vary by jurisdiction and industry, so specific terms should be validated with legal and regulatory specialists.

**Related Topics**

- Flow-down clause drafting and verification
- Directed-buy and customer-nominated sub tier arrangements
- Approved Supplier List governance
- Quality agreements and supplier change control (PCN, PPAP, ECN)
- Supply chain mapping and deep-tier visibility
- Sub tier audit programs and supplier development
- Traceability, lot genealogy, and recall management
- Supplier risk scoring and continuity planning
- Counterfeit part prevention and source control
- Responsible sourcing and compliance flow-down