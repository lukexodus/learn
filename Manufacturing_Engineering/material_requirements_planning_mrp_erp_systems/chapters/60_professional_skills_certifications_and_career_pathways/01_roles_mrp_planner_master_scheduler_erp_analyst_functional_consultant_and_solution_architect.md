## Roles: MRP Planner, Master Scheduler, ERP Analyst, Functional Consultant, and Solution Architect


### Conceptual Foundations

This item surveys five distinct professional roles operating across the MRP/ERP domain, distinguishing their scope of responsibility, required competencies, and position within the broader implementation and operational lifecycle. These roles are frequently conflated in job postings and organizational charts, particularly in smaller organizations where a single individual holds responsibilities spanning several of these definitions — a pattern directly connected to the key-person dependency risk documented in SME ERP adoption. Understanding the distinct scope of each role clarifies both career progression paths and the staffing gaps that contributed to several failure patterns examined earlier in this curriculum.

### Role Positioning Across the Implementation and Operations Lifecycle

===MERMAID_DIAGRAM===

flowchart LR

A[Pre-Implementation] --> B[Implementation]

B --> C[Post-Go-Live Operations]

A -.Solution Architect: designs target architecture.-> A

B -.Functional Consultant: configures system to requirements.-> B

B -.ERP Analyst: supports configuration, testing, data.-> B

C -.MRP Planner: executes daily planning operations.-> C

C -.Master Scheduler: owns MPS and demand-supply balance.-> C

C -.ERP Analyst: sustains system post-go-live.-> C



```
### MRP Planner

**Key Points**
- **Core responsibility**: Operates the day-to-day material planning cycle — reviewing MRP-generated planned orders, converting them to firm purchase or production orders, resolving exception messages (late orders, excess inventory, expedite flags), and maintaining planning parameters (lot sizes, safety stock, lead times) for an assigned set of items or product families.
- **Primary system interaction**: Works within the MRP/planning module's transaction-level screens on a daily or near-daily cadence, distinct from the configuration-level work of a Functional Consultant or ERP Analyst; the planner's system usage is operational execution, not system design.
- **Key competency**: Deep familiarity with the specific items/BOMs/vendors under their responsibility, combined with judgment about when to override system-generated recommendations — directly connected to the "planner role transition resistance" pitfall documented in MRP transformation case studies, since an experienced planner's informal judgment must be reconciled with, not simply replaced by, system logic.
- **Typical reporting line**: Usually reports within operations, supply chain, or materials management, rather than IT — reflecting the business-process-ownership principle identified as a general ERP success factor.

### Master Scheduler

**Key Points**
- **Core responsibility**: Owns and maintains the Master Production Schedule (MPS) — the anticipated build schedule for end items or major subassemblies that drives the MRP explosion down through the BOM structure. This is a distinct and higher-leverage responsibility than individual item planning, since the MPS is the primary input the entire MRP calculation depends on.
- **Demand-supply balancing authority**: Reconciles sales/demand forecasts against production capacity constraints, making trade-off decisions (which orders to prioritize, when to adjust the schedule) when demand exceeds available capacity — directly connected to the rough-cut capacity planning (RCCP) and closed-loop MRP II feedback mechanism discussed in MRP transformation case studies.
- **Time-fence and schedule stability ownership**: Manages the time-fencing policy (which zones of the schedule are frozen, firm, or open to change) that governs "MRP nervousness," a technical responsibility distinguishing this role from the MRP Planner, who operates within the schedule the Master Scheduler sets rather than setting it.
- **Cross-functional coordination role**: Serves as the primary point of coordination between sales/demand planning, production/operations, and materials planning, since MPS decisions require input and trade-off negotiation across all three functions rather than being a unilateral planning decision.

### ERP Analyst

**Key Points**
- **Core responsibility**: Provides ongoing technical and functional support for the ERP system post-implementation — troubleshooting user issues, managing minor configuration changes, supporting data quality and master data governance, and serving as the internal liaison between business users and either an implementation partner or the vendor's support organization.
- **Bridges business and technical domains**: Distinct from a pure IT/infrastructure role, an ERP Analyst typically understands both the underlying business process (procurement, planning, finance) and the system's configuration well enough to translate between business user problems and technical resolution, positioning this role as central to the "continuous improvement governance" success factor identified in general ERP success analysis.
- **Data governance execution**: Frequently the role responsible for executing the ongoing master data governance discipline discussed in cross-case lessons — new item setup, vendor master maintenance, BOM change control — that must persist beyond initial go-live to prevent configuration and data-quality drift.
- **Career positioning**: Often a role that either transitions into or out of Functional Consultant work, given the substantial overlap in required system knowledge; the primary distinction is that an ERP Analyst is typically embedded within a single organization on an ongoing basis, while a Functional Consultant typically works across multiple client organizations on a project basis.

### Functional Consultant

**Key Points**
- **Core responsibility**: Leads requirements gathering, process design, and system configuration during an ERP implementation or major enhancement project, translating business requirements into system configuration (or, per the configuration-first discipline identified as a general success factor, into a business-process adaptation recommendation when configuration alone cannot meet the stated requirement).
- **Specialization by functional module**: Functional Consultants typically specialize by module or process area (e.g., MRP/planning, finance, procurement, HR/payroll) given the depth of platform-specific configuration knowledge required in each area — a single consultant is less commonly expert across all modules of a modern ERP platform.
- **Client-facing and project-based engagement model**: Typically employed by a systems integrator, implementation partner, or the ERP vendor itself, engaging with multiple client organizations across sequential projects, distinguishing this role from the ERP Analyst's typically single-organization, ongoing employment model.
- **Direct connection to documented implementation risk**: The "implementation partner sizing mismatch risk" discussed in SME ERP adoption and the "vendor/SI oversight and accountability gaps" identified in general ERP failure analysis both center on the Functional Consultant's role and the quality of the engagement between consultant and client organization.

### Solution Architect

**Key Points**
- **Core responsibility**: Designs the overall target-state technical and functional architecture for an ERP implementation, including module selection, integration architecture between the ERP and other systems (CRM, e-commerce, specialized planning tools), data architecture, and — particularly relevant to post-merger consolidation — the target-state architecture decision between full migration, greenfield, or coexistence strategies discussed earlier in this chapter.
- **Cross-module and cross-system scope**: Distinguished from a Functional Consultant's typical single-module specialization by operating across the full breadth of the implementation's system landscape, making trade-off decisions about where functionality resides (native ERP module vs. third-party bolt-on vs. custom integration) that individual functional consultants are not positioned to make in isolation.
- **Customization governance authority**: Often serves as a key technical authority in the configuration-first governance discipline identified as a general success factor, evaluating whether a proposed customization is architecturally sound and sustainable across future upgrades, or whether it introduces long-term technical debt inconsistent with the target architecture.
- **Typical engagement timing**: Most heavily engaged during the pre-implementation and early implementation phases (architecture design, platform/module selection) relative to Functional Consultants, who remain heavily engaged through detailed configuration and testing, though Solution Architects typically remain available for major scope or architecture decisions throughout the project.

### Comparative Role Summary

| Role | Primary Scope | Typical Employer Relationship | System Interaction Level | Career Stage Typical Entry Point |
|---|---|---|---|---|
| MRP Planner | Single item/product family planning execution | Internal, operations/supply chain | Transactional/operational | Entry to mid-level supply chain career |
| Master Scheduler | Cross-functional demand-supply-capacity balancing | Internal, operations/supply chain | Transactional with schedule-setting authority | Mid to senior planning career, often promoted from Planner |
| ERP Analyst | Ongoing system support, data governance, minor configuration | Internal, IT or business-IT liaison function | Configuration and support level | Entry to mid-level, often from either IT or business-process background |
| Functional Consultant | Module-specific requirements and configuration for client projects | External, systems integrator/vendor/independent | Configuration and design level | Mid-level, often transitions from ERP Analyst or Planner roles |
| Solution Architect | Cross-module, cross-system target architecture design | External or internal, senior technical/functional leadership | Architecture and governance level | Senior level, typically requires prior Functional Consultant or deep technical implementation experience |

### Role Interaction During a Typical Implementation

===MERMAID_DIAGRAM===
flowchart TD
    A[Solution Architect: Defines Target Architecture] --> B[Functional Consultant: Gathers Requirements, Configures Modules]
    B --> C[ERP Analyst: Supports Testing, Data Migration Execution]
    C --> D[Go-Live]
    D --> E[ERP Analyst: Ongoing Support and Data Governance]
    D --> F[MRP Planner: Operates Daily Planning Cycle]
    D --> G[Master Scheduler: Owns MPS and Capacity Balancing]
    F --> H[Exception Messages Escalated]
    H --> G
    G --> I[Schedule Adjustment Decisions]
```

### Role Gaps and Their Connection to Documented Failure Patterns

**Key Points**

- **Missing or underdeveloped Master Scheduler role**: Organizations without a clearly defined Master Scheduler function — where MPS decisions default to whoever last touched the schedule, often an MRP Planner acting outside their intended scope — directly connects to the "MRP nervousness" and capacity-infeasibility symptoms discussed in MRP transformation case studies, since no one holds explicit authority over schedule stability and capacity trade-offs.
- **ERP Analyst function absent post-go-live**: Organizations that treat implementation as complete at go-live, without establishing an ongoing ERP Analyst function (whether a dedicated role or a defined responsibility within an existing role), are structurally exposed to the "configuration drift and undocumented workarounds" risk identified in general ERP success factor analysis, since no one owns ongoing data governance and minor configuration maintenance.
- **Solution Architect role absent in SME-scale implementations**: SME ERP adoption case patterns noted resource constraints limiting dedicated program management capacity; the Solution Architect function is particularly likely to be informally absorbed into a Functional Consultant's broader scope at SME scale, which can be an appropriate right-sizing when done deliberately, but represents an unaddressed gap in architecture-level decision-making authority if not explicitly assigned to someone.

### Implementation Considerations

**Key Points**

- Explicitly define and staff the Master Scheduler function as distinct from MRP Planner responsibilities, even in smaller organizations where the same individual may hold both roles, to ensure schedule-stability and capacity-balancing decisions are made deliberately rather than by default.
- Establish an ongoing ERP Analyst function (dedicated or embedded) with clear post-go-live responsibility for data governance and minor configuration maintenance, rather than assuming implementation-phase Functional Consultant support will naturally transition into sustained operational support.
- When engaging external Functional Consultants, verify their specific module specialization aligns with the project's functional scope, rather than assuming broad ERP consulting experience translates evenly across finance, planning, and other functional domains.
- For implementations spanning multiple modules or systems (including post-merger consolidation architecture decisions), ensure a Solution Architect role or equivalent authority is explicitly assigned, even informally, to make cross-module trade-off decisions that individual Functional Consultants are not positioned to resolve alone.

**Related Topics**

- MRP Transformation Case Studies in Manufacturing
- Small and Midsize Enterprise ERP Adoption
- Lessons in Governance, Data, and Change Management
- Certifications and Credentialing Paths (APICS/ASCM, Vendor-Specific)
- Career Progression Pathways in Supply Chain and ERP Domains
- Post Merger Integration and ERP Consolidation