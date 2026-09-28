## System Integrator and Vendor Management


### Overview

System Integrator (SI) and vendor management addresses the ongoing discipline of managing the commercial and delivery relationship with the implementation partner and software vendor throughout the project lifecycle — distinct from the one-time selection decisions covered under Implementation Partner Selection and Reference Checks and Due Diligence. Where selection determines *which* partner and vendor to engage, ongoing management determines *how the relationship actually performs* once the contract is signed: how performance is monitored, how issues are escalated and resolved, how multiple vendors/parties are coordinated when more than one is involved, and how the relationship is governed toward the shared (though not always perfectly aligned) goal of successful implementation.

This discipline sits at the intersection of several previously covered topics: it operationalizes the SLA and contract terms established under Contract Negotiation and Service Level Agreements, feeds into and draws from the broader governance structures covered under Governance: Steering Committee, PMO, and Design Authority, and directly affects the risk and issue patterns covered under Risk, Issue, and Dependency Management.

### The Multi-Party Vendor Landscape

Most ERP implementations involve more than a single vendor relationship, and effective vendor management requires clarity on how these parties relate to one another:

| Party | Role | Typical Relationship Structure |
| --- | --- | --- |
| Software vendor (e.g., SAP, Oracle, Microsoft) | Owns the product, licensing, and product roadmap | May or may not directly deliver implementation services |
| Prime implementation partner/SI | Leads delivery, holds primary contractual accountability for implementation outcomes | Primary point of accountability for the customer |
| Subcontractors/specialist partners | Provide specialized capability the prime SI lacks in-house (e.g., a specific integration platform specialist, a data migration tooling vendor) | Typically contracted to and managed by the prime SI, though the customer retains interest in their performance |
| Third-party software vendors | Provide adjacent tools (middleware, reporting/BI add-ons, specialized industry modules) | May have separate direct contracts with the customer, or be bundled through the prime SI |
| Independent QA/PMO (where used) | Provides independent oversight, per the governance models discussed under project governance | Contracted separately from the delivery partner specifically to preserve independence |

```mermaid
flowchart TD
    A[Customer] --> B[Software Vendor]
    A --> C[Prime Implementation Partner/SI]
    A -.optional direct relationship.-> D[Third-Party Software Vendors]
    A -.optional.-> E[Independent QA/PMO]
    C --> F[Subcontractors/Specialist Partners]
    B -.roadmap/licensing escalation.-> C
```

### Vendor Management Governance Structure

#### Dedicated Vendor Management Function

For larger implementations, a dedicated vendor management role or function (distinct from the day-to-day PMO function covered under project governance) is responsible for:

- **Contract compliance monitoring** — tracking whether the SI/vendor is meeting its contractual obligations (deliverables, SLAs, named-resource commitments) as distinct from tracking overall project schedule/budget performance
- **Relationship governance** — managing the cadence of vendor performance reviews, escalation conversations, and commercial discussions (change order negotiation, renewal discussions) separate from day-to-day delivery coordination
- **Multi-vendor coordination** — where multiple vendors/SIs are involved (e.g., a prime SI plus a separate specialist integration vendor), coordinating responsibility boundaries and resolving disputes about which party is accountable for a given issue

#### Vendor Performance Review Cadence

| Review Type | Frequency | Focus |
| --- | --- | --- |
| Operational delivery review | Weekly/bi-weekly | Day-to-day progress, immediate blockers — typically folded into standard PMO status reporting |
| Formal vendor performance review | Monthly or quarterly | SLA compliance, named-resource continuity, contract deliverable status, relationship health |
| Executive/commercial review | Quarterly or at major milestones | Strategic relationship health, commercial terms performance, escalated issues requiring executive-level resolution |

### SLA and Contract Compliance Tracking

Building directly on the SLA metrics and remedies established under Contract Negotiation and Service Level Agreements, ongoing vendor management requires operationalizing that tracking:

- **SLA metric dashboards** — regularly updated tracking of actual performance (response times, resolution times, availability where applicable) against contracted targets, ideally sourced from the vendor's own ticketing/service management system rather than relying solely on vendor-self-reported summaries
- **Service credit tracking and enforcement** — actively tracking when SLA targets are missed and ensuring contractually-owed service credits are actually claimed and applied, rather than allowing missed targets to go unaddressed due to relationship-management reluctance to "make a fuss"
- **Named-resource continuity verification** — ongoing verification (not just at contract signing) that named key resources remain assigned as committed, with the formal substitution/approval process invoked when changes are proposed
- **Change order rate compliance** — verifying that change order pricing for additional scope aligns with the pre-negotiated rate card, rather than allowing rate drift over the course of a long engagement

### Issue Escalation and Relationship Management

#### Structured Escalation vs. Relationship Preservation

A recurring tension in vendor management is balancing the need for firm, structured escalation of genuine performance issues against the desire to preserve a collaborative working relationship, since most ERP implementations require sustained cooperation over months or years and an unnecessarily adversarial posture can itself undermine delivery. Effective practice generally separates:

- **Operational issue resolution** — day-to-day technical/functional issues resolved collaboratively at the working level, per the issue management practices covered under Risk, Issue, and Dependency Management
- **Performance escalation** — a distinct, more formal escalation track specifically for patterns of underperformance (repeated missed deadlines, quality issues, resource continuity problems) that require vendor governance-level attention rather than working-level problem-solving

#### Escalation Path for Vendor Performance Issues

```mermaid
flowchart TD
    A[Performance Issue Identified] --> B[Working-Level Discussion with SI Delivery Lead]
    B -->|Unresolved or Pattern Emerging| C[Formal Performance Review Discussion]
    C -->|Unresolved| D[Executive-to-Executive Escalation]
    D -->|Unresolved| E[Contractual Remedy Invocation - Service Credits, Cure Period]
    E -->|Unresolved / Chronic| F[Termination for Cause Consideration]
```

This mirrors, but is distinct from, the general project issue escalation path covered under Risk, Issue, and Dependency Management — vendor performance escalation specifically engages the contractual mechanisms (service credits, cure periods, chronic-failure clauses) established during Contract Negotiation and Service Level Agreements, which working-level project issue resolution does not typically invoke.

### Managing Multiple Vendors and Subcontractors

#### Responsibility Boundary Definition

When multiple vendors or a prime SI plus subcontractors are involved, ambiguity about responsibility boundaries is a common source of delay and finger-pointing when issues arise. Effective multi-vendor management establishes:

- **Clear interface/boundary definition** — explicit documentation of which party owns which specific component, interface, or deliverable, particularly at integration points between systems or workstreams owned by different parties
- **Single point of accountability to the customer** — typically the prime SI holds overall accountability to the customer even for subcontracted work, meaning subcontractor performance issues are the prime SI's responsibility to resolve rather than something the customer manages directly with the subcontractor
- **Joint issue resolution protocols** — for issues spanning multiple vendors' components (e.g., an integration failure where it's unclear whether the ERP configuration or the middleware platform is at fault), a defined joint troubleshooting protocol prevents each vendor from simply pointing at the other without a structured path to resolution

#### RACI for Multi-Vendor Scenarios

| Activity | Prime SI | Software Vendor | Specialist Subcontractor | Customer |
| --- | --- | --- | --- | --- |
| Core ERP configuration | Responsible/Accountable | Consulted (product questions) | — | Informed |
| Product defect resolution | Responsible (escalates) | Accountable (fixes) | — | Informed |
| Specialized integration platform setup | Accountable (overall) | — | Responsible | Informed |
| Cross-system integration testing | Accountable | Consulted | Consulted | Informed |
| Contract/commercial issues | — | — | — | Accountable (with Prime SI as Responsible for subcontracted commercial issues) |

### Software Vendor Relationship (Distinct from SI Relationship)

Where the software vendor is not the direct implementation partner, a separate but related relationship requires its own management attention:

- **Product roadmap alignment** — ongoing visibility into the vendor's product roadmap, particularly for any gap-resolution decisions that assumed a future product capability rather than committing to custom development
- **Licensing compliance and true-up management** — tracking actual usage against licensed entitlements (user counts, module usage) to avoid compliance exposure or unexpected true-up costs, particularly relevant for consumption-based or tiered licensing models covered under Licensing Models
- **Support ticket escalation for product defects** — a distinct escalation path from general implementation issues, specifically for genuine product defects that require vendor engineering resolution rather than SI-level configuration fixes
- **Renewal and relationship planning** — for subscription-based licensing, proactively managing the renewal relationship and any renegotiation opportunity well before contract renewal deadlines, rather than treating renewal as a passive, automatic event

### Vendor Management Across the Project Lifecycle

| Phase | Vendor Management Focus |
| --- | --- |
| Contract execution | Establishing performance tracking baseline, confirming named resources, setting review cadence |
| Design/Build | Named-resource continuity verification, SLA tracking begins for any live support components, change order rate compliance |
| Testing | Defect resolution turnaround tracking against contracted commitments, escalation of quality patterns |
| Deployment | Heightened monitoring during cutover, verification of contracted hypercare/warranty support commitments |
| Post-go-live/Run | Full SLA compliance tracking activates, transition from implementation-focused to ongoing operational vendor relationship management |

### Public Sector / LGU-Specific Considerations

- **Procurement-bound vendor management flexibility**: Unlike private-sector vendor relationships, which can sometimes be renegotiated or restructured relatively fluidly, LGU vendor management operates within the bounds of the original competitively-bid contract — significant changes to vendor responsibility, scope, or commercial terms may require formal contract amendment processes rather than informal bilateral adjustment, which should inform how vendor management issues are approached and escalated
- **Multi-vendor accountability in public bidding**: Where an LGU procurement involves separately-bid software licensing and implementation services (rather than a single bundled award), the absence of a single prime contractor accountable for the whole solution can create the responsibility-boundary ambiguity discussed above in a more procedurally rigid context — LGUs in this situation benefit from especially explicit interface documentation and joint issue-resolution protocols established at contract execution, since informally renegotiating responsibility boundaries later may be procedurally difficult
- **Audit visibility into vendor performance management**: Government audit review may examine not only whether the vendor delivered contracted scope, but whether the LGU actively managed and enforced contractual performance provisions (e.g., whether SLA service credits owed were actually claimed) — passive vendor management that fails to enforce contractual remedies can itself become an audit observation regarding fund stewardship

[Unverified] The specific procedural requirements for contract amendment, the mechanisms for addressing multi-vendor responsibility disputes under public procurement law, and applicable audit standards for vendor performance management vary by jurisdiction, and should be confirmed with the LGU's Bids and Awards Committee, legal office, and audit liaison rather than assumed from general private-sector vendor management practice.

### Common Pitfalls

- **No dedicated vendor management function distinct from project delivery management** — conflating day-to-day delivery coordination with contract/performance governance, resulting in performance issues being handled only informally at the working level even when a pattern warrants formal escalation
- **SLA tracking that relies solely on vendor self-reporting** — accepting vendor-provided performance summaries without independent verification, reducing the practical enforceability of SLA commitments
- **Service credits owed but never claimed** — allowing contractually-owed remedies to go unclaimed due to relationship-management reluctance, undermining the practical value of the SLA negotiated during contracting
- **Ambiguous subcontractor accountability** — allowing the prime SI to deflect subcontractor performance issues back to the customer, rather than holding the prime SI accountable as the single point of contact per standard multi-vendor structure
- **Passive software vendor relationship management** — treating the underlying software vendor relationship as static once the SI relationship is established, missing opportunities for roadmap input, licensing optimization, or early renewal negotiation
- **Escalating every operational issue to executive level** — failing to distinguish routine working-level issue resolution from genuine performance-pattern escalation, either overwhelming executive relationships with minor issues or, conversely, allowing genuine patterns to persist unescalated because the team is reluctant to "escalate" at all

### Related Topics

- Contract Negotiation and Service Level Agreements
- Implementation Partner Selection
- Governance: Steering Committee, PMO, and Design Authority
- Risk, Issue, and Dependency Management
- Licensing Models: Perpetual, Subscription, and Consumption Based
- Post-Implementation Support Models and Benefits Realization Tracking
- Reference Checks and Due Diligence