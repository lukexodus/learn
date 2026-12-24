## Governance Bodies and Decision Rights for Change Programs


### Overview

Governance bodies and decision rights for change programs define who has the authority to make which decisions, at what level, and under what escalation path throughout a change initiative's lifecycle. Without explicit governance structure, decisions tend to default either to whoever is most vocal in a given meeting or to the project team alone, both of which frequently lack the authority or organizational visibility to make sound trade-offs — particularly for decisions with cross-functional impact, such as sequencing conflicts identified through portfolio-level risk management or resource conflicts surfaced through negotiation with resistant stakeholder groups.

### Key Points

- Governance structure and decision rights should be defined at program initiation, not improvised reactively once the first significant conflict or escalation arises.
- A common governance failure mode is ambiguity about who can make a given decision, leading to either decision paralysis or decisions made by whoever is present, regardless of formal authority.
- Decision rights frameworks (such as RACI or RAPID) formalize accountability but require active maintenance, since roles and stakeholders shift over a program's duration.
- Escalation paths should be defined before they are needed; defining an escalation path reactively during an active conflict tends to be slower and more contentious than one agreed upon in advance. [Inference — a standard governance design principle, not a benchmarked claim]

### Common Governance Body Structures

#### 1. Steering Committee

A senior cross-functional body, typically composed of executive sponsors and senior stakeholders from affected business units, responsible for strategic decisions: budget approval, major scope changes, resolving cross-functional conflicts the project team cannot resolve alone, and overall program accountability.

**Typical decisions**: budget reallocation, timeline extensions, go/no-go decisions at major milestones, resolution of conflicts between business units.

#### 2. Change Governance Board / Program Management Office (PMO)

An operational body, often meeting more frequently than the steering committee, responsible for day-to-day coordination across a portfolio of related initiatives — including the sequencing and saturation decisions described in portfolio-level risk management.

**Typical decisions**: initiative sequencing, resource allocation across workstreams, risk register review and escalation, cross-initiative communication coordination.

#### 3. Working/Project Team

The operational delivery team responsible for day-to-day execution: training design, communication drafting, stakeholder engagement activities, and tactical problem-solving within the boundaries set by governance bodies above them.

**Typical decisions**: training content and delivery approach, communication timing and format within approved plans, day-to-day stakeholder engagement tactics.

#### 4. Change Champion Network

An advisory and feedback body (not typically a formal decision-making authority) that surfaces frontline sentiment and issues upward, informing decisions made by the working team or escalated to the governance board.

```mermaid
flowchart TD
    A[Steering Committee] -->|strategic decisions, budget, go-no-go| B[Change Governance Board]
    B -->|sequencing, resource allocation, risk escalation| C[Working Project Team]
    C -->|day-to-day execution decisions| D[Change Champion Network]
    D -->|frontline feedback and issues| C
    C -->|unresolved conflicts or resourcing needs| B
    B -->|cross-business-unit conflicts or major risks| A
```

### Decision Rights Frameworks

#### RACI Matrix

Assigns one of four roles to each stakeholder for each decision or deliverable:

- **Responsible**: does the work to complete the decision or task
- **Accountable**: has final decision-making authority and ownership of the outcome (only one Accountable party per decision)
- **Consulted**: provides input before the decision is made (two-way communication)
- **Informed**: notified after the decision is made (one-way communication)

| Decision | Sponsor | Steering Committee | Project Manager | HR/L&D | Line Managers |
| --- | --- | --- | --- | --- | --- |
| Overall program budget | A | C | R | I | I |
| Training curriculum design | I | I | A | R | C |
| Go-live date for a specific team | C | I | R | C | A |
| Role redefinition affecting headcount | A | C | C | R | C |

#### RAPID Framework (Bain & Company)

An alternative decision rights framework more focused on the decision-making process itself than task delegation:

- **Recommend**: proposes a course of action based on analysis
- **Agree**: must concur before the decision proceeds (can veto)
- **Perform**: executes the decision once made
- **Input**: provides relevant information or perspective, without veto power
- **Decide**: makes the final call, resolving disagreement if the Recommend and Agree roles conflict

RAPID is generally better suited than RACI to genuinely contested decisions (e.g., "should we delay this rollout given saturation risk?") because it explicitly separates who can veto (Agree) from who merely provides input, clarifying where real authority sits when governance bodies disagree.

```mermaid
flowchart LR
    A[Input gathered from stakeholders] --> B[Recommend: proposal drafted]
    B --> C{Agree: required parties concur}
    C -->|Yes| D[Perform: decision executed]
    C -->|No, unresolved disagreement| E[Decide: escalate to final authority]
    E --> D
```

### Designing an Escalation Path

An effective escalation path specifies, in advance:

1. **Trigger conditions**: what circumstances require escalation (e.g., risk score above a defined threshold, unresolved conflict between two governance bodies, budget variance beyond an approved tolerance).
2. **Escalation route**: which body or individual receives the escalation, and in what sequence (e.g., project team → change governance board → steering committee → executive sponsor).
3. **Response time expectations**: how quickly the receiving body must respond, to prevent escalations stalling indefinitely.
4. **Decision authority at each level**: what each level in the escalation chain is actually empowered to decide, avoiding escalations that arrive at a body without real authority to resolve them.

```mermaid
flowchart TD
    A[Issue identified] --> B{Within project team authority}
    B -->|Yes| C[Resolved at project team level]
    B -->|No| D{Within change governance board authority}
    D -->|Yes| E[Resolved at governance board level]
    D -->|No| F[Escalate to steering committee]
    F --> G{Requires executive sponsor decision}
    G -->|Yes| H[Executive sponsor decision]
    G -->|No| I[Resolved at steering committee level]
```

### Worked Example

A pharmaceutical company running a multi-site reskilling program (transitioning quality-control staff to a new automated testing platform) establishes governance as follows:

- **Steering Committee**: VP of Operations (sponsor), VP of Quality, VP of HR — meets monthly, holds Accountable authority for budget, timeline, and any decision affecting headcount across sites.
- **Change Governance Board**: program director plus site-level project leads — meets biweekly, holds Accountable authority for site sequencing decisions and cross-initiative coordination (relevant given two other concurrent site-level initiatives identified through portfolio-level risk management).
- **Working Team**: training designers, communications lead, HR business partner — Responsible for day-to-day execution within board-approved plans.
- **Decision rights conflict example**: a site lead wants to delay their site's go-live by six weeks due to local staffing shortages. Using the RAPID framework, the site lead has Recommend authority; the change governance board has Agree authority (since the delay affects cross-site sequencing already coordinated with two other initiatives); the steering committee retains Decide authority only if the governance board and site lead cannot reach agreement. In this case, the governance board agrees to the delay without needing to escalate further, because the decision falls squarely within its defined authority and the trigger for steering committee escalation (cross-business-unit conflict) is not met.

### Common Pitfalls

- **No documented decision rights**: defaulting to informal authority (whoever is most senior in the room) rather than a defined framework leads to inconsistent decisions and stakeholder confusion about who to approach.
- **Too many "Accountable" parties**: RACI matrices that assign multiple Accountable roles to a single decision reintroduce the ambiguity the framework is meant to resolve.
- **Governance bodies without real authority**: a steering committee that exists on paper but is never convened for actual decisions, with real authority exercised informally elsewhere, undermines the credibility of the entire governance structure.
- **Escalation paths defined but not followed**: documenting an escalation path in a charter without reinforcing its use in practice leads teams to bypass it under time pressure, reintroducing ad hoc decision-making.
- **Static governance in a dynamic program**: failing to revisit decision rights as the program moves through phases (e.g., authority appropriate during planning may not fit during a high-stakes go-live period) can leave decision-making structures misaligned with current program needs.

**Related Topics**

- Change Saturation and Portfolio-Level Risk Management
- Identifying and Mitigating Change-Related Risks
- Sponsor Coalition Building
- Negotiation and Conflict Resolution in Change Contexts
- Sustainment and Reinforcement Planning
- Change Champion Network Design