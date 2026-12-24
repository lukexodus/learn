## Sub Tier Audit and Assessment Programs

### Definition and Scope

Sub-tier audit and assessment programs are structured processes for independently verifying that sub-tier suppliers (Tier 2 and beyond) actually meet the requirements imposed on them — through contractual cascading, disclosure obligations, and AVL qualification — rather than relying solely on self-reported compliance. Where disclosure obligations answer "what does the sub-tier claim," audit and assessment programs answer "is that claim actually true," making them the primary verification layer in multi-tier governance.

**Key Points**

- Audits provide independent verification; self-assessment questionnaires and attestations alone do not confirm accuracy
- Sub-tier audits may be conducted directly by the OEM, delegated to the Tier 1, or outsourced to third-party audit firms
- Audit scope, depth, and frequency are typically risk-tiered, mirroring supplier segmentation logic rather than applied uniformly

### Audit Program Architecture

#### 1. Audit Ownership Models

| Model | Description | Typical Use Case |
| --- | --- | --- |
| OEM-conducted direct audit | OEM audit team physically inspects sub-tier facility | Highest-criticality, highest-risk sub-tiers |
| Tier 1-delegated audit | Tier 1 conducts audit on OEM's behalf, per OEM-defined criteria | Majority of sub-tier base under lead-integrator model |
| Third-party audit firm | Independent auditor conducts assessment, often against a recognized standard | Regulated categories, shared industry audits |
| Joint audit | OEM and Tier 1 personnel audit together | Transitional/high-visibility situations |
| Supplier self-audit with spot verification | Sub-tier self-assesses; OEM/Tier 1 periodically verifies a sample | Lower-risk, resource-constrained programs |

#### 2. Audit Types by Focus Area

- **Quality System Audits** — verification against standards such as ISO 9001, IATF 16949, or AS9100, assessing process control, documentation, and corrective action systems
- **Process/Product Audits** — focused on a specific manufacturing process or product line rather than the full quality management system
- **Compliance Audits** — verification of regulatory adherence (environmental, labor, conflict minerals, export control)
- **Social/Ethical Audits** — labor conditions, working hours, health and safety, often against frameworks such as SA8000 or customer-specific codes of conduct
- **Business Continuity/Financial Audits** — assessment of financial stability and disaster recovery capability, sometimes conducted via desk review of financial statements rather than on-site inspection
- **Security Audits** — data handling and cybersecurity practices, increasingly relevant where sub-tiers have system access or handle sensitive design data

### Audit Program Lifecycle

```mermaid
flowchart TD
    A[Risk-Based Audit Planning] --> B[Audit Scheduling & Notification]
    B --> C[Pre-Audit Documentation Review]
    C --> D[On-Site or Remote Audit Execution]
    D --> E[Findings Classification]
    E --> F{Findings Severity}
    F -->|Critical| G[Immediate CAPA + Escalation]
    F -->|Major| H[CAPA with Defined Timeline]
    F -->|Minor| I[CAPA with Standard Follow-up]
    G --> J[Verification of Closure]
    H --> J
    I --> J
    J --> K[Audit Record Update / Re-audit Scheduling]
```

#### Risk-Based Audit Planning

Rather than auditing all sub-tiers equally, mature programs allocate audit frequency and depth according to a risk score combining factors such as:

$$\text{Audit Priority Score} = w_1 \cdot \text{Criticality} + w_2 \cdot \text{Regulatory Exposure} + w_3 \cdot \text{Historical Performance} + w_4 \cdot \text{Geographic Risk}$$

where $w_1,\ldots,w_4$ are organization-defined weights summing to 1, and each factor is normalized to a common scale (e.g., 0–100).

**Example**

A sub-tier electroplating facility located in a region with elevated environmental regulatory enforcement risk, supplying a safety-critical corrosion-resistant coating with no qualified alternate source, would score highly on criticality, regulatory exposure, and geographic risk — warranting more frequent, deeper audits than a low-risk packaging sub-tier with multiple qualified alternatives.

#### Findings Classification

Audit findings are typically classified by severity to drive proportional response:

- **Critical/Major Non-Conformance** — immediate risk to product safety, regulatory compliance, or business continuity; often triggers immediate corrective action requirements and may suspend approved status
- **Minor Non-Conformance** — deviation from standard that does not immediately threaten output quality or compliance but requires correction within a defined timeframe
- **Observation/Opportunity for Improvement** — non-mandatory recommendations that do not require formal corrective action

### Corrective Action Process (CAPA)

Following audit findings, a structured Corrective and Preventive Action process typically follows:

1. **Containment** — immediate action to prevent further non-conforming output
2. **Root cause analysis** — structured investigation (e.g., 5-Why, fishbone/Ishikawa analysis) into why the non-conformance occurred
3. **Corrective action implementation** — addressing the immediate root cause
4. **Preventive action implementation** — systemic changes to prevent recurrence beyond the specific instance
5. **Effectiveness verification** — follow-up audit or evidence review confirming the corrective action actually resolved the issue

[Inference] Effectiveness verification is frequently the weakest link in CAPA processes in practice, since it requires a follow-up resource investment after the immediate finding has already been "closed" administratively — this is a commonly observed program weakness rather than a documented universal statistic.

### Third-Party and Shared Audit Programs

Given the resource burden of auditing an entire multi-tier supply base, industry-shared audit mechanisms have emerged to reduce duplication, particularly for sub-tier suppliers serving multiple OEMs simultaneously.

#### Common Shared Audit Frameworks

- **Responsible Business Alliance (RBA) Validated Assessment Program (VAP)** — widely used in electronics manufacturing for social and environmental compliance audits, allowing audit results to be shared across multiple member companies sourcing from the same facility
- **Sedex Members Ethical Trade Audit (SMETA)** — ethical/social audit methodology used across multiple industries, with results shareable via the Sedex platform among authorized buyers
- **Industry-specific mutual recognition schemes** — sector bodies in aerospace, automotive, and chemicals maintain audit-sharing arrangements to reduce redundant assessments of common sub-tier suppliers

[Unverified] Specific program mechanics, membership requirements, and current adoption scope for these frameworks should be verified against the administering body's current published materials, as program structures and participation terms are subject to periodic revision.

### On-Site vs. Remote Audit Considerations

| Factor | On-Site Audit | Remote/Desk Audit |
| --- | --- | --- |
| Cost | Higher (travel, time) | Lower |
| Depth of verification | Higher (physical observation possible) | Lower (document/interview-based) |
| Suitable for | Critical/high-risk sub-tiers, physical process verification | Lower-risk sub-tiers, document-heavy compliance checks, interim reviews between on-site audits |
| Limitations | Scalability constraints across large sub-tier base | Cannot verify physical conditions, equipment state, or on-the-ground practices directly |

[Inference] Remote and hybrid audit approaches have likely become more prevalent as a cost-mitigation and scalability measure, though the specific extent of this shift across industries is not something that can be stated as a precise, verified figure without current survey data.

### Program Design Considerations

**Key Points**

- Define audit scope, frequency, and depth by risk tier rather than uniformly across the sub-tier base
- Establish clear escalation thresholds so critical findings trigger immediate action rather than waiting for standard reporting cycles
- Build effectiveness verification into the CAPA process explicitly, not just corrective action documentation
- Where feasible, leverage shared industry audit programs for common sub-tier suppliers to reduce redundant burden and improve data comparability
- Integrate audit results into the broader AVL and disclosure data systems so findings inform sourcing and nomination decisions, not just standalone compliance records

### Common Pitfalls

- **Audit-as-checkbox** — conducting audits to satisfy contractual or regulatory requirements without meaningfully acting on findings
- **Uniform audit intensity regardless of risk** — applying the same audit depth and frequency to low-risk and high-risk sub-tiers, misallocating limited audit resources
- **No effectiveness verification** — closing CAPA items based on documentation submission alone, without confirming the corrective action actually resolved the underlying issue
- **Siloed audit data** — audit findings stored separately from AVL, disclosure, and scorecard systems, preventing a consolidated risk view of any given sub-tier supplier
- **Audit fatigue in shared sub-tiers** — failing to leverage available shared/third-party audit results, imposing redundant audit demands on sub-tier suppliers already audited by industry peers

### Related Topics

- Sub Tier Disclosure Obligations
- Sub Tier Supplier Nomination and Approved Vendor Lists
- Corrective and Preventive Action (CAPA) Process Design
- Responsible Business Alliance (RBA) and Shared Audit Frameworks
- Supplier Risk Segmentation and Scoring Models
- Quality Management System Standards (ISO 9001, IATF 16949, AS9100)
- Forced Labor and Ethical/Social Compliance Audits