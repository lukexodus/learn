## Due Diligence and Site Audits


### Overview

Due diligence and site audits are the intensive, evidence-verification stage of the buy process typically applied to shortlisted or leading candidate suppliers after initial evaluation and scoring (see **Supplier Evaluation Criteria and Scoring**) but before final contract award. Where prequalification (see **Supplier Prequalification**) establishes baseline eligibility to compete, due diligence and site audits provide deeper, often independently verified confirmation that the leading candidate(s) can genuinely deliver as proposed — closing the gap between supplier self-representation and confirmed operational reality.

### Purpose and Position in the Buy Process

**Key Points**

- Due diligence and site audits are typically reserved for the **final shortlist or leading candidate(s)** rather than applied broadly across the full competitive field, given the time and resource intensity involved — this distinguishes the stage from the lighter, broader-scope screening applied during prequalification.
- The stage exists specifically to catch discrepancies between what a supplier represents in written proposals or prequalification documentation and what independent verification confirms, addressing the self-reporting risk noted in **Supplier Prequalification**.
- Findings from this stage directly inform final contract terms (risk allocation, performance guarantees, remediation clauses) and can materially affect final selection, contract structuring, or, in some cases, trigger disqualification of an otherwise leading candidate if significant discrepancies or risks are uncovered.

### Categories of Due Diligence

| Category | Focus Area | Typical Verification Method |
| --- | --- | --- |
| Financial due diligence | Confirmed financial health, solvency, ownership structure, litigation history | Independent financial statement analysis, credit agency reports, litigation/legal record search |
| Operational due diligence | Actual production/service delivery capability, capacity utilization, technology/equipment condition | Site audits, operational process observation, capacity utilization data verification |
| Quality/compliance due diligence | Verified quality management system effectiveness, regulatory compliance standing | Quality system audits, regulatory record checks, sample product/output testing where applicable |
| Legal/contractual due diligence | Corporate structure, existing contractual obligations/conflicts, IP ownership clarity, litigation exposure | Legal document review, corporate registry checks, IP ownership verification |
| Cybersecurity/data due diligence | Data handling practices, security controls, incident history | Security assessment, penetration testing results review (where available), data handling policy review |
| Reference verification | Actual performance history with comparable prior clients, beyond supplier-selected references | Structured reference interviews, where feasible verification with clients not directly provided by the supplier |
| ESG/sustainability due diligence | Verified environmental and labor practice compliance | Site audits, third-party certification verification, supply-chain traceability review |

**[Inference]** The appropriate depth and breadth of due diligence should scale with contract value, category strategic importance, and risk profile established during sourcing strategy development (see **Sourcing Strategy Development**) — applying full due diligence rigor uniformly to low-risk, low-value purchases imposes disproportionate cost and delay, while under-investing in due diligence for strategic or high-risk categories exposes the organization to the supply, financial, and quality risks the **Post Decision Review Triggers** framework is designed to catch only after the fact.

### Illustrative Due Diligence Workflow

```mermaid
flowchart TD
    A[Leading candidate(s) identified from evaluation and scoring] --> B[Define due diligence scope based on category risk and contract value]
    B --> C[Financial due diligence: independent verification of financial health]
    B --> D[Operational due diligence: site audit of facilities/processes]
    B --> E[Legal/compliance due diligence: contractual and regulatory verification]
    B --> F[Reference verification: structured interviews with prior clients]
    C --> G[Consolidate findings into due diligence report]
    D --> G
    E --> G
    F --> G
    G --> H{Findings consistent with supplier representations and acceptable risk threshold?}
    H -->|No, material discrepancies or unacceptable risk found| I[Disqualify candidate or renegotiate terms to address identified risk]
    H -->|Yes| J[Proceed to final contract negotiation and award]
    I --> K[Consider next-ranked candidate or re-open process if no acceptable candidate remains]
```

### Site Audit Methodology

**Key Points**

- Site audits should be conducted against a **structured audit protocol/checklist** defined in advance, covering the specific dimensions relevant to the category (production capacity and equipment condition for manufacturing, data center security controls for IT services, safety/quality systems for regulated industries) rather than an unstructured, ad hoc facility visit.
- Effective site audits typically combine **document review** (process documentation, quality records, safety logs), **physical observation** (facility condition, equipment, working conditions), and **staff interviews** (frontline understanding of processes versus documented procedures) to identify gaps between documented process and actual practice.
- Where feasible, site audits should be conducted by personnel with relevant technical expertise specific to the category (a quality engineer for a manufacturing audit, a security specialist for a data center audit) rather than generalist procurement staff alone, since identifying subtle but material gaps often requires domain expertise.
- For categories involving multi-tier supply chains, due diligence scope should explicitly consider whether sub-tier supplier verification is warranted (particularly relevant for sustainability/ESG due diligence, where labor or environmental practices several tiers removed from the direct supplier can still create material reputational or compliance risk).

### Reference Verification Best Practices

- **Structured reference interview protocol**: using a consistent set of questions across all reference checks (rather than an open-ended conversation) improves comparability and reduces the risk of superficial or purely positive feedback going unchallenged.
- **Verification beyond supplier-provided references**: where feasible and appropriate, seeking additional references or market intelligence beyond the specific references the supplier selected to provide (which are naturally likely to be favorable) provides a more balanced view — this can include industry network inquiries or, where legally and ethically appropriate, direct outreach to known prior clients not on the supplier's provided list.
- **Reference recency and relevance**: prioritizing references reflecting recent, comparable-scope engagements over older or substantially different-scale engagements, since supplier capability and performance can change materially over time.

### Risk Considerations

- **Discovery timing risk**: due diligence conducted too late in the process (e.g., only after a selection decision has been effectively made informally) reduces the practical ability to act on adverse findings without significant process disruption or reputational cost of reversing an apparent decision — due diligence timing should be planned to occur while genuine optionality (including the ability to select an alternative candidate) still exists.
- **Superficial or checkbox-only due diligence**: conducting due diligence primarily to satisfy a procedural requirement rather than genuinely probing for risk can create a false sense of assurance without actually reducing risk exposure — the rigor and independence of the verification method matters more than the existence of a due diligence step alone.
- **Confidentiality and access limitations**: suppliers may restrict access to certain information (proprietary process details, full financial disclosure) citing confidentiality concerns, requiring the buying organization to balance legitimate supplier confidentiality interests against its own need for sufficient verification — this tension should be addressed through appropriate confidentiality agreements enabling deeper access rather than accepting reduced diligence as an unavoidable default.
- **Sub-tier supply chain blind spots**: due diligence focused solely on the direct (tier-one) supplier can miss material risks embedded deeper in the supply chain (a tier-one supplier's own critical sub-suppliers), particularly relevant for supply continuity and ESG risk categories.

### Documentation and Governance

Due diligence findings, including any identified risks and how they were addressed (through disqualification, renegotiated terms, specific contractual risk mitigation, or accepted residual risk with documented rationale), should be formally recorded as part of the supplier selection record, supporting the governance and auditability principles established in **Sourcing Committees and Decision Rights**. For strategic or high-risk categories, due diligence findings and any associated risk-acceptance decisions should be explicitly reviewed and approved at the appropriate governance level rather than left to individual buyer discretion.

### Example

**Example**

A company evaluating a leading candidate supplier for a critical, high-volume manufacturing contract conducts a structured site audit as part of final due diligence, despite the candidate's strong scoring in the earlier evaluation stage and positive prequalification documentation. The audit team, including a quality engineer with relevant domain expertise, identifies that the facility's actual production capacity utilization is substantially higher than disclosed, indicating limited genuine spare capacity to absorb the buying organization's anticipated volume without risking delivery delays for either party's demand — a material discrepancy not evident from the supplier's written proposal or prequalification documentation alone. This finding prompts renegotiation of contractual capacity-commitment terms and a phased volume ramp-up schedule rather than immediate full-volume commitment, mitigating the identified capacity risk while still proceeding with the otherwise well-qualified supplier — illustrating how site-audit-verified findings can materially reshape contract terms even when a candidate remains the preferred selection.

### Related Topics

- Structured audit protocol/checklist design by category type
- Sub-tier supply chain due diligence and traceability methodology
- Reference verification protocol design and recency weighting
- Confidentiality agreement structuring to enable deeper due diligence access
- Risk-acceptance documentation and governance approval thresholds