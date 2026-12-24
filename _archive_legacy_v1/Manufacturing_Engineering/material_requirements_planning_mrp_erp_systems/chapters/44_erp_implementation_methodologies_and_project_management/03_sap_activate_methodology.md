## SAP Activate Methodology

### Overview

SAP Activate is SAP's official implementation framework for SAP S/4HANA and related cloud solutions, combining a structured approach to planning and implementing complex SAP solutions with an iterative approach, positioning it as a hybrid of traditional waterfall and iterative agile methodologies. It is the current standard methodology SAP and its implementation partners use across greenfield implementations, system conversions (migrating existing SAP ECC systems to S/4HANA), and selective data transition/landscape transformation projects. [ORBIS America Blog](https://www.orbisusa.com/en-us/blog/business-area/sap-activate-method/)

The framework combines three components: a phase-based project methodology, ready-to-run SAP Best Practice business content, and guided configuration tools embedded in the software itself — the intent being to accelerate implementation by starting from a pre-configured baseline rather than a blank-slate build.

### The Six Phases

The SAP Activate methodology phases follow the sequence: Discover, Prepare, Explore, Realize, Deploy, and Run. The core of project delivery happens between the Prepare and Deploy phases, which are referred to as the four core phases, while Discover and Run are treated as additional phases surrounding that core. [SAP Community](https://community.sap.com/t5/enterprise-resource-planning-blog-posts-by-members/short-overview-on-sap-activate-methodology/ba-p/13567848)[SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/describing-the-methodology-structure)

```mermaid
flowchart LR
    A[Discover] --> B[Prepare]
    B --> C[Explore]
    C --> D[Realize]
    D --> E[Deploy]
    E --> F[Run]
    C -.iterative sprints.-> C
    D -.iterative sprints.-> D
```

#### Phase 1: Discover

The Discover phase is about scoping — determining end goals, which software and modules come into consideration, and whether the project is a Greenfield, Brownfield, or Conversion project. This preliminary phase is often treated by consulting firms as a presales activity, focused on establishing an agreed basis for subsequent steps rather than developing concrete solution designs. [ORBIS America Blog](https://www.orbisusa.com/en-us/blog/business-area/sap-activate-method/)

Key outputs typically include the initial business case validation, project type determination (new implementation vs. system conversion vs. selective data transition), and high-level scoping that feeds into RFP/vendor and partner selection.

#### Phase 2: Prepare

In the Prepare phase, the team defines the scope of work, establishes project governance, prepares the sandbox/starter systems, formally starts the project, identifies and defines resources, defines team roles and responsibilities, and details the management plans for running the project, among other activities. [SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/describing-the-methodology-structure)

This phase corresponds closely to the "Initiation and Discovery" phase in generic ERP lifecycle models, but with SAP-specific emphasis on provisioning the starter/sandbox system early so that fit-to-standard workshops can begin promptly in Explore.

#### Phase 3: Explore

In the Explore phase, the team runs fit-to-standard workshops using SAP Best Practice content and demonstrates standard processes using the sandbox or starter systems. The objective is to identify the fit of the Best Practices-based solution to the business, capture delta configuration requirements, and identify gaps and configuration values. Sprints are planned for the Explore phase, process diagrams and process design are updated, UX is visualized, and process and solution documentation is verified to drive stakeholder acceptance. [SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/describing-the-methodology-structure)[SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/analyzing-each-phase-of-sap-activate)

A notable preparatory activity: before executing fit-to-standard workshops, business users typically need enablement on master data concepts, SAP terminology, and the workshop approach itself, aligned to project scope, so participants can engage effectively. [SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/analyzing-each-phase-of-sap-activate)

This phase is where SAP Activate's hybrid nature is most visible — the overall project remains phase-gated, but Explore itself runs as a series of iterative fit-to-standard workshop sprints.

#### Phase 4: Realize

Realize is where the configuration, customization (if required), and iterative build work identified during Explore's gap analysis is actually executed and tested. Sprints in this phase typically range from two to four weeks and generally should not exceed one month. A sprint consists of a sprint planning meeting, several scrum calls during the sprint, a release sync meeting, and a review/retrospective meeting. [SAP Community](https://community.sap.com/t5/enterprise-resource-planning-blog-posts-by-members/short-overview-on-sap-activate-methodology/ba-p/13567848)

This phase encompasses the equivalent of Build/Configuration and Testing in a generic ERP lifecycle model, but structured as iterative sprint cycles rather than a single linear pass — each sprint delivers a testable increment of configured functionality validated against the fit-to-standard decisions from Explore.

#### Phase 5: Deploy

The Deploy phase covers the final transition to the new environment, encompassing final data migration, a system check, and user training. This corresponds to the cutover, go-live, and initial stabilization activities in a generic ERP lifecycle — the final sequential, non-iterative event following the iterative Realize sprints. [BMAX](https://leverx.com/blog/what-is-sap-activate)

#### Phase 6: Run

Run is referred to as a phase within Activate but has a methodology of its own, representing the support or management of the productive solution post go-live. SAP maintains several standards for running a solution optimally, spanning incident and change management, system and application monitoring, and upgrade management, with 16 standards in total. Different operating models can be applied to running or supporting SAP solutions, including setting up a Customer Center of Expertise (CCoE), running SAP "like a factory," or premium engagement models — each tailored to customer size and needs. [SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/describing-the-methodology-structure)[SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/describing-the-methodology-structure)

The Run phase also includes end-user support, system monitoring, and continuous improvement activities to the solution. A defined transition-to-operations point is typically established: the implementation team often stays on-site for a pre-determined period, usually defined in the contract or agreed as part of the transition-to-operations plan. [SAP Community](https://community.sap.com/t5/enterprise-resource-planning-blog-posts-by-members/short-overview-on-sap-activate-methodology/ba-p/13567848)[SAP Community](https://community.sap.com/t5/enterprise-resource-planning-blog-posts-by-members/short-overview-on-sap-activate-methodology/ba-p/13567848)

### Hybrid Agile-Waterfall Structure

SAP Activate's core design deliberately blends traditional waterfall and iterative agile methodologies rather than adopting either in pure form: [ORBIS America Blog](https://www.orbisusa.com/en-us/blog/business-area/sap-activate-method/)

- **Waterfall characteristics**: The overall six-phase sequence proceeds in order with defined phase boundaries, governance gates, and formal deliverables — well-suited to milestone-based contracting and audit/governance requirements
- **Agile characteristics**: SAP Activate supports Agile implementations through its iterative approach, allowing for flexibility and continuous feedback during the project, primarily manifesting as sprint cycles within the Explore and Realize phases [KaarTech](https://www.kaartech.com/blogs/phases-of-sap-activate-methodology/)

This mirrors the broader hybrid delivery pattern common across ERP vendor methodologies, where Waterfall-style phase-gate governance wraps around Agile-style iterative build cycles.

### Roadmaps and Accelerators

Before implementing SAP Activate, project managers must identify which specific SAP Activate roadmap is needed depending on the SAP solution in question, since the SAP roadmap viewer provides multiple possible roadmaps for general and solution-specific implementations. This reflects that SAP Activate is not a single fixed roadmap but a framework instantiated differently depending on deployment type (cloud, on-premises, hybrid) and solution (S/4HANA, specific LOB cloud solutions, etc.). [LeanIX](https://www.leanix.net/en/wiki/tech-transformation/sap-activate-methodology)

Accelerators — documents, templates, and links to tools — are made available throughout the methodology to support delivery of each phase. These are one of Activate's core differentiators versus a purely custom-built methodology: rather than each implementation partner developing project templates from scratch, SAP provides a shared library of phase-specific tools and templates. [SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/analyzing-each-phase-of-sap-activate)

### Project Type Variations

The Discover phase's determination of project type materially affects how subsequent phases are executed:

| Project Type | Description | Methodology Emphasis |
| --- | --- | --- |
| Greenfield (New Implementation) | Net-new SAP implementation, typically leveraging SAP Best Practice content as the starting configuration baseline | Heavy fit-to-standard workshop emphasis in Explore |
| Brownfield (System Conversion) | Technical migration of an existing SAP ECC system to S/4HANA, retaining existing configuration and customization where possible | Emphasis shifts toward technical conversion activities, custom code adaptation, and simplification-item analysis rather than full fit-to-standard redesign |
| Selective Data Transition | Hybrid approach migrating selected data/configuration/organizational units rather than a full technical conversion or full greenfield rebuild | Combines elements of both greenfield and brownfield approaches, requiring careful scoping in Discover of what is selectively migrated |

### Applicability Beyond S/4HANA

While closely associated with S/4HANA implementations, SAP Activate functions as an end-to-end Application Lifecycle Management framework intended to accelerate the initial implementation of SAP S/4HANA specifically, though the same phase-based structure and Best Practice/accelerator approach extends to other SAP cloud solutions (e.g., SAP SuccessFactors, SAP Ariba) with solution-specific roadmap variants. [Urban Beat](https://cms.nucleusnetwork.com/urban-beat/sap-activate-a-comprehensive-guide-to-implementation-phases-1767647261)[SAP Learning](https://learning.sap.com/courses/discovering-sap-activate-implementation-tools-and-methodology/describing-the-methodology-structure)

### Governance Considerations for LGU/Public-Sector SAP Engagements

- **Milestone alignment**: The Prepare→Explore→Realize→Deploy phase gates map naturally to milestone-based payment structures common in public procurement, even though Explore and Realize execute iteratively via sprints internally
- **Fit-to-standard discipline as scope control**: The Explore phase's fit-to-standard workshops provide a structured mechanism for documenting and formally deciding gap-resolution approaches (standard adoption vs. customization), which is valuable for maintaining an auditable record of scope decisions in a government procurement context
- **Run phase governance model selection**: The choice between a Customer Center of Expertise (CCoE), factory-model support, or premium engagement for the Run phase should be evaluated against the LGU's internal IT capacity and long-term support budget, since this decision has material TCO implications beyond initial implementation

[Unverified] The specific current roadmap variants, accelerator toolset, and precise ceremony structures within SAP Activate are maintained and periodically updated by SAP; details should be verified against SAP's current official Activate roadmap viewer and methodology documentation (accessible via SAP's official learning and support channels) rather than treated as fixed, since SAP updates this content over time.

### Common Pitfalls

- **Treating Discover as a formality** — rushing project-type determination (greenfield vs. brownfield vs. selective data transition) without adequate assessment, leading to a methodology mismatch discovered only once Explore begins
- **Skipping business user enablement before fit-to-standard workshops** — running Explore workshops without preparing participants on SAP terminology and Best Practice concepts, reducing workshop effectiveness and gap-identification quality
- **Superficial sprint execution in Realize** — running Scrum ceremonies without genuine iterative flexibility, effectively delivering Waterfall-style build while incurring Agile-style coordination overhead
- **Underinvesting in Run-phase model selection** — treating the transition to Run as an afterthought rather than a deliberate operating-model decision (CCoE vs. factory vs. premium engagement) with long-term cost and capability implications
- **Inadequate custom code assessment in conversion projects** — for Brownfield/conversion projects, underestimating the effort required to assess and remediate custom code compatibility with S/4HANA's data model changes

### Related Topics

- Waterfall, Agile, and Hybrid Delivery Approaches
- ERP Project Lifecycle Phases
- Fit-Gap Analysis and Business Process Design Workshops
- Data Migration Strategy and Methodology
- Implementation Partner Selection
- Post-Implementation Support Models (CCoE and Managed Services)
- SAP S/4HANA System Conversion vs. Greenfield Implementation Planning