## Change Impact Assessment


### Overview

Change impact assessment is the structured process of identifying and analyzing how an MRP/ERP implementation will affect people, processes, roles, and organizational structures — providing the factual foundation upon which change management frameworks (ADKAR, Kotter, Prosci) and stakeholder engagement plans are built. Where stakeholder analysis identifies *who* is affected, change impact assessment defines *what specifically* changes for them, at what magnitude, and with what implications for readiness planning.

### Purpose and Positioning

**Key Points**

- Change impact assessment answers the question: for each affected group, what specifically is different about their day-to-day work, and how significant is that difference — this specificity is what allows training, communication, and resistance management efforts (covered elsewhere in this chapter) to be properly scoped and targeted rather than generic
- It sits logically between **stakeholder identification** (who is affected) and **training/communication plan design** (how to prepare them) — providing the detailed "what changes" content that makes those downstream plans concrete and actionable rather than abstract
- Change impact assessment should begin **early**, ideally alongside business process design/configuration decisions, since impact severity often influences configuration choices themselves (a process design that creates unnecessarily severe impact on a large user population may warrant reconsideration before it is built and tested)

### Dimensions of Change Impact

```mermaid
flowchart TB
    A[Change Impact Dimensions] --> B[Process Impact:<br/>How Work Gets Done]
    A --> C[Role/Responsibility Impact:<br/>Who Does What]
    A --> D[Organizational Structure<br/>Impact]
    A --> E[Skill/Knowledge<br/>Impact]
    A --> F[Technology/Tool<br/>Impact]
    A --> G[Policy/Control<br/>Impact]
```

**Key Points**

- **Process impact**: changes to how a business activity is actually performed — step sequence, required approvals, data entry points, timing — often the most immediately visible impact category for end users
- **Role/responsibility impact**: shifts in who performs specific tasks, including new responsibilities, eliminated tasks, or responsibilities moving between roles or departments (e.g., data entry previously done by a central team becoming self-service for individual requesters)
- **Organizational structure impact**: in some implementations, new system capabilities enable or require organizational restructuring — e.g., consolidating previously decentralized purchasing activity into a shared service model enabled by centralized ERP visibility
- **Skill/knowledge impact**: new competencies required to operate effectively in the new system and process environment, directly informing training program scope and depth (covered in the Training Program Design item)
- **Technology/tool impact**: changes in the actual tools and interfaces users interact with daily — screen navigation, report formats, mobile vs desktop access patterns
- **Policy/control impact**: changes to formal policies, approval authorities, or control requirements (e.g., new segregation of duties enforcement per Security and Authorization Testing) that affect how work is governed, not just how it is executed

### Change Impact Assessment Process

```mermaid
flowchart LR
    A[Identify Business<br/>Process Changes] --> B[Map Changes to<br/>Affected Roles/Groups]
    B --> C[Assess Magnitude<br/>of Impact per Group]
    C --> D[Assess Readiness Gap:<br/>Current State vs<br/>Required Future State]
    D --> E[Prioritize by Impact<br/>Severity and Group Size]
    E --> F[Feed into Training,<br/>Communication, Resistance<br/>Management Plans]
```

#### Identifying Process Changes

**Key Points**

- Systematic identification typically involves comparing **current-state ("as-is") process documentation** against **future-state ("to-be") process design**, produced during the requirements and configuration phases of the implementation
- This comparison should be conducted at a level of detail sufficient to identify genuinely meaningful differences (not just superficial screen or terminology changes) — a process that looks superficially different but functions equivalently generates far less genuine impact than one where the underlying workflow itself has changed
- Given the breadth of MRP/ERP scope (order-to-cash, procure-to-pay, plan-to-produce, and more, as introduced in the Testing and Quality Assurance chapter's process string discussions), impact assessment is typically organized by these same core business process strings for consistency and completeness

#### Mapping to Affected Groups

**Key Points**

- Each identified change should be explicitly linked to the specific role(s) or stakeholder group(s) it affects (leveraging the stakeholder identification work from Stakeholder Analysis and Engagement), since generic "this affects the organization" framing does not provide the specificity needed for targeted planning
- Some changes affect a **narrow, specialized group** intensely (e.g., a complete overhaul of how production planners execute MRP-driven scheduling) while others affect a **broad population** more lightly (e.g., a minor change to how all employees submit expense reports) — both magnitude and breadth of impact matter and should be assessed as distinct dimensions

#### Assessing Impact Magnitude

```mermaid
flowchart TD
    A[Assess Impact Magnitude] --> B{How Different is<br/>the New Process?}
    B -->|Minimal - Cosmetic<br/>or Terminology Only| C[Low Impact]
    B -->|Moderate - Some Steps<br/>Changed, Core Logic Similar| D[Medium Impact]
    B -->|Significant - Fundamentally<br/>Different Workflow| E[High Impact]
    C --> F[Light-Touch<br/>Communication]
    D --> G[Standard Training<br/>+ Communication]
    E --> H[Intensive Training,<br/>Coaching, Extended<br/>Reinforcement]
```

**Key Points**

- A simple, commonly used magnitude framework classifies impact as **low, medium, or high**, based on factors such as: how fundamentally the workflow changes, how much new skill/knowledge is required, how visible/frequent the changed activity is in daily work, and how much the change affects role identity or perceived autonomy
- **High-impact changes** — those requiring genuinely new skills, eliminating familiar workarounds, or fundamentally restructuring how a role's core work is performed — warrant disproportionately more investment in training, coaching, and reinforcement (connecting directly to the ADKAR framework's Knowledge, Ability, and Reinforcement stages) compared to low-impact, largely cosmetic changes
- Magnitude assessment should be **evidence-based where possible** — informed by direct input from process owners and representative end users rather than solely the project team's own assumptions about how disruptive a given change will feel to those actually doing the work day to day

### Readiness Gap Analysis

**Key Points**

- Beyond describing the change itself, effective impact assessment evaluates the **gap between current organizational capability and what the future state requires** — e.g., if a new process requires proficiency with a capability the current organization has limited experience with, this gap should be explicitly identified and quantified rather than assumed away
- This readiness gap analysis directly informs training program scope and depth (covered in the Training Program Design item) and can also surface organizational risks requiring earlier intervention than training alone can address — for example, a significant capability gap might warrant early hiring, role redefinition, or extended transition support beyond standard training delivery

### Change Impact Assessment Documentation

**Key Points**

- A **Change Impact Assessment (CIA) document or matrix** typically captures, for each identified change: the specific process/role/policy affected, the nature and magnitude of the change, the affected stakeholder group(s), the current-state versus future-state comparison, and recommended mitigation/preparation actions
- This document should be treated as a **living artifact**, updated as configuration decisions evolve through design, build, and testing phases (per the Testing and Quality Assurance chapter) — impact assessment based on early-phase assumptions that are later revised during configuration or UAT can become inaccurate if not actively maintained
- The CIA document serves as a key **input artifact** for multiple downstream activities: training curriculum design, communication planning (per Stakeholder Analysis and Engagement), resistance management planning, and even cutover planning (identifying which processes require the most careful transition handling, per Cutover Readiness and Go/No-Go Criteria)

### Change Impact Heat Map

**Key Points**

- A common visualization technique plots affected business processes or roles against impact magnitude, creating a **heat map** that helps prioritize change management investment toward the highest-impact areas rather than spreading effort evenly (and therefore thinly) across all affected groups
- This prioritization directly parallels the risk-based approach used in test strategy (per Test Strategy and Test Planning) — just as testing effort should be weighted toward higher-risk functionality, change management investment should be weighted toward higher-impact, higher-risk-of-resistance areas

| Business Process | Affected Group | Impact Magnitude | Priority for Change Investment |
| --- | --- | --- | --- |
| MRP planning execution | Production planners | High | Intensive training, extended coaching |
| Purchase order approval | Department managers | Medium | Standard training, clear communication |
| Expense report submission | All employees | Low | Awareness communication, self-service guide |
| Warehouse receiving | Warehouse staff (via WMS integration) | High | Hands-on training, floor-level support during hypercare |

### Linking Change Impact Assessment to Training and Support Design

```mermaid
flowchart LR
    A[Change Impact<br/>Assessment] --> B[High-Impact Changes:<br/>Intensive Training +<br/>Extended Hypercare Support]
    A --> C[Medium-Impact Changes:<br/>Standard Training +<br/>Communication]
    A --> D[Low-Impact Changes:<br/>Awareness Communication +<br/>Self-Service Resources]
```

**Key Points**

- Impact assessment output should directly and explicitly shape the differentiated training and support approach designed in the Training Program Design item — without this linkage, training programs risk applying uniform depth and intensity regardless of actual impact magnitude, wasting effort on low-impact areas while under-preparing users for high-impact changes
- Similarly, hypercare and post-go-live support resource allocation (per Cutover Readiness and Go/No-Go Criteria) should be informed by impact assessment findings — high-impact areas warrant more intensive, readily available support during the critical early post-go-live period when new behaviors are least reinforced

### Common Pitfalls

- **Conducting impact assessment too late**: performing this analysis only shortly before training design begins, rather than early alongside process design decisions, misses the opportunity to inform configuration choices and leaves insufficient time for adequately preparing high-impact changes
- **Treating all changes as equally impactful**: applying uniform training and communication intensity across all changes, rather than differentiating based on genuine impact magnitude, both wastes effort on low-impact areas and under-serves genuinely high-impact ones
- **Assessing impact from the project team's perspective alone**: without direct input from process owners and representative end users, impact magnitude assessments risk being systematically miscalibrated relative to how the change will actually be experienced by those performing the work
- **Not maintaining the CIA as a living document**: allowing impact assessment to become stale as configuration decisions evolve through design and testing phases undermines its value as an accurate foundation for downstream training and communication planning
- **Focusing exclusively on process/technology impact while ignoring role and organizational structure implications**: some ERP implementations trigger organizational restructuring or role redefinition that requires distinct, often more sensitive change management handling beyond standard process training

**Related Topics**

- Stakeholder Analysis and Engagement
- Change Management Frameworks: ADKAR, Kotter, and Prosci
- Training Program Design and Delivery Methods
- Cutover Readiness and Go/No-Go Criteria
- Test Strategy and Test Planning (Risk-Based Prioritization)
- Role Redesign and Organizational Structure Planning
- Hypercare and Post-Go-Live Support Planning