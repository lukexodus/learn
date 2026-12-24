## Project Team Structure and Roles


### Overview

ERP project team structure defines the specific roles, reporting relationships, and staffing model required to execute the implementation — distinct from the governance bodies (Steering Committee, PMO, Design Authority) covered separately, though closely interlocking with them. Where governance structures determine *who decides*, project team structure determines *who does the work*: who configures the system, who validates business requirements are met, who migrates data, and who prepares the organization for change.

A well-structured ERP project team blends three distinct skill populations that rarely report through the same organizational line in business-as-usual operations: the customer's own business and IT staff, the implementation partner's delivery team, and (where used) the software vendor's own resources — each bringing different knowledge (business process expertise vs. platform expertise vs. product roadmap authority) that must be coordinated toward a single delivery outcome.

### Core Team Structure

```mermaid
flowchart TD
    A[Executive Sponsor] --> B[Project Manager - Customer]
    A --> C[Project Manager - Partner]
    B --> D[Business Process Owners]
    B --> E[Change Management Lead]
    C --> F[Solution Architect]
    C --> G[Functional Consultants]
    C --> H[Technical Consultants]
    D --> I[Subject Matter Experts / Key Users]
    F --> J[Data Migration Lead]
    F --> K[Integration Lead]
    G --> L[Module Configuration Teams]
    I --> M[End Users]
```

### Customer-Side Roles

#### Executive Sponsor

Covered in depth under Executive Sponsorship and Business Case Approval; within the project team structure, the sponsor sits above day-to-day team structure as the ultimate accountability holder and escalation point, typically engaging through the Steering Committee rather than direct day-to-day project involvement.

#### Customer Project Manager

- Co-manages the project alongside the partner's project manager in most engagement models, representing the customer organization's interests, resource commitments, and internal coordination
- Responsible for internal customer-side resource availability — ensuring business process owners, subject matter experts, and key users show up for workshops, testing, and training as scheduled
- Serves as the primary internal communication channel between the project team and the broader customer organization, including change management messaging coordination

#### Business Process Owners

- Senior representatives from each major functional area in scope (Finance, HR, Procurement, Inventory), holding decision authority over process design choices within their domain
- Responsible for validating that configured/designed processes meet actual business needs, and for formally signing off on functional design documents and UAT results within their area
- Serve on or closely interface with the Design Authority for cross-functional design consistency and the Steering Committee for escalated departmental conflicts

#### Subject Matter Experts (SMEs) / Key Users

- Operational staff with deep working knowledge of current-state processes, providing the detailed process knowledge needed during requirements validation, fit-to-standard workshops, and UAT
- Distinguished from business process owners by seniority/decision authority: SMEs provide detailed process knowledge and testing execution, while process owners hold sign-off authority
- Often become **super users** post-go-live — the first line of peer support for end users adjusting to the new system, and typically the most invested advocates for adoption if genuinely engaged throughout the project rather than only consulted at the end

#### Change Management Lead

- Owns the organizational change management workstream: stakeholder engagement planning, communication strategy, training needs analysis, and adoption measurement
- Frequently under-resourced relative to its importance; a dedicated change management lead (rather than treating change management as an informal PM add-on responsibility) is associated with materially better adoption outcomes in ERP implementation literature
- Coordinates closely with the training delivery function and with business process owners to ensure messaging about process change is consistent and reinforced by visible leadership

#### Internal IT/Technical Team

- Infrastructure, security, and technical support staff who will ultimately own ongoing system administration post-go-live
- Critical to involve during the implementation itself (not only at handover) so that knowledge transfer occurs progressively rather than as a compressed, high-risk activity at project close
- Responsible for coordinating with the implementation partner on environment provisioning, network/security configuration, and integration with existing internal systems

### Implementation Partner-Side Roles

#### Partner Project Manager / Engagement Manager

- Manages the partner's delivery team, commercial relationship, and contractual deliverable tracking
- Co-owns overall project schedule and budget performance alongside the customer PM, with accountability specifically for the partner's contracted scope and deliverables

#### Solution/Lead Architect

- Holds overall technical and functional design authority for the solution, typically chairing or co-chairing the Design Authority described under project governance
- Responsible for ensuring cross-module design consistency, evaluating customization requests against architectural principles, and maintaining the overall solution blueprint
- For platform-specific methodologies, this role often corresponds to the individual leading Solution Blueprint Reviews (Microsoft Success by Design) or equivalent architecture governance activities in SAP Activate/Oracle TCM

#### Functional Consultants

- Module or process-area specialists (e.g., a Finance functional consultant, a Procurement functional consultant) responsible for configuring the system per the approved design, running fit-to-standard or fit-gap workshops, and supporting UAT
- Typically the role where platform certification and depth of prior implementation experience most directly affects delivery quality — evaluated heavily during implementation partner selection due diligence
- Often organized into module-specific sub-teams for larger implementations, each reporting to the Solution Architect for cross-module consistency

#### Technical Consultants / Developers

- Responsible for custom development (where fit-gap analysis determines customization is necessary), interface/integration build, and technical configuration beyond standard functional consultant scope
- Includes specialized roles for larger implementations: integration developers, report/analytics developers, and security/role configuration specialists

#### Data Migration Lead/Team

- Owns the data migration workstream specifically: extraction, transformation, cleansing, load, and reconciliation across mock conversion cycles through to final production migration
- Frequently understaffed relative to the actual effort required, since data migration effort is consistently underestimated during planning — a dedicated, adequately resourced data migration lead (rather than folding this into general functional consultant responsibilities) reduces this risk

#### Integration Lead

- Owns the technical integration workstream — designing, building, and testing interfaces between the ERP and other systems (legacy systems retained, external portals, banking/payment interfaces)
- For LGU implementations, this role often carries particular importance given the likely need for integration with existing government financial management systems, treasury systems, or citizen-facing service portals

#### Quality Assurance/Test Lead

- Owns overall test strategy and execution coordination across unit testing, system integration testing, and UAT support, including defect log management and severity triage coordination
- For larger or higher-risk engagements, may operate as an independent function reporting separately from the delivery team, providing more objective quality assessment

### Vendor-Side Roles (Where Applicable)

Depending on the engagement model (vendor's own professional services team vs. an independent certified partner vs. a purely independent SI), the software vendor itself may provide:

- **Vendor Solution Architect/FastTrack-equivalent resource** — for cloud platforms with a vendor-run success program (e.g., Microsoft's FastTrack, SAP's equivalent enablement resources), a vendor-side architect may participate in specific governance reviews (such as Success by Design's Solution Blueprint Review) without being part of the day-to-day delivery team
- **Product/roadmap escalation contact** — a vendor-side contact for escalating product defects, roadmap questions, or licensing issues that fall outside the implementation partner's remit

### Role Sizing by Project Scale

| Project Scale | Typical Team Structure |
| --- | --- |
| Small (single module, limited user base) | Single customer PM (often part-time), single partner PM/lead consultant combined role, 1-2 functional consultants covering multiple areas, part-time SME involvement |
| Mid-size (multiple modules, moderate user base) | Dedicated customer and partner PMs, dedicated Solution Architect, functional consultants per major module, dedicated data migration and integration leads, dedicated change management lead |
| Large/Enterprise (multi-module, multi-wave, large user base) | Full PMO structure, dedicated Design Authority with module-specific sub-architects, module-specific functional and technical teams, dedicated testing/QA function, dedicated organizational change management team (not just a single lead), potentially independent third-party QA/PMO oversight |

### RACI at the Team-Role Level

Building on the governance-level RACI matrix (covered under Governance: Steering Committee, PMO, and Design Authority), a team-level RACI clarifies day-to-day operational responsibility:

| Activity | Responsible | Accountable | Consulted | Informed |
| --- | --- | --- | --- | --- |
| Module configuration | Functional Consultant | Solution Architect | Business Process Owner | Customer PM |
| Data migration execution | Data Migration Lead | Partner PM | Business Process Owner (data validation) | Steering Committee |
| UAT test case execution | SME/Key User | Business Process Owner | Functional Consultant | QA Lead |
| Change communication | Change Management Lead | Customer PM | Business Process Owners | All stakeholders |
| Cutover execution | Technical Consultant/Integration Lead | Solution Architect | Customer IT Team | Steering Committee |

### Team Continuity and Named-Resource Commitments

As covered under Implementation Partner Selection, a recurring risk in ERP project team structure is the gap between the team composition proposed during partner selection and the team actually assigned once the project begins. Effective team structure governance includes:

- **Named-resource contractual commitments** — binding the specific consultants named in the proposal to the engagement, with defined substitution/approval procedures if a named resource must be replaced
- **Key-person continuity clauses** — particularly for the Solution Architect and lead functional consultant roles, given the outsized influence these roles have on design consistency and cross-module coherence
- **Customer-side backfill planning** — ensuring business process owners and SMEs seconded to the project have their regular operational responsibilities backfilled, since inadequate backfill planning is a common cause of customer-side resource unavailability that delays workshops, UAT, and training

### Public Sector / LGU-Specific Considerations

- **Civil service staffing constraints**: LGU project teams often draw customer-side SMEs and business process owners from existing civil service staff without dedicated project-only headcount, making backfill planning and protected time allocation for project participation a particularly acute constraint requiring explicit administrative arrangement (e.g., formal designation/detail orders) rather than informal secondment
- **Institutional knowledge retention**: Given civil service tenure patterns and potential staff reassignment across administrations, deliberately structuring the internal IT/technical team's involvement for genuine knowledge transfer (rather than passive observation) is particularly important for sustaining post-implementation system ownership within the LGU itself
- **Multi-office SME coordination**: Where an LGU ERP spans multiple offices or departments (e.g., Treasury, Budget, Accounting, General Services), business process owner representation needs deliberate coordination to ensure each office's specific procedural requirements (which may vary based on local ordinances or established local practice, in addition to standard national government accounting requirements) are genuinely represented in the team structure rather than assumed to be uniform across offices

[Unverified] The specific administrative mechanisms available for detailing or formally assigning civil service staff to ERP project team roles, and any applicable civil service commission guidelines governing such arrangements, vary by jurisdiction and should be confirmed with the LGU's human resources and legal offices rather than assumed from general private-sector staffing practice.

### Common Pitfalls

- **Part-time SME/business process owner engagement without protected time** — nominally assigning SMEs to the project without genuinely protecting their time from competing operational duties, resulting in workshop and UAT delays
- **Change Management Lead treated as an afterthought role** — folding change management responsibility informally into the project manager's already-full role rather than dedicating a genuinely resourced function
- **Data migration understaffing** — treating data migration as a subset of general functional consultant work rather than a dedicated workstream with its own lead and adequate resourcing
- **No named-resource contractual commitment** — accepting a strong proposed team during partner selection without binding contractual commitments, risking a materially different (often more junior) team once the engagement begins
- **Internal IT team excluded until handover** — involving the customer's own IT/technical staff only at project close for a compressed knowledge transfer, rather than progressively throughout implementation
- **Unclear boundary between SME and business process owner authority** — creating confusion about who holds actual sign-off authority for design and UAT decisions when the distinction between detailed process knowledge (SME) and decision authority (process owner) is not clearly established

### Related Topics

- Governance: Steering Committee, PMO, and Design Authority
- Implementation Partner Selection
- Change Management and User Adoption Strategies
- Data Migration Strategy and Methodology
- User Acceptance Testing (UAT) Design and Governance
- Project Charter, Scope, and Work Breakdown Structure
- Post-Implementation Support Models and Benefits Realization Tracking