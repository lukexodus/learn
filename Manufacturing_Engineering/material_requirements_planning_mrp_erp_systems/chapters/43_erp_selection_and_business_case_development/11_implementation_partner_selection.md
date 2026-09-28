## Implementation Partner Selection


### Overview

Implementation partner selection addresses a decision distinct from ERP software/vendor selection: choosing the systems integrator (SI) or consultancy that will actually deliver the configuration, customization, data migration, integration, training, and change management work. In many ERP engagements — particularly where the software vendor does not perform direct implementation — the implementation partner has more influence over project success than the software product itself, since even a well-fit ERP platform can fail through poor configuration, inadequate change management, or weak project governance.

This decision may run as a separate procurement track from software selection, a combined track (vendor proposes their own or an approved partner), or a two-stage process (software selected first, then a competitive partner selection against that specific platform).

### Partner Sourcing Models

| Model | Description | Trade-offs |
| --- | --- | --- |
| Vendor's own professional services arm | The software vendor directly implements via an internal delivery team | Deep product expertise; less price competition; potential conflict of interest in vendor issue escalation |
| Vendor-certified reseller/partner | An independent SI certified/authorized by the software vendor | Balances product expertise with independent accountability; certification tiers vary in depth |
| Independent systems integrator | A consultancy with multi-platform expertise, not exclusively tied to one ERP vendor | Greater objectivity in configuration decisions; may have shallower platform-specific depth than a dedicated partner |
| Boutique/regional specialist | Smaller firm often specializing in a specific industry vertical or region (e.g., LGU/government ERP specialists) | Strong contextual/regulatory fit; capacity and bench-depth risk on larger engagements |

### Evaluation Criteria

#### 1. Platform-Specific Expertise and Certification

- Vendor certification level/tier held by the partner organization (not just individual consultants)
- Number of certified consultants specifically on the proposed product version, not an older version
- Depth of experience with the specific modules in scope (e.g., a partner strong in financials may have thin bench strength in inventory/warehouse management)

#### 2. Relevant Implementation Track Record

- Number of completed implementations of comparable scale (user count, transaction volume, module scope)
- **Sector/domain relevance** — for government/LGU ERP, prior public-sector implementation experience is highly material given the distinct budgeting cycles, procurement compliance, and audit requirements involved
- Reference-checkable implementations, ideally including at least one of comparable organizational complexity and, where possible, of comparable sector

#### 3. Proposed Team Composition and Continuity

- **Named resources vs. generic role descriptions** — proposals listing specific named consultants with resumes are materially more reliable than proposals describing only generic roles ("a senior functional consultant will be assigned")
- **Key person continuity commitments** — contractual commitment that named lead resources (project manager, lead functional consultant) will remain assigned for a minimum duration, with defined replacement/approval procedures if substitution is needed
- **Onshore/offshore/nearshore delivery mix** — clarity on which team members are client-facing vs. backend delivery, and the implications for communication cadence and timezone alignment

#### 4. Implementation Methodology

- Defined, documented methodology (e.g., a structured phase-gate approach: Prepare → Design → Build → Test → Deploy → Stabilize) rather than an ad hoc approach
- Data migration methodology — specific approach to extraction, cleansing, validation, and reconciliation, including how migration errors are identified and corrected
- Testing methodology — unit testing, system integration testing (SIT), user acceptance testing (UAT) approach and defect management process
- Change management and training methodology — how end-user adoption is planned and measured, not treated as an afterthought bolted onto the technical plan

#### 5. Financial and Organizational Stability

- Partner organization's financial viability — relevant for multi-year engagements where partner insolvency mid-project is a material risk
- Bench depth/capacity relative to concurrent commitments — a partner overcommitted across simultaneous projects risks resource conflicts during the engagement
- Local presence/support model, particularly relevant where on-site presence is required for workshops, training, or regulatory reasons

#### 6. Commercial Structure and Risk-Sharing

- **Pricing model**: time-and-materials (T&M) vs. fixed-price vs. milestone-based — each shifts risk differently between customer and partner
- **Warranty/hypercare period terms** — post-go-live support commitment included in the base price vs. billed separately
- **Change order rate transparency** — whether rate cards for additional scope are defined upfront (see Contract Negotiation and SLAs)

### Weighted Evaluation Approach

Implementation partner selection typically applies the same weighted scoring model methodology used in software vendor evaluation, with a criteria set adapted to delivery capability rather than product functionality:

| Criterion Category | Typical Weight Range |
| --- | --- |
| Platform/domain expertise and certifications | 20–25% |
| Track record and reference quality | 20–25% |
| Proposed team quality and continuity | 20–25% |
| Methodology rigor (migration, testing, change management) | 15–20% |
| Commercial terms and risk-sharing structure | 10–15% |
| Financial/organizational stability | 5–10% |

[Inference] These weight ranges reflect common practice emphasis on team quality and track record over pure commercial price competitiveness, since implementation partner underperformance is a frequently cited root cause of ERP project failure in industry post-mortems — however, actual weight allocation should reflect organization-specific risk tolerance rather than being treated as a fixed standard.

### Reference Checking Methodology

Reference checks for implementation partners should go beyond a scripted satisfaction call:

- **Structured reference questionnaire** covering: schedule adherence, budget adherence, team continuity actually experienced (vs. promised), quality of change management support, and willingness to re-engage the same partner
- **Site visits or peer conversations** with the referenced organization's project sponsor, not only the IT lead, to capture business-side perception of the engagement
- **Off-list reference requests** — asking the partner for references from projects *not* on their curated list can surface a more candid picture, though this is not always obtainable
- **Verification of named team members** — confirming that consultants named in the proposal were actually assigned to the referenced project, not simply used as track-record credentials

### Request for Proposal (RFP) Structuring for Partner Selection

A partner-selection RFP typically requests:

1. Company profile, certifications, and financial statements
2. Named team CVs with certification evidence and utilization commitment percentage
3. Detailed methodology document with phase-level deliverables
4. Minimum of 3 comparable reference implementations with contact details
5. Draft project plan/timeline based on the specific scope provided
6. Detailed commercial proposal broken down by phase/deliverable
7. Sample deliverable artifacts from prior engagements (e.g., a sample test script, a sample training plan) to assess documentation quality

```mermaid
flowchart TD
    A[Define Scope & RFP] --> B[Issue RFP to Shortlisted Partners]
    B --> C[Proposal Evaluation - Weighted Scoring]
    C --> D[Reference Checks]
    D --> E[Named Team Verification]
    E --> F{Team Available as Proposed?}
    F -->|No| G[Request Revised Team Commitment]
    F -->|Yes| H[Oral Presentation / Team Interview]
    H --> I[Contract Negotiation]
    I --> J[Partner Selected]
```

### Governance Structures to Establish Post-Selection

Selecting the partner is not the end of the risk management process — the engagement's governance structure determines whether the selected team performs as evaluated:

- **Joint steering committee** — customer and partner leadership meeting at a defined cadence (typically bi-weekly or monthly) to review status, risks, and escalations
- **RACI matrix** — clear definition of Responsible/Accountable/Consulted/Informed roles across both organizations for key decisions and deliverables
- **Escalation path** — defined levels of escalation (project team → steering committee → executive sponsors) with response-time expectations at each level
- **Independent Quality Assurance (QA)/Project Management Office (PMO) oversight** — particularly for large public-sector engagements, an independent third-party QA function separate from the delivery partner can provide objective status reporting to the governing body

### Public Sector / LGU-Specific Considerations

- **Procurement track alignment**: Implementation partner selection in government procurement often must follow a formal competitive bidding process (RFP/ITB) separate from or combined with software selection, governed by applicable procurement law — sole-sourcing a partner without competitive process is frequently restricted except under specific conditions
- **Eligibility and accreditation requirements**: Public-sector bidding may require the partner to hold specific government-recognized business registrations, tax clearances, or accreditation (e.g., PhilGEPS registration in the Philippine context) as an eligibility gate prior to technical evaluation
- **Local presence/support requirements**: LGU engagements often weight local (in-country or in-region) presence and support capability more heavily than a purely remote/offshore delivery model would receive, given on-site workshop and training needs and potential connectivity constraints

[Unverified] Specific eligibility, accreditation, and competitive-bidding requirements applicable to implementation partner procurement vary by jurisdiction and procuring entity type, and should be confirmed against the applicable procurement law and the LGU's Bids and Awards Committee (BAC) guidelines rather than assumed from general private-sector practice.

### Common Pitfalls

- **Evaluating the proposal team, not the assigned team** — accepting a strong proposal without contractually binding the specific named resources, resulting in a "bait and switch" where junior or different staff are assigned at project start
- **Underweighting change management capability** — focusing evaluation heavily on technical/functional configuration expertise while treating training and adoption support as a minor line item
- **Ignoring partner capacity/bench depth** — selecting a partner already heavily committed to concurrent engagements, leading to resource conflicts and schedule slippage
- **Reference check superficiality** — accepting only vendor-curated references without independent verification or off-list reference attempts
- **Treating partner selection as purely a cost exercise** — awarding to the lowest-cost proposal without adequately weighting delivery risk factors, particularly problematic in strict lowest-bid public procurement frameworks unless technical scoring is properly weighted alongside cost
- **No governance structure defined pre-contract** — leaving steering committee cadence, escalation paths, and RACI undefined until after issues have already begun to surface mid-project

### Related Topics

- Contract Negotiation and Service Level Agreements
- Weighted Scoring Models for Vendor Evaluation
- Change Management and User Adoption Strategies
- Project Governance Structures and Steering Committees
- Data Migration Strategy and Methodology
- RACI Matrix Development for ERP Projects
- Public Procurement Compliance for IT Services (PhilGEPS/BAC Processes)