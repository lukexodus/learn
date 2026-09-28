## Super User and Champion Networks


### Overview

Super user and champion networks are structured programs that identify, develop, and deploy embedded subject-matter experts within business units to support MRP/ERP adoption, providing peer-level expertise, localized support, and two-way communication that a centralized project team cannot achieve alone at scale. While referenced throughout this chapter as a supporting mechanism for stakeholder engagement, resistance management, and communication, this network warrants dedicated design as a formal program in its own right.

### Defining Super Users vs Champions

**Key Points**

- **Super users** typically refer to individuals with **deep, hands-on system proficiency** — often trained more extensively than standard end users, capable of performing advanced transactions, troubleshooting common issues, and serving as the first line of peer support for their business unit
- **Champions** more broadly refers to individuals who serve as **advocates and communication conduits** for the change, who may or may not have the same depth of hands-on system expertise as super users — their primary value is organizational influence, credibility, and their role in shaping peer sentiment (as introduced in Stakeholder Analysis and Engagement and Resistance Management)
- In practice, many organizations use these terms interchangeably or design a single combined role encompassing both functions, though larger or more complex implementations may deliberately distinguish them as separate, complementary roles with different selection criteria and responsibilities

```mermaid
flowchart TB
    A[Super User / Champion<br/>Network] --> B[Super User Function:<br/>Deep System Expertise,<br/>Peer Troubleshooting]
    A --> C[Champion Function:<br/>Advocacy, Sentiment Influence,<br/>Communication Conduit]
    B --> D[Combined or<br/>Distinct Roles<br/>Depending on Program Design]
    C --> D
```

### Why This Network Matters

**Key Points**

- A centralized project team, however well-resourced, cannot provide the level of localized, immediately accessible, peer-credible support that a distributed network embedded within business units can — particularly critical during the vulnerable early post-go-live period when users encounter genuine, real-time operational questions
- Peer-level advocacy and support tend to carry **greater credibility and trust** than top-down messaging or centralized help desk support alone, directly supporting both the Desire stage of ADKAR (peer endorsement influencing willingness to support the change) and resistance mitigation (per Resistance Management)
- This network provides a **scalable support model**: rather than every question or issue routing to a small central project team (creating bottlenecks), first-line support distributed across trained super users within each business unit handles the majority of routine questions, reserving central team escalation for genuinely complex or systemic issues

### Selecting Super Users and Champions

```mermaid
flowchart TD
    A[Selection Criteria] --> B[Subject Matter<br/>Expertise in Current Process]
    A --> C[Peer Credibility &<br/>Informal Influence]
    A --> D[Willingness &<br/>Availability to Serve]
    A --> E[Aptitude for<br/>Learning New Systems]
    A --> F[Communication &<br/>Coaching Ability]
```

**Key Points**

- **Subject matter expertise**: candidates with strong existing knowledge of current business processes bring valuable context for translating new system capabilities into practical, role-relevant guidance for their peers
- **Peer credibility**: as discussed in Stakeholder Analysis and Engagement, informal influencers whose opinions carry weight with colleagues are particularly valuable champion candidates, since their endorsement of the change carries more persuasive weight than an equally competent but less-respected colleague's endorsement would
- **Representative selection across the organization**: the network should span all major affected business units and, where relevant, shifts/locations, avoiding concentration in a single area that leaves other parts of the organization without accessible local support
- **Balancing willing volunteers against needed skill coverage**: while enthusiasm and willingness to serve are valuable selection criteria, organizations should also ensure the network's composition genuinely covers the range of roles and processes requiring support, rather than relying solely on whoever volunteers, which can leave gaps in less visible or less popular functional areas
- **Manager buy-in for time allocation**: since super user/champion responsibilities are typically additional to an individual's core job duties, securing genuine manager support for the necessary time allocation (not just nominal agreement) is an important, sometimes overlooked selection and onboarding consideration

### Super User Training and Development

**Key Points**

- Super users typically require **deeper, earlier, and more comprehensive training** than standard end users, often including exposure to configuration logic, common troubleshooting scenarios, and advanced transaction variations beyond the standard curriculum designed for their broader peer population (per Training Needs Analysis and Curriculum Design)
- **Early exposure to the system**: involving super users earlier in the program timeline — potentially during configuration validation, SIT, or early UAT cycles (per the Testing and Quality Assurance chapter) — builds both their technical proficiency and their sense of ownership and investment in the implementation's success before formal training rollout to the broader population
- **Train-the-trainer approach**: some organizations formally develop super users' ability to deliver training content themselves, extending the central training team's reach and building sustainable internal capability for ongoing training needs beyond the initial go-live training push

### Roles and Responsibilities

```mermaid
flowchart LR
    A[Pre-Go-Live] --> B[UAT Participation,<br/>Curriculum Validation,<br/>Peer Communication]
    C[Training Rollout] --> D[Co-Delivery or<br/>Peer Support During<br/>Training Sessions]
    E[Go-Live/Hypercare] --> F[First-Line Peer Support,<br/>Issue Triage/Escalation]
    G[Post-Go-Live<br/>Ongoing] --> H[Continued Support,<br/>Feedback Conduit,<br/>Reinforcement]
```

**Key Points**

- **Pre-go-live phase**: super users/champions often participate substantively in UAT (per User Acceptance Testing), providing both technical validation value and an early opportunity to build their own proficiency and confidence ahead of broader rollout
- **Training rollout phase**: champions frequently support training delivery, whether through formal co-delivery, informal peer support during sessions, or serving as a visible, credible presence encouraging colleague participation and engagement
- **Go-live and hypercare**: this is typically the period of most intensive super user activity — serving as the immediate, accessible first point of contact for colleagues' questions and issues, triaging genuine defects versus user knowledge gaps, and escalating appropriately to the formal support structure (per Cutover Readiness and Go/No-Go Criteria) when issues exceed their scope
- **Ongoing post-go-live**: the network's value extends well beyond initial go-live, continuing to provide peer support for less frequent transactions, onboarding new employees to the system, and serving as an ongoing feedback conduit surfacing adoption challenges or improvement opportunities to the broader organization

### Network Structure and Governance

**Key Points**

- A **defined communication cadence** between the champion network and the central project/change management team — regular check-in meetings, structured feedback channels, shared issue-tracking visibility — ensures the network functions as a genuine two-way conduit rather than an informally assembled group with unclear ongoing engagement
- **Recognition and incentive structures**: since the role typically represents additional effort beyond standard job responsibilities, formal recognition (visible acknowledgment, potential compensation adjustments, career development association) supports sustained engagement and helps prevent the role from being perceived as an uncompensated burden that erodes over time
- **Escalation path clarity**: super users need a clear, well-defined path for escalating issues beyond their scope — genuine system defects, complex configuration questions, or issues requiring central team intervention — to the formal defect management process (per Defect Management and Triage) and support structure, avoiding both under-escalation (issues languishing unresolved at the peer level) and over-escalation (routine questions unnecessarily consuming central team capacity)

### Sustaining the Network Post-Go-Live

```mermaid
flowchart LR
    A[Go-Live Intensity:<br/>High Engagement] --> B{Sustained Role<br/>Post-Hypercare?}
    B -->|Yes - Formalized<br/>Ongoing Role| C[Continued Peer Support,<br/>New Employee Onboarding,<br/>System Enhancement Input]
    B -->|No - Role<br/>Concludes at Hypercare| D[Risk: Loss of<br/>Distributed Support<br/>Capability Over Time]
```

**Key Points**

- Organizations face a deliberate design choice about whether the super user/champion network is a **temporary, implementation-phase-only structure** or a **sustained, ongoing organizational capability** — the latter provides continued value for onboarding new employees, supporting system enhancements or later phases of a multi-wave rollout, and maintaining institutional system knowledge distributed across the organization
- Allowing the network to informally dissolve after initial hypercare concludes, without a deliberate decision about its ongoing role, risks losing valuable distributed support capability exactly as the intensive central project team support also winds down — a gap that can contribute to the adoption erosion discussed in the Reinforcement stage of ADKAR (per Change Management Frameworks)
- Some organizations formally transition the network into an ongoing **community of practice** or center-of-excellence-adjacent structure, providing continued peer support, sharing tips and best practices, and serving as an input channel for future system enhancement requests

### Comparative Summary: Super User vs Champion Emphasis

| Dimension | Super User Emphasis | Champion Emphasis |
| --- | --- | --- |
| Primary value | Deep technical proficiency, troubleshooting capability | Peer credibility, sentiment influence, advocacy |
| Selection priority | Subject matter expertise, learning aptitude | Informal influence, communication ability |
| Training depth required | Extensive, often train-the-trainer level | Moderate, focused on messaging and change rationale |
| Primary activity | Hands-on peer troubleshooting and support | Communication, sentiment monitoring, advocacy |

### Common Pitfalls

- **Selecting purely by volunteer availability rather than genuine fit**: relying solely on whoever raises their hand risks gaps in peer credibility, subject matter expertise, or representative coverage across the organization
- **Insufficient or late training investment for the network itself**: treating super users as simply "slightly more trained end users" rather than investing in genuinely deeper, earlier preparation undermines their ability to provide credible, effective peer support
- **No manager buy-in for time allocation**: assigning the role without securing genuine, not just nominal, management support for the necessary time commitment leads to under-resourced, overextended champions unable to fulfill the role effectively
- **Undefined escalation paths**: without clarity on what super users should handle directly versus escalate, issues either languish unresolved at the peer level or unnecessarily consume central team capacity for routine matters
- **Allowing the network to informally dissolve without a deliberate decision**: letting champion engagement quietly fade after hypercare concludes, without explicitly deciding whether and how to sustain the network, risks losing valuable distributed support capability precisely when central project support is also winding down
- **No recognition or incentive structure**: treating the role as an unrecognized additional burden risks declining engagement and champion burnout over the course of a lengthy implementation program

**Related Topics**

- Stakeholder Analysis and Engagement
- Resistance Management
- Training Needs Analysis and Curriculum Design
- User Acceptance Testing
- Hypercare and Post-Go-Live Support Planning
- Change Management Frameworks: ADKAR, Kotter, and Prosci
- Defect Management and Triage