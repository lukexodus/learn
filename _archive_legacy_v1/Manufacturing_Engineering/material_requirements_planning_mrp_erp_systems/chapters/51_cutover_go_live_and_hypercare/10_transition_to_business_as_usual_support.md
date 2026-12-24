## Transition to Business as Usual Support

### Overview

Transition to business as usual (BAU) support is the formal handoff process by which system ownership, support responsibility, and governance move from the project's elevated hypercare structure to the organization's permanent operating model. It is the final structural milestone of the implementation lifecycle, converting temporary, project-funded support into sustainable, budgeted, ongoing operations.

### Distinguishing BAU Transition from Hypercare Exit

**Key Points**

- Hypercare exit (covered under the hypercare support model) is a staffing and intensity tapering decision based on issue volume and stability metrics; BAU transition is the broader organizational and governance handoff of which hypercare tapering is only one component
- BAU transition encompasses budget ownership, support team structure, governance authority, and system change management processes moving to permanent organizational functions — not merely a reduction in support headcount
- A system can exit hypercare (issue volume has stabilized) while BAU transition remains incomplete (permanent support team not yet fully trained, governance structure not yet formalized), so the two should be tracked as related but distinct milestones

### Components of the BAU Transition

#### Support Structure Handoff

**Key Points**

- Permanent help desk/IT operations team assumes Tier 1 and Tier 2 support responsibility, having received structured knowledge transfer from hypercare specialists during the taper period
- Complex diagnostic capability (particularly for MRP/planning logic issues) is either retained within a designated permanent specialist role or formally routed to a defined escalation path (internal center of excellence, or vendor/implementation partner support contract)
- Super users transition from their intensive hypercare floor-support role into the ongoing sustainment role described in adoption metrics and sustainment — a continuation of engagement rather than a disengagement
- Support tooling (ticketing system, knowledge base) transitions from any temporary hypercare-specific tracking mechanism to the organization's standard, permanent service management platform

#### Governance Handoff

- Change control authority for configuration and process changes moves from the project steering committee to the organization's standard IT governance and change advisory board (or equivalent permanent structure)
- Process ownership, as defined during role mapping and job aids, is confirmed as active and functioning under the named permanent process owners rather than project team members acting in an interim capacity
- Data governance responsibilities (master data stewardship, ongoing data quality monitoring) transition to a permanent data governance function or designated data steward role

#### Budget and Resourcing Handoff

**Key Points**

- Support staffing, licensing, and ongoing system costs move from project budget to permanent operating budget — a transition that should be planned and approved well before hypercare exit to avoid a funding gap
- Sustainment activities identified in adoption metrics and sustainment (refresher training, job aid maintenance, periodic audits) require a designated ongoing budget line rather than relying on residual project funds
- Any planned system enhancements deferred during the initial implementation (a common outcome of scope management) should have a clear post-transition prioritization and funding process rather than being informally forgotten once the project team disbands

#### Documentation and Knowledge Transfer

**Key Points**

- Configuration documentation, data dictionaries, and process documentation compiled during the project are formally handed to the permanent support team, with a defined owner responsible for keeping them current post-transition
- Issue resolution knowledge accumulated during hypercare (see issue triage and stabilization) is consolidated into the permanent support team's knowledge base rather than remaining in informal hypercare tracking logs
- Job aids and training materials transition to the same ongoing governance and version control model described in role mapping and job aids, with a named permanent content owner

### BAU Transition Readiness Criteria

| Criterion | Readiness Indicator |
| --- | --- |
| Support staffing | Permanent Tier 1/2 team trained, tested against real hypercare-derived scenarios |
| Issue stability | Hypercare exit criteria met (see hypercare support model) |
| Escalation path | Complex/specialist issue routing defined and tested at least once during hypercare taper |
| Governance structure | Change control authority formally reassigned with documented approval workflow |
| Budget | Ongoing operating budget approved and active |
| Documentation | Configuration and process documentation transferred and accessible to permanent team |
| Super user program | Ongoing role, time allocation, and expectations formally defined |
| Adoption metrics | Baseline established and reporting cadence assigned to a permanent owner |

### Transition Process Flow

```mermaid
flowchart TD
    A[Hypercare Stability Confirmed] --> B[Knowledge Transfer to Permanent Support Team]
    B --> C[Permanent Team Shadow/Co-Support Period]
    C --> D[Governance Authority Reassigned]
    D --> E[Budget Transition to Operating Budget]
    E --> F[Documentation Handoff Confirmed]
    F --> G{All Readiness Criteria Met?}
    G -->|No| H[Extend Transition Period / Close Gaps]
    H --> C
    G -->|Yes| I[Formal BAU Transition Declaration]
    I --> J[Project Team Stand-Down]
    J --> K[Ongoing Sustainment Program Active]
```

### Co-Support / Shadow Period

**Key Points**

- Rather than an abrupt handoff, a defined co-support period where permanent support staff handle issues with hypercare specialists available as backup builds confidence and surfaces knowledge gaps while a safety net still exists
- Duration is typically scaled to system complexity and issue residual volume — a straightforward, low-customization implementation may need a short shadow period, while a highly customized MRP configuration with complex planning logic often warrants an extended overlap
- Success criteria for exiting the shadow period should mirror hypercare exit criteria in spirit: the permanent team resolving a defined proportion of issues independently, with escalations trending downward

### Ongoing Governance Model Post-Transition

**Key Points**

- Standard change control process for configuration changes, distinct from the emergency change procedures used during active stabilization, becomes the default going forward
- Periodic governance cadence (e.g., quarterly review) continues the adoption metrics and sustainment monitoring rhythm, now owned by permanent business and IT leadership rather than the project steering committee
- A defined process for evaluating and prioritizing enhancement requests (features or improvements identified but not implemented during the original project) prevents these from being lost in the transition or handled inconsistently

### Common Transition Pitfalls

**Key Points**

- **Premature Project Team Stand-Down**: Disbanding the project team before permanent support has demonstrated independent capability, leaving a capability gap precisely when hypercare's safety net is also being removed
- **Undefined Specialist Escalation Path**: No clear route for complex MRP/planning issues once project-team expertise is no longer readily available, causing such issues to languish or be under-resolved
- **Governance Vacuum**: Change control authority ambiguously split between departing project governance and not-yet-established permanent governance, allowing unauthorized or uncoordinated changes during the gap
- **Documentation Decay Starting Immediately**: Without a named permanent documentation owner, configuration and process documentation begins drifting out of date from the moment of transition, undermining its value for future troubleshooting or onboarding

**Example**

A manufacturer plans an eight-week co-support period following hypercare exit, during which the permanent help desk team independently resolves 85% of Tier 1/2 tickets by week four and 96% by week seven, with the remaining issues routed to a newly designated internal MRP specialist (a former project team member retained in a permanent role) rather than to the now-departed implementation consultants. The formal BAU transition declaration occurs at week eight, coinciding with the operating budget activation and the steering committee's final meeting, at which governance authority is formally reassigned to the permanent IT change advisory board.

**Conclusion**

Transition to business as usual support is the structural completion of the implementation lifecycle, converting temporary project scaffolding — elevated staffing, project governance, project budget — into durable organizational capability. Its success depends on treating the handoff as a planned, criteria-based process with an overlap period for knowledge transfer, rather than an abrupt cutoff triggered solely by the project's calendar end date.

**Next Steps**

- Hypercare Support Model
- Adoption Metrics and Sustainment
- Post Go Live Review and Lessons Learned
- Change Control and Configuration Governance Post-Go-Live
- Super User Network Long-Term Role Definition