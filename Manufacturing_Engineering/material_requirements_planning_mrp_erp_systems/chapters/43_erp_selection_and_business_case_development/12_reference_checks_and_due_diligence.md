## Reference Checks and Due Diligence


### Overview

Reference checks and due diligence constitute the verification phase of ERP vendor and implementation partner selection — the process of validating vendor claims, financial viability, delivery track record, and organizational stability before contractual commitment. Where weighted scoring models and RFP responses capture what vendors *claim* about themselves, reference checks and due diligence exist specifically to test those claims against independent, verifiable evidence.

This phase is frequently under-resourced relative to its risk-mitigation value, since it occurs late in the selection timeline when organizational pressure to finalize a decision is highest — making disciplined process design important to avoid a superficial "check the box" exercise.

### Categories of Due Diligence

#### 1. Reference Checks (Delivery Track Record Verification)

Direct verification with prior customers regarding actual delivered performance.

#### 2. Financial Due Diligence

Assessment of the vendor/partner's financial stability and viability for the duration of a multi-year relationship.

#### 3. Technical Due Diligence

Independent verification of claimed technical capabilities, architecture, and security posture.

#### 4. Legal/Compliance Due Diligence

Verification of litigation history, regulatory standing, and contractual compliance track record.

#### 5. Organizational Due Diligence

Assessment of company stability, ownership structure, and strategic direction (e.g., pending mergers/acquisitions that could affect product roadmap or support continuity).

### Reference Check Methodology

#### Structured Reference Questionnaire Design

Effective reference checks use a structured, consistent questionnaire across all references rather than open-ended conversation, to enable comparison across vendors and reduce interviewer bias. Core question domains:

- **Schedule performance**: Was the implementation delivered on the originally committed timeline? If not, what was the variance and root cause?
- **Budget performance**: Did the final cost match the original quoted/contracted cost? What change orders were issued and why?
- **Team continuity**: Were the specific named consultants from the proposal actually assigned, and did they remain through project completion?
- **Product/functional fit**: Did the delivered system meet the originally scoped functional requirements, or did significant gaps emerge during implementation?
- **Support quality (post-go-live)**: How responsive and effective has ongoing support been relative to SLA commitments?
- **Change management effectiveness**: How was user adoption, and what change management support did the vendor/partner provide?
- **Would-you-rehire assessment**: Would the reference organization select this vendor/partner again, knowing what they know now?

#### Reference Source Diversification

| Reference Type | Value | Limitation |
| --- | --- | --- |
| Vendor-provided reference list | Convenient, guaranteed access | Inherently selection-biased toward successful engagements |
| Off-list/independent references | More candid, less curated | Harder to obtain; may require industry network outreach |
| Reference site visits | Richest qualitative insight, can observe system in live use | Resource-intensive; may only be feasible for top 1-2 shortlisted vendors |
| Industry analyst reports/peer reviews | Aggregated, broader sample size | Less specific to the exact module/version/scale relevant to the buyer |
| Professional/industry network inquiries | Can surface reputation信号 outside formal reference process | Anecdotal; should corroborate rather than replace structured checks |

[Inference] Off-list or independently-sourced references are generally considered to provide more candid feedback than vendor-curated lists, since vendor-selected references are inherently drawn from their most successful engagements — though this remains a matter of selection bias rather than the vendor-provided references being unreliable per se.

#### Reference Interview Best Practices

- Interview the **business sponsor**, not only the IT/technical lead, since business-side perception of value delivered often differs materially from technical team perception
- Ask for **specific examples** rather than accepting general satisfaction ratings (e.g., "describe a specific incident where the vendor's support fell short" rather than "were you satisfied with support?")
- Probe **change order frequency and cause** as a proxy for either scope-definition quality or vendor scope-management practices
- Cross-reference claimed **implementation duration and go-live date** against what can be independently corroborated (e.g., public announcements, press releases) where available

### Financial Due Diligence

#### For Publicly-Traded Vendors

- Review publicly available financial statements, annual reports, and analyst commentary
- Assess revenue trends, profitability, and R&D investment trends (indicating continued product investment)
- Monitor for signals of financial distress (credit rating changes, executive turnover, layoff announcements)

#### For Private Vendors/Partners

- Request audited financial statements or equivalent (may require an NDA)
- Assess company age, employee count trends, and client base size as proxy indicators of stability where direct financials are unavailable
- Review funding history for venture-backed vendors — reliance on continued funding rounds introduces viability risk distinct from revenue-funded profitability

#### Key Financial Risk Indicators

- Declining revenue or repeated rounds of layoffs
- High customer concentration risk (small number of large clients representing majority of revenue)
- Recent or pending mergers/acquisitions that could result in product discontinuation or support model changes
- Negative working capital trends or delayed payment to sub-contractors/partners (where discoverable)

[Unverified] The specific financial ratios or thresholds considered acceptable for vendor viability vary significantly by organization risk tolerance and contract value, and no universal numeric threshold applies uniformly — this should be assessed against the specific organization's risk appetite and the materiality of the contract value involved.

### Technical Due Diligence

- **Architecture review**: Independent verification (not solely vendor-supplied documentation) of claimed architecture — deployment model, multi-tenancy approach, integration capabilities, API completeness
- **Security posture verification**: Review of available third-party security certifications (e.g., ISO 27001, SOC 2 Type II reports) rather than relying solely on vendor self-attestation
- **Proof-of-Concept (POC) validation**: Direct hands-on testing of claimed functionality against real (or representative) organizational data and use cases, rather than accepting a scripted vendor demo alone
- **Performance/scalability verification**: Where feasible, requesting performance benchmarks or reference customer scale data comparable to the buyer's anticipated transaction volume

### Legal and Compliance Due Diligence

- **Litigation history search**: Checking for material pending or past litigation involving the vendor, particularly related to failed implementations, IP disputes, or data breach incidents
- **Regulatory standing verification**: Confirming any claimed certifications, licenses, or regulatory registrations are current and valid (not merely claimed in marketing materials)
- **Contract compliance history**: Where obtainable, reviewing any public procurement blacklisting, debarment records, or contract termination-for-cause history — particularly relevant in public-sector procurement, where blacklist/ineligibility databases are often a formal eligibility check requirement
- **Data breach history**: Reviewing any publicly disclosed data breach incidents involving the vendor and their remediation response

### Organizational Due Diligence

- **Ownership structure**: Understanding whether the vendor is independently owned, private-equity backed, or a subsidiary — ownership changes can materially affect product roadmap and support prioritization
- **Merger and acquisition exposure**: Assessing whether the vendor is a likely acquisition target or acquirer, since M&A activity frequently disrupts product roadmaps and support continuity during integration periods
- **Product roadmap credibility**: Cross-referencing the vendor's stated roadmap against their historical delivery track record on previously announced features
- **Employee sentiment signals**: Where available, general employee review sentiment (e.g., aggregate trends rather than individual reviews) can serve as a weak but sometimes useful proxy for organizational health

```mermaid
flowchart TD
    A[Shortlisted Vendor/Partner] --> B[Reference Checks]
    A --> C[Financial Due Diligence]
    A --> D[Technical Due Diligence]
    A --> E[Legal/Compliance Due Diligence]
    A --> F[Organizational Due Diligence]
    B --> G[Structured Questionnaire + Off-list References]
    C --> H[Financial Statements / Stability Indicators]
    D --> I[Architecture Review + POC Validation]
    E --> J[Litigation + Blacklist/Debarment Check]
    F --> K[Ownership + M&A Exposure Review]
    G --> L{Consolidated Risk Assessment}
    H --> L
    I --> L
    J --> L
    K --> L
    L --> M[Go / No-Go / Conditional Award Decision]
```

### Risk Scoring and Consolidation

Due diligence findings are typically consolidated into a structured risk register rather than left as unstructured narrative findings, enabling comparison across shortlisted vendors:

| Risk Category | Finding | Severity | Mitigation/Condition |
| --- | --- | --- | --- |
| Financial | Declining revenue trend over 2 fiscal years | Medium | Require performance bond or milestone-based payment structure |
| Reference | One reference cited significant schedule slippage | Medium | Request detailed root-cause explanation; adjust internal schedule contingency |
| Technical | No independent security certification available | High | Require completion of a security audit as a pre-contract condition |
| Legal | No adverse findings | Low | None required |

This structured approach allows due diligence findings to feed back into either contract terms (e.g., requiring a performance bond given financial risk findings) or into a final go/no-go decision, rather than being treated as a pass/fail gate applied uniformly regardless of severity.

### Public Sector / LGU-Specific Considerations

- **Mandatory eligibility documentation**: Public procurement frequently requires specific eligibility documents (tax clearances, business registration, prior government contract completion certificates) as a formal, non-discretionary gate rather than a discretionary due diligence input
- **Blacklist/debarment verification**: Checking the bidder against any applicable government blacklisting or suspension registries is typically a mandatory eligibility step in public procurement, not merely a best-practice recommendation
- **Documentation and audit trail requirements**: Due diligence findings and the rationale for award decisions are often subject to post-award audit by oversight bodies, making thorough documentation of the due diligence process itself an accountability requirement, not only a risk-management practice

[Unverified] The specific mandatory eligibility documents, blacklist registries to check, and documentation retention requirements applicable to a given procurement depend on the jurisdiction and the procuring entity's governing procurement law, and should be confirmed with the Bids and Awards Committee (BAC) or legal office rather than assumed from general private-sector due diligence practice.

### Common Pitfalls

- **Relying solely on vendor-curated references** — accepting only the reference list provided without independent or off-list verification
- **Interviewing only technical stakeholders** — missing the business-sponsor perspective on actual value delivered
- **Treating due diligence as a formality after the decision is effectively made** — conducting reference checks only to validate a decision already informally reached, rather than as genuine input to the decision
- **Ignoring financial due diligence for smaller/private vendors** — assuming financial viability without any independent verification simply because a formal audit is harder to obtain
- **No structured consolidation of findings** — collecting due diligence information without a structured risk register, resulting in findings that fail to meaningfully inform contract terms or the final decision
- **Skipping technical due diligence in favor of vendor demos alone** — accepting a scripted, controlled demonstration as sufficient technical validation without independent proof-of-concept testing against real data

### Related Topics

- Weighted Scoring Models for Vendor Evaluation
- Implementation Partner Selection
- Contract Negotiation and Service Level Agreements
- Proof-of-Concept (POC) Design and Evaluation Scripts
- Vendor Lock-In Risk Assessment and Exit Strategy Planning
- Public Procurement Eligibility and Blacklist Verification
- Risk Register Development for ERP Projects