## Microsoft Dynamics Success by Design


### Overview

Success by Design is a framework and practice developed by Microsoft, based on thousands of real-world customer projects, to help project teams implement Dynamics 365 solutions. It offers topic-specific reviews and prescriptive guidance — approaches and recommended practices — intended to provide a reliable path to project success, and is used by Dynamics 365 systems integrators, independent software development companies, and customers to better architect, build, test, and deploy Dynamics 365 solutions.

Critically, Success by Design is explicitly methodology-agnostic: it is meant to be used as an adjunct to a project team's chosen implementation methodology, complementing Agile, Waterfall, or a hybrid delivery model rather than replacing any of them. This distinguishes it structurally from SAP Activate or Oracle's TCM, which are full delivery methodologies in their own right — Success by Design instead layers a governance and risk-detection discipline (structured reviews, findings, and success measures) on top of whatever delivery approach the project team has adopted.

Success by Design emerged from Microsoft's FastTrack for Dynamics 365 program, a customer success service run by Microsoft's Dynamics 365 product engineering team that helps customers implement Dynamics 365 apps and realize business value faster; the practice of Success by Design is fundamental to FastTrack's approach but is recommended for use on all Dynamics 365 implementation projects, not only those directly engaging FastTrack.

Microsoft is explicit that Success by Design does not guarantee implementation outcomes for customers, but is intended to help proactively address technical and project risk throughout the implementation lifecycle.

### Historical Context: Evolution from Sure Step

Microsoft originally developed the Sure Step methodology approximately 15–16 years prior to guide Dynamics implementations as a full prescriptive methodology. While Sure Step remained available, Microsoft gradually reduced active development in favor of a more flexible approach, and Success by Design emerged as Microsoft's answer to the need for adaptable guidance that could work with various implementation approaches while still providing the structure teams need to succeed. This is a meaningful distinction for anyone evaluating older training materials or partner methodology references: Sure Step was a complete, prescriptive phase-based methodology, whereas Success by Design is a lighter-weight, review-and-governance layer designed to sit on top of any methodology the partner already uses.

### The Five Phases

Success by Design maps the Dynamics 365 implementation lifecycle into five methodology-agnostic phases: **Discover**, **Initiate**, **Implement**, **Prepare**, and **Operate**.

```mermaid
flowchart LR
    A[Discover] --> B[Initiate]
    B --> C[Implement]
    C --> D[Prepare]
    D --> E[Operate]
    A -.Solution Blueprint Review begins.-> A
    C -.Implementation Reviews.-> C
    D -.Go-live Readiness Review.-> D
```

[Unverified] Older secondary sources describe Success by Design as organized into four phases (Initiate, Implement, Prepare, Operate); Microsoft's current official documentation describes five phases, with Discover added ahead of Initiate. This reflects a framework update over time — organizations should confirm which phase structure their specific implementation partner or FastTrack engagement is currently applying, since partner-facing materials may lag official updates.

#### Discover

In the Discover phase, the project team gathers and validates business requirements and finalizes the high-level solution approach, alongside environment strategy and organizational strategy planning. The Solution Blueprint Review (SBR) process begins in this phase — as the project team shapes the high-level solution approach and defines key workstreams, starting the SBR here (rather than deferring it to Initiate) allows the team to surface architectural risks and alignment gaps early, before design decisions become costly to reverse.

#### Initiate

In the Initiate phase, the project team defines all in-scope workstreams and updates the project plan to reflect these updates. This is where the Solution Blueprint itself is produced, building on the high-level solution design and workstream definition carried over from Discover.

#### Implement

In the Implement phase, the project team focuses on building the solution according to the agreed-upon solution design and scope. This phase encompasses detailed solution design, system architecture development, configuration based on validated requirements, and custom development where needed, along with iterative build cycles and unit testing. Success by Design's flexibility allows teams to work sequentially or iteratively during this phase depending on project needs and organizational preferences — consistent with its methodology-agnostic design.

This phase introduces **Implementation Reviews**, which stem from the findings and recommendations of the Solution Blueprint Review and allow the project team to drill more deeply into topic-specific areas — data model, security, integration, application lifecycle management (ALM), and testing strategy — where deeper examination is warranted. Implementation Reviews are meant to fully address risks identified during or after the Solution Blueprint Review, but before the solution build has progressed too far to correct efficiently.

#### Prepare

By the Prepare phase, the project team has built and tested the solution and is preparing for the final round of user acceptance testing (UAT) and training. This phase also encompasses comprehensive integration testing, performance validation, security assessments, and go-live planning. Specifically, the project team is expected to have: granted all necessary customer approvals, completed information security reviews, defined the cutover plan (including go/no-go criteria), scheduled mock go-lives, readied the support model, and completed the deployment runbook with tasks, owners, durations, and dependencies defined.

At this point, the project team uses the **Go-live Readiness Review** — a mandatory review — to identify any remaining gaps or issues before proceeding. Microsoft's guidance notes that many teams underestimate preparation requirements, leading to rushed launches that create post-implementation problems; Success by Design's structured checkpoints at this phase are specifically intended to prevent that common failure pattern.

#### Operate

In the Operate phase, the customer solution is live. The goal of this phase is stabilization, with a shift in focus toward the functionality and enhancements planned for the next phase of the project — conceptually equivalent to hypercare/stabilization followed by continuous improvement in the generic ERP lifecycle model.

### Success by Design Reviews (Workshops)

Reviews — also referred to as Success by Design workshops — are exercises in reflection, discovery, and alignment that project teams use to assess whether their implementation is following recommended patterns and practices, and to identify and address issues and risks that may derail the project.

| Review | Timing | Status | Purpose |
| --- | --- | --- | --- |
| Solution Blueprint Review (SBR) | Begins in Discover; conducted at the beginning of the project, end of the Design activity, or during Initiate just before main implementation begins | Mandatory | Establishes the starting point of Success by Design; clarifies solution scope, approach, and conceptual design; surfaces architectural risk early |
| Implementation Reviews | Throughout Implement | As needed, driven by SBR findings | Deep dives into specific solution design areas (data model, security, integration) and implementation practices (ALM, testing strategy) |
| Go-live Readiness Review | Prepare phase | Mandatory | Final assessment of remaining risks before go-live |

Additional topic-specific workshops commonly conducted within this review structure include: test planning, data model design, data migration strategy, integration design, and security strategy — each functioning as a focused Implementation Review on that specific solution dimension.

### Findings and Recommendations Structure

Success by Design reviews produce structured outputs falling into two related categories: **findings** and **recommendations**. Findings come in three types:

- **Assertions** — findings that capture noteworthy aspects of the solution or approach, highlighting what the project team is doing right, typically in line with best practices
- **Risks** — findings that could potentially influence the implementation negatively if not mitigated
- **Issues** — findings that are currently impacting implementation negatively, or will do so if not resolved

Findings are matched to known patterns from Microsoft's accumulated implementation experience, and this pattern-matching yields insights that lead to concrete recommendations or actions. For example, in one illustrative scenario, a project team omitting performance testing from scope (on the assumption that the underlying cloud platform's performance is Microsoft's sole responsibility) would generate a **Risk** finding, since solution-level configuration, customization, and partner-built integrations can materially affect overall performance regardless of the underlying platform's own reliability — leading to a recommendation that the steering committee approve adding performance testing to the test cycle.

### Success Measures Tracking

Success by Design empowers project teams to track the health of projects across seven categories and over 30 success measures, spanning areas such as architecture, key implementation areas, product features, fit-for-purpose assessment, project governance, competency, and support. After a review or other significant project event, the FastTrack Solution Architect or partner architect updates relevant success measures, rated red/yellow/green with supporting project-related detail.

Tracking success measures serves two purposes: at the single-project level, it gives stakeholders an at-a-glance view of project health; at the aggregate level (across many projects), it allows Microsoft or a partner organization to detect systemic patterns — for example, a recurring ALM-related problem across multiple projects — helping distinguish an isolated project execution issue from a broader product or practice gap.

### The Business Process Catalog

A supporting resource within the Success by Design ecosystem, the business process catalog for Dynamics 365 organizes implementations around end-to-end business processes (e.g., "concept to market," "inventory to deliver") rather than siloed technology-function groupings. It includes process diagrams, scenarios, and configuration best practices tailored by factors like industry and business model, along with workshop templates and an Azure DevOps template to help structure implementation work in a process-oriented format — intended to help ensure every configuration decision ties back to a coherent end-to-end business process rather than being made in isolation.

### Success by Design in the AI Era

Microsoft's current guidance describes an ongoing evolution of Success by Design to address AI-first and agent-powered Dynamics 365 implementations, embedding agentic design principles into the framework:

- **Living Solution Blueprint**: The traditional model of point-in-time Solution Blueprint Reviews conducted at discrete milestones is evolving toward a continuously refined view of the project, updated by AI-driven telemetry, meeting transcripts, document artifacts, and autonomous agent analysis, rather than relying solely on scheduled workshop snapshots
- **Agentic design principles**: Treating agents as first-class components of solution architecture (not add-ons), designing business processes with agent-assisted or autonomous execution patterns in mind, and explicitly modeling human-agent collaboration, exception handling, and escalation paths
- **AI adoption maturity levels**: A four-level maturity spectrum — Level 1 (Human first, no embedded AI), Level 2 (Copilot assisted), Level 3 (Humans with agents, where agents execute discrete tasks under human direction), and Level 4 (Agent-first with human oversight, where agents drive end-to-end processes with humans monitoring) — used to help a project team set realistic scope and governance expectations for AI capabilities
- **Phase-specific AI activities**: Each of the five phases now includes explicit AI-related considerations — for example, AI use-case prioritization and data readiness assessment in Discover; agent scope definition and human-in-the-loop design in Initiate; agent prototyping/evaluation and non-deterministic behavior management in Implement; pre-production agent validation and responsible-AI sign-off in Prepare; and ongoing agent monitoring and continuous evaluation in Operate

Microsoft's guidance is explicit that moving to this agent-assisted model does not remove human accountability — implementation teams remain responsible for validating agent outputs, defining agent scope and data access, and maintaining oversight throughout the project lifecycle.

[Unverified] The AI-era extensions to Success by Design (Living Solution Blueprint, agentic design principles, AI maturity levels) reflect a relatively recent framework evolution as of Microsoft's current documentation; given the pace of change in this area, project teams should verify the current state of this guidance directly against Microsoft Learn rather than assuming it is static, since Microsoft continues to iterate on this material.

### Relationship to Other Vendor Methodologies

| Dimension | Success by Design | SAP Activate | Oracle TCM |
| --- | --- | --- | --- |
| Nature | Governance/review layer, methodology-agnostic | Full delivery methodology | Full delivery methodology |
| Prescribes delivery style | No — explicitly complements Agile, Waterfall, or hybrid | Yes — hybrid agile/waterfall by design | Yes — agile/iterative by design |
| Core mechanism | Structured reviews (SBR, Implementation Reviews, Go-live Readiness Review) with findings/recommendations | Phase-gated sprints (Discover, Prepare, Explore, Realize, Deploy, Run) | Phase-gated sprints (Engage, Drive, Design, Configure, Validate, Transition, Realize) |
| Requires pairing with | The implementation partner's own chosen delivery methodology | Can stand alone as the delivery methodology | Can stand alone as the delivery methodology |

This distinction matters directly for LGU procurement evaluation: a Microsoft/Dynamics 365 implementation proposal should specify **both** the partner's underlying delivery methodology (their own Agile/Waterfall/hybrid approach) **and** their commitment to applying Success by Design reviews as a governance layer — the two are not substitutes for each other, and a proposal citing "Success by Design" alone does not, by itself, describe how the actual build-test-deploy work will be sequenced.

### Public Sector / LGU-Specific Considerations

- **Governance fit for audit requirements**: Success by Design's structured findings/recommendations framework (Assertions, Risks, Issues) and mandatory review gates (Solution Blueprint Review, Go-live Readiness Review) can provide a useful, ready-made documentation trail for public-sector audit and oversight requirements, provided the partner formally conducts and documents these reviews rather than treating them as informal internal check-ins
- **Methodology-agnostic flexibility**: Because Success by Design does not prescribe a specific delivery methodology, LGUs retain flexibility to require a Waterfall-dominant or hybrid delivery approach (to align with milestone-based procurement payment structures) while still benefiting from Success by Design's risk-review discipline layered on top
- **AI/agent governance relevance**: Given the framework's growing emphasis on responsible AI review, human-in-the-loop design, and agent scope definition, LGUs considering Dynamics 365 solutions with Copilot or agent capabilities should specifically request documentation of how these AI-specific reviews will be conducted and who holds accountability for agent outputs, particularly given data privacy and public accountability considerations in government contexts

[Unverified] The specific extent to which Success by Design's review outputs satisfy any particular jurisdiction's formal audit documentation requirements has not been independently verified and should be confirmed against the LGU's own audit and compliance office expectations rather than assumed to be automatically sufficient.

### Common Pitfalls

- **Treating Success by Design as a complete methodology** — assuming it prescribes an end-to-end delivery approach (like SAP Activate or Oracle TCM do) rather than recognizing it as a review/governance layer that still requires a separately chosen delivery methodology underneath it
- **Deferring the Solution Blueprint Review to Initiate** — starting the SBR process later than Discover, missing the opportunity to surface architectural risks before design decisions become costly to reverse
- **Treating reviews as informal check-ins rather than formal, documented gates** — failing to produce the structured findings/recommendations documentation that gives Success by Design its audit and governance value
- **Underestimating Prepare-phase requirements** — rushing UAT, training, and go-live readiness activities, a failure pattern Microsoft's own guidance specifically calls out as common and costly
- **Confusing Sure Step and Success by Design** — referencing outdated Sure Step methodology expectations (a full prescriptive phase methodology) when evaluating a partner's Success by Design-based proposal (a lighter-weight review framework)
- **Applying AI-era guidance to a non-AI implementation** — over-indexing on agentic design principles and AI maturity levels for a traditional (non-Copilot/non-agent) Dynamics 365 implementation where these considerations are not yet relevant to the project's actual scope

### Related Topics

- SAP Activate Methodology
- Oracle Unified Method and Oracle Cloud Implementation Approach
- Waterfall, Agile, and Hybrid Delivery Approaches
- ERP Project Lifecycle Phases
- Application Lifecycle Management (ALM) Strategies for ERP
- User Acceptance Testing (UAT) Design and Governance
- Project Governance Structures and Steering Committees