## Center of Excellence Models


### Overview

A Center of Excellence (CoE) is a permanent, dedicated organizational structure that consolidates ERP/MRP expertise, governance authority, and continuous improvement responsibility into a single accountable function, sustaining implementation-quality discipline well beyond the initial project and BAU transition. It represents a mature organizational commitment to treating the ERP/MRP system as a strategic, ongoing asset requiring dedicated stewardship rather than an implemented artifact left to diffuse, informal ownership.

### Purpose and Positioning

**Key Points**

- Consolidates functions that might otherwise remain fragmented across AMS support tiers, ad hoc governance committees, and informal super user networks into a single, coordinated structure with clear accountability
- Provides continuity of institutional knowledge that would otherwise erode as individual project team members disperse into other roles following transition to business as usual support
- Serves as the natural long-term home for capabilities established throughout the post-implementation lifecycle: application management services, ITIL process ownership, release and upgrade management, performance tuning, and benefits realization tracking
- Not every organization requires or can justify a formal CoE — the model scales with organizational size, system complexity, and the strategic priority placed on sustained ERP/MRP capability, and smaller organizations may achieve similar outcomes through a lighter-weight, less formally structured arrangement

### CoE Organizational Models

#### Centralized CoE

**Key Points**

- A single, consolidated team holding functional, technical, and governance expertise, serving the entire organization (all plants, business units, or regions) from one structure
- Maximizes knowledge consolidation and consistency of practice across the organization, reducing the risk of divergent local configurations or processes emerging independently
- Can create responsiveness challenges for geographically distributed or highly autonomous business units whose specific operational context may be less visible to a centralized team

#### Federated (Hub-and-Spoke) CoE

- A central CoE hub retains core governance, architecture standards, and specialized expertise (e.g., the MRP/planning specialist function), while local "spoke" resources embedded in individual business units or plants handle day-to-day, context-specific support
- Balances central consistency and knowledge depth against local responsiveness, often well-suited to multi-plant manufacturing organizations with the kind of phased or pilot-based rollout history discussed in go-live strategies
- Requires clear delineation of which decisions and issue types are handled locally versus escalated to the central hub, since ambiguity here recreates the governance confusion the CoE model is meant to resolve

#### Decentralized/Embedded Model

**Key Points**

- Expertise and governance authority distributed across business units or plants with no strong central coordinating function, relying instead on informal cross-unit knowledge sharing
- Lower overhead and highest local responsiveness, but carries elevated risk of divergent practices, duplicated effort, and inconsistent governance discipline across the organization
- Most appropriate for smaller organizations or single-site implementations where the coordination benefit of centralization is limited by the smaller scale of operations

### Core CoE Functional Areas

| Function | Description | Related Post-Implementation Discipline |
| --- | --- | --- |
| Governance and Change Control | Owns or chairs the Change Advisory Board function, standard/normal/emergency change classification | Incident, Problem, and Change Management Using ITIL |
| Functional/Technical Expertise | Retains deep MRP/planning, procurement, finance, and technical specialists (Tier 2/3 escalation capability) | Application Management Services and Support Tiers |
| Release and Upgrade Coordination | Manages release testing, regression readiness, and major upgrade planning | Release and Upgrade Management; Cloud Release Cycles and Regression Readiness |
| Performance and Data Stewardship | Owns system performance monitoring and master data governance standards | System Optimization and Performance Tuning |
| Training and Enablement | Maintains and evolves training curricula, job aids, and sandbox environments as the system and processes evolve | Training Delivery Methods and Sandbox Practice; Role Mapping and Job Aids |
| Continuous Improvement and Benefits Tracking | Drives enhancement prioritization and monitors business case realization over time | Benefits Realization Tracking; Continuous Improvement and Post-Implementation Audit Cycles |

### CoE Staffing Considerations

**Key Points**

- Core staffing typically blends retained former implementation project team members (preserving configuration and design rationale knowledge) with business-side functional experts seconded or permanently assigned from operational departments
- The MRP/planning specialist role, referenced throughout the support tier and change governance discussions as requiring particular domain depth, is commonly one of the CoE's most critical and hardest-to-backfill positions given the specialized combination of planning theory and system configuration knowledge required
- Staffing model (dedicated full-time CoE roles versus a hybrid of dedicated core staff plus rotating or part-time business-side contributors) should reflect organizational scale and the sustained workload the CoE's functional scope actually generates

### CoE Governance Structure

```mermaid
flowchart TD
    A[Executive Sponsor / Governance Committee] --> B[Center of Excellence]
    B --> C[Change Advisory Board Function]
    B --> D[Functional Specialists — Planning, Procurement, Finance]
    B --> E[Technical Specialists — Interfaces, Performance, Upgrades]
    B --> F[Training and Enablement Team]
    B --> G[Data Governance / Stewardship]
    C --> H[Incident/Problem/Change Process]
    D --> I[Tier 2/3 Support Escalation]
    E --> I
    F --> J[Ongoing Sustainment Activities]
    G --> K[Master Data Quality Standards]
    H --> L[Continuous Improvement Backlog]
    I --> L
    J --> L
    K --> L
    L --> M[Benefits Realization & Governance Reporting]
    M --> A
```

### CoE Maturity Progression

**Key Points**

- **Reactive Stage**: CoE (or informal equivalent) primarily fields issues and requests as they arise, similar in character to standard AMS support tier operation without significant proactive capability
- **Managed Stage**: Establishes formal governance processes (ITIL-aligned change/problem management), a defined enhancement backlog, and regular performance and adoption metric review cadences
- **Optimizing Stage**: Proactively drives continuous improvement initiatives, systematically tracks and reports benefits realization, and increasingly anticipates future needs (capacity planning, upgrade preparation) rather than purely responding to current issues
- Maturity progression is typically gradual and should be assessed honestly against actual organizational capability and resourcing rather than assumed to have reached an advanced stage simply because a CoE structure formally exists on an org chart

### CoE Value Proposition and Common Justifications

- Reduced total cost of ownership through consolidated, non-duplicated expertise versus fragmented capability scattered informally across business units
- Improved consistency of configuration, process, and data governance standards across a multi-site or multi-business-unit organization
- Faster, better-informed decision-making for changes, upgrades, and enhancements due to retained institutional knowledge and cross-functional coordination
- Sustained focus on continuous improvement and benefits realization that might otherwise lapse once initial project momentum and executive attention naturally diminish post-go-live

### Common CoE Pitfalls

**Key Points**

- **Underfunding Relative to Scope**: A CoE charter that nominally covers the full functional scope in the table above but is staffed at a level sufficient only for reactive support, creating a gap between stated purpose and actual capability
- **Governance Without Authority**: A CoE that reviews and recommends but lacks actual decision authority (e.g., change approval power still residing elsewhere) undermines its effectiveness and can create governance ambiguity
- **Knowledge Concentration Risk**: Over-reliance on a small number of individuals (particularly for specialized roles like MRP/planning expertise) without succession planning or documented knowledge transfer, recreating the single-point-of-failure risk the CoE model is partly intended to mitigate
- **Isolation from Business Operations**: A centralized CoE that becomes disconnected from actual day-to-day operational reality in the business units it serves, producing governance decisions or enhancements misaligned with genuine operational need

**Example**

A multi-plant manufacturer establishes a federated CoE eighteen months after its final phased go-live, with a central hub of six specialists (including a dedicated senior MRP/planning specialist retained from the original implementation team) and designated local super user liaisons at each of five plants. The hub owns the Change Advisory Board function and coordinates quarterly cloud release regression testing across all plants using a centrally maintained benchmark test suite, while local liaisons handle first-line support and feed plant-specific enhancement requests into a centrally prioritized backlog — reducing both duplicated local problem-solving effort and the previously observed inconsistency in how different plants had begun configuring similar planning parameters independently.

**Conclusion**

Center of Excellence models provide the organizational structure through which the disciplines established across post-implementation support — application management, ITIL governance, release management, performance tuning, and benefits realization — are sustained coherently over the long term rather than fragmenting across disconnected functions. The right model (centralized, federated, or decentralized) depends on organizational scale and distribution, but its effectiveness in any form depends on adequate staffing and genuine decision authority matched to its stated scope.

**Next Steps**

- Application Management Services and Support Tiers
- Continuous Improvement and Post-Implementation Audit Cycles
- Transition to Business as Usual Support
- Benefits Realization Tracking
- Incident, Problem, and Change Management Using ITIL