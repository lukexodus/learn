## Stakeholder Analysis and Engagement


### Overview

Stakeholder analysis and engagement is the structured process of identifying everyone affected by or able to influence an MRP/ERP implementation, understanding their interests and concerns, and designing targeted engagement approaches accordingly. This work underpins the broader change management frameworks discussed previously (ADKAR, Kotter, Prosci), providing the specific "who" and "how to engage them" detail those frameworks require to be actionable rather than abstract.

### Why Stakeholder Analysis Matters in ERP Implementations

**Key Points**

- MRP/ERP implementations touch an unusually broad range of stakeholders compared to many other technology projects — spanning finance, procurement, manufacturing, warehouse operations, sales, IT, and often external parties (suppliers, customers, auditors) — making a generic, one-size-fits-all engagement approach ineffective
- Stakeholders differ significantly in their **level of influence** over the project's success and their **level of interest/impact** from the change, and effective engagement requires calibrating effort and approach to these differences rather than treating all stakeholders uniformly
- Poor stakeholder analysis is a common root cause of change management failure: sponsors who are not genuinely engaged, key user groups whose concerns are not surfaced until late in the program, or influential informal leaders whose resistance is not anticipated can each derail adoption despite strong technical execution

### Stakeholder Identification

```mermaid
flowchart TB
    A[Stakeholder Identification] --> B[Executive Sponsors<br/>& Steering Committee]
    A --> C[Business Process<br/>Owners]
    A --> D[End Users by<br/>Functional Area]
    A --> E[IT/Technical Teams]
    A --> F[External Parties:<br/>Suppliers, Customers, Auditors]
    A --> G[Informal Influencers<br/>& Opinion Leaders]
```

**Key Points**

- **Formal stakeholders** hold defined roles with explicit project responsibility (sponsors, steering committee members, process owners) and are typically identified early through the project governance structure
- **Informal influencers** — experienced staff whose opinions carry weight with peers regardless of formal title, long-tenured employees who "know how things really work" — are frequently overlooked in formal stakeholder mapping despite often having outsized influence on peer adoption attitudes
- **External stakeholders**: MRP/ERP implementations frequently affect parties outside the organization directly — suppliers interacting through new EDI or portal interfaces (per Integration with CRM and E-Commerce Platforms and related integration topics), customers experiencing changed order processes, or auditors requiring assurance over new financial controls — these groups are easy to overlook in an internally-focused stakeholder analysis

### Stakeholder Mapping: Power/Interest Grid

```mermaid
flowchart TB
    subgraph "High Power"
    A[Manage Closely:<br/>High Power, High Interest<br/>e.g., Steering Committee]
    B[Keep Satisfied:<br/>High Power, Low Interest<br/>e.g., Uninvolved Executives]
    end
    subgraph "Low Power"
    C[Keep Informed:<br/>Low Power, High Interest<br/>e.g., Directly Affected End Users]
    D[Monitor:<br/>Low Power, Low Interest<br/>e.g., Peripherally Affected Staff]
    end
```

**Key Points**

- The classic **power/interest grid** classifies stakeholders along two dimensions — their influence over the project (power) and their level of interest or impact (interest/stake) — informing differentiated engagement intensity and approach for each quadrant
- **Manage closely** (high power, high interest): typically executive sponsors and steering committee members, requiring frequent, substantive engagement and genuine involvement in key decisions, not just periodic status updates
- **Keep satisfied** (high power, low interest): senior stakeholders whose formal authority matters but whose day-to-day attention is limited — engagement here should be efficient and high-level, avoiding overwhelming detail that risks disengagement
- **Keep informed** (low power, high interest): typically the end users most directly affected by process change — this group requires substantive, frequent communication and genuine channels for their concerns to be heard, even though they may lack formal decision authority
- **Monitor** (low power, low interest): stakeholders with minimal current stake, requiring lighter-touch, periodic engagement, though their classification should be periodically reassessed since project scope changes can shift a stakeholder's position on the grid

### Stakeholder Analysis Process

```mermaid
flowchart LR
    A[Identify All<br/>Stakeholder Groups] --> B[Assess Power/Interest<br/>& Current Sentiment]
    B --> C[Identify Specific<br/>Concerns & Interests]
    C --> D[Map to Power/Interest<br/>Grid Quadrants]
    D --> E[Design Differentiated<br/>Engagement Approach]
    E --> F[Execute & Monitor<br/>Sentiment Over Time]
    F -->|Reassess Periodically| B
```

**Key Points**

- **Current sentiment assessment**: beyond identifying who stakeholders are, understanding their current disposition toward the change (supportive, neutral, skeptical, actively resistant) informs both prioritization of engagement effort and messaging approach — a group of skeptical stakeholders with high power warrants different, more intensive engagement than a group with similar power that is already supportive
- **Specific concern identification**: generic engagement plans often fail to address the actual, specific concerns different stakeholder groups hold — a warehouse team's concerns about a new WMS integration (per Integration with MES, WMS, TMS, and PLM) are typically quite different from a finance team's concerns about new approval workflows, and engagement content should reflect this specificity rather than generic messaging
- Stakeholder sentiment and positioning should be **periodically reassessed** throughout the program, since attitudes shift as the implementation progresses — early skepticism may resolve through positive UAT experiences, or conversely, initial support may erode if concerns are not adequately addressed

### RACI and Role Clarity

**Key Points**

- A **RACI matrix** (Responsible, Accountable, Consulted, Informed) is a commonly used tool to clarify stakeholder involvement in specific decisions or activities, reducing ambiguity about who has final decision authority (Accountable) versus who provides input (Consulted) versus who simply needs awareness (Informed)
- Particularly valuable in ERP programs given the cross-functional nature of most decisions — a change to a shared master data field (per Master Data Synchronization) may require input from multiple functional areas, and RACI clarity prevents both decision paralysis (too many required approvers) and inadequate consultation (decisions made without input from genuinely affected parties)

### Engagement Techniques by Stakeholder Type

| Stakeholder Type | Typical Engagement Approach |
| --- | --- |
| Executive sponsors | Regular steering committee briefings, direct involvement in key decisions, visible participation in communications |
| Business process owners | Working sessions during design, direct involvement in configuration validation and UAT sign-off |
| End users | Town halls, department-level briefings, hands-on demos, structured feedback channels, training sessions |
| IT/technical teams | Technical design reviews, integration planning sessions (per Integration and Interfaces chapter) |
| External parties (suppliers, customers) | Advance notice of process changes, dedicated onboarding support for new interfaces/portals |
| Informal influencers | Early, personalized briefings; recruitment as change champions within the broader change agent network |

### Communication Planning

```mermaid
flowchart TD
    A[Stakeholder Analysis<br/>Output] --> B[Define Key Messages<br/>per Stakeholder Group]
    B --> C[Select Appropriate<br/>Channels per Group]
    C --> D[Define Communication<br/>Cadence & Timing]
    D --> E[Execute Communication<br/>Plan]
    E --> F[Gather Feedback &<br/>Measure Effectiveness]
    F -.->|Refine| B
```

**Key Points**

- Effective communication planning flows directly from stakeholder analysis output — messages, channels, and cadence should be differentiated by stakeholder group rather than relying on a single broadcast communication approach for the entire organization
- **Two-way communication channels**: structured mechanisms for stakeholders to raise concerns, ask questions, and provide feedback (not just receive information) are essential — one-directional communication plans that don't create genuine feedback loops often fail to surface adoption-relevant concerns until they manifest as resistance later in the program
- **Timing calibration**: communication timed too early (before there is meaningful, concrete information to share) risks generating anxiety or speculation, while communication too late leaves insufficient time for stakeholders to process and adapt — calibrating timing to genuine information availability and decision points is an important, often underappreciated planning consideration

### Change Champion Networks

**Key Points**

- Building on the stakeholder analysis, organizations frequently formalize a **change champion network** — identified influential individuals (often drawn from the "informal influencers" category) embedded within business units who serve as local points of contact, peer-level advocates, and two-way communication conduits between the project team and the broader user population
- This directly supports the Prosci change agent network concept discussed in Change Management Frameworks, and provides a scalable mechanism for engagement that a small central project/change management team could not achieve through direct engagement alone across a large, distributed organization

### Measuring Engagement Effectiveness

**Key Points**

- **Sentiment tracking**: periodic pulse surveys or informal feedback collection to gauge stakeholder sentiment trends over time, providing an evidence basis for whether engagement efforts are having the intended effect rather than relying on anecdotal impressions
- **Participation metrics**: attendance at briefings/demos, engagement with communication channels, and UAT participation rates can serve as leading indicators of stakeholder engagement quality, complementing more qualitative sentiment assessment
- Engagement effectiveness should be treated as a topic for genuine course-correction, not just retrospective reporting — declining sentiment or participation in a specific stakeholder group should trigger a targeted response (revisiting the specific concerns of that group, adjusting engagement approach) rather than simply being noted and carried forward unaddressed

### Common Pitfalls

- **Treating stakeholder analysis as a one-time exercise**: stakeholder positioning, sentiment, and even identity (new stakeholders emerging as the project scope evolves) change over time; analysis conducted only at project kickoff quickly becomes stale
- **Overlooking informal influencers**: focusing stakeholder mapping exclusively on formal organizational hierarchy misses individuals whose peer influence significantly shapes broader adoption sentiment, regardless of their formal title
- **Generic, undifferentiated communication**: applying the same messaging and channel approach across all stakeholder groups fails to address the genuinely different concerns and information needs different groups hold
- **One-directional communication without genuine feedback loops**: broadcasting information without creating and actively using mechanisms for stakeholders to raise concerns delays the surfacing of adoption-relevant issues until they manifest as harder-to-address resistance
- **Neglecting external stakeholders**: focusing stakeholder analysis exclusively on internal organizational groups while overlooking suppliers, customers, or auditors directly affected by new system processes and interfaces
- **No mechanism to act on declining sentiment**: tracking stakeholder sentiment without a defined process for responding to negative trends reduces the exercise to passive reporting rather than an active tool for course-correction

**Related Topics**

- Change Management Frameworks: ADKAR, Kotter, and Prosci
- Training Program Design and Delivery Methods
- RACI Matrix Design for Cross-Functional Decisions
- Cutover Readiness and Go/No-Go Criteria
- Executive Sponsorship and Governance Structures
- Hypercare and Post-Go-Live Support Planning
- Resistance Management Techniques