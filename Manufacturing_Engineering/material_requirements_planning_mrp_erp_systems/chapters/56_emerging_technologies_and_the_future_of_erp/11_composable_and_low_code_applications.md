## Composable and Low Code Applications


### Conceptual Foundations

Composable ERP is an architectural philosophy in which enterprise functionality is delivered as a set of independently deployable, loosely coupled business capabilities ("packaged business capabilities" or PBCs) that can be assembled, replaced, and reconfigured to fit an organization's specific needs — as opposed to a monolithic ERP suite where all modules are tightly integrated within a single vendor's codebase and release cycle. Low-code/no-code (LCNC) development complements this by allowing business analysts and citizen developers, not only professional engineers, to configure workflows, forms, and integrations using visual tooling rather than writing code from scratch.

These two trends are frequently discussed together because composability provides the *architectural* foundation (discrete, API-accessible capabilities) that makes low-code development *practical*: a low-code platform is far more useful when it can orchestrate well-defined, independently addressable business capabilities rather than having to work around a monolith's internal coupling.

### Composable Architecture Principles

**1. Packaged Business Capabilities (PBCs)**

A PBC is a modular software component representing a well-defined business capability (e.g., "credit check," "inventory availability check," "tax calculation") exposed via API, independently deployable and upgradeable. This differs from a traditional ERP "module" in that a PBC is designed from inception to be composed with capabilities from *other* vendors, not just other modules within the same suite.

**2. API-First Design**

Every capability exposes its functionality through well-documented APIs (typically REST or GraphQL) as the primary interface, rather than APIs being an afterthought bolted onto a UI-first system. This is what allows a low-code platform, a custom application, or another ERP module to consume the capability without needing direct database access or tight coupling to internal implementation details.

**3. Event-Driven Integration**

Composable systems favor asynchronous, event-driven communication (via message brokers/event buses) over synchronous point-to-point API calls for many integration scenarios, since it decouples the timing and availability of interacting systems — a capability can publish "InventoryLevelChanged" without needing to know which downstream systems are listening.

**4. Independent Deployability and Versioning**

Each PBC can be deployed, scaled, and upgraded on its own release cycle without requiring a coordinated "big bang" upgrade of the entire ERP suite — this is the direct opposite of the traditional monolithic ERP upgrade pattern where all modules move in lockstep.

```mermaid
flowchart TB
    subgraph Composable["Composable ERP Architecture"]
        PBC1[Inventory Management PBC]
        PBC2[Order Management PBC]
        PBC3[Procurement PBC]
        PBC4[Financial Posting PBC - 3rd Party]
        BUS[Event Bus / Integration Layer]
    end
    subgraph Consumers["Consumption Layer"]
        LC[Low-Code App - Field Service Portal]
        UI[Custom UI]
        BI[Analytics / BI Tool]
    end
    PBC1 & PBC2 & PBC3 & PBC4 <--> BUS
    BUS --> LC
    BUS --> UI
    BUS --> BI
```

### Contrast with Monolithic ERP Architecture

| Aspect | Monolithic ERP | Composable ERP |
| --- | --- | --- |
| **Deployment unit** | Entire suite | Independent PBCs |
| **Vendor lock-in** | High — modules are vendor-specific and tightly coupled | Lower — capabilities can be mixed across vendors |
| **Upgrade cycle** | Coordinated, often disruptive suite-wide upgrades | Independent per-capability upgrades |
| **Customization approach** | Custom code within vendor's framework (e.g., ABAP in SAP) | Configuration/orchestration via APIs and low-code tooling, custom code isolated to specific PBCs |
| **Integration model** | Internal, often proprietary data model shared across modules | External, API/event-based integration between capabilities |
| **Time to adapt to new requirements** | Slower — changes ripple through tightly coupled modules | Faster — new capability can be added/swapped without touching others |

### Low-Code/No-Code Platforms in ERP Context

Low-code platforms provide visual, model-driven development environments — drag-and-drop workflow builders, form designers, declarative business rule engines — that reduce (but do not eliminate) the need for hand-written code. In an ERP/MRP context, common low-code use cases include:

- **Workflow automation**: Approval chains for purchase requisitions, exception handling routing for MRP-flagged supply shortages
- **Custom forms and UI extensions**: Department-specific data capture screens that write back to core ERP data via API, without modifying core ERP source code
- **Integration/orchestration**: Connecting the ERP's PBCs to external systems (a third-party warehouse management system, a supplier portal) using visual integration builders rather than custom middleware code
- **Reporting and dashboards**: Business-user-configurable reports built on top of ERP data without requiring a formal BI development project

Representative low-code platform categories relevant to ERP extension:

- **Vendor-native low-code layers**: Platforms bundled with a specific ERP (e.g., extension frameworks tied to a particular vendor's cloud suite) — tightly integrated with that vendor's data model but limited to that ecosystem
- **Vendor-agnostic low-code/iPaaS platforms**: General-purpose platforms (e.g., Microsoft Power Platform, Mendix, OutSystems) or integration-focused iPaaS tools (e.g., MuleSoft, Workato) that connect to multiple ERPs and other systems via connectors

### Architectural Pattern: Low-Code Orchestration Over Composable Capabilities

```mermaid
sequenceDiagram
    participant User as Business User
    participant LC as Low-Code App
    participant API as API Gateway
    participant INV as Inventory PBC
    participant MRP as MRP Core Engine
    participant NOTIFY as Notification Service
    User->>LC: Submit Custom Stock Adjustment Request
    LC->>API: POST /stock-adjustment
    API->>INV: Validate Adjustment Against On-Hand
    INV-->>API: Validation Result
    API->>MRP: Trigger Re-Netting for Affected Item
    MRP-->>API: Updated Planned Orders
    API-->>LC: Confirmation + Updated Plan Summary
    LC->>NOTIFY: Trigger Approval Notification if Threshold Exceeded
```

This pattern illustrates the core value proposition: a citizen developer builds a department-specific application (a custom stock adjustment workflow) using visual tooling, but the actual business logic (inventory validation, MRP re-netting) remains centralized in governed, professionally-maintained PBCs — the low-code layer *orchestrates*, it does not *reimplement* core planning logic.

### Governance Considerations

Composable and low-code adoption introduces governance challenges distinct from monolithic ERP customization:

- **Capability sprawl**: Without a curated catalog and ownership model, organizations risk accumulating redundant or poorly maintained PBCs and low-code apps ("shadow IT" at an enterprise architecture scale) — a **composable architecture governance function** (sometimes discussed under the term "packaged business capability catalog management") is typically needed to track what capabilities exist, who owns them, and their API contracts.
- **Citizen developer boundaries**: Low-code platforms must define clear boundaries on what citizen developers can build versus what requires professional IT involvement — particularly for anything touching core MRP calculation logic, financial postings, or data with compliance/audit requirements.
- **API contract stability**: Because multiple consumers (low-code apps, other PBCs, external systems) depend on a capability's API, changes to that API require versioning discipline and deprecation policies to avoid breaking dependent applications — a discipline less critical in monolithic architectures where internal interfaces are not externally consumed.
- **Data consistency across composed capabilities**: When business logic that was previously atomic within a single monolithic transaction (e.g., "check inventory and reserve it" as one database transaction) is split across independently deployed PBCs, achieving equivalent consistency guarantees typically requires patterns like the **saga pattern** (a sequence of local transactions with compensating actions on failure) rather than a traditional ACID transaction spanning the whole operation.

### Key Points

- Composable ERP decomposes enterprise functionality into independently deployable Packaged Business Capabilities (PBCs), exposed via API-first design, as an alternative to monolithic suite architecture.
- Low-code platforms provide the citizen-developer-accessible layer that orchestrates composable capabilities into custom workflows, forms, and integrations — they complement rather than replace the underlying capabilities.
- The architectural shift from monolithic to composable trades tighter internal integration and simpler transactional consistency for greater flexibility, vendor independence, and faster adaptation to new requirements.
- Event-driven integration and the saga pattern become necessary (in place of simple ACID transactions) when business processes span multiple independently deployed capabilities.
- Governance — API contract stability, capability catalog management, and clear citizen-developer boundaries — is a first-order concern in composable/low-code architectures, not an afterthought, since the flexibility that makes the approach attractive also creates sprawl risk without it.

### Adoption Challenges

- **Integration complexity shift**: Composability moves integration complexity from "inside the vendor's monolith" (hidden from the implementing organization) to "across the organization's architecture" (now the organization's direct responsibility) — this can increase, not decrease, total integration effort if not managed with disciplined architecture practices.
- **Performance and latency**: Chaining multiple API calls across independently deployed PBCs for a single business transaction introduces network latency and failure-mode complexity absent in a monolithic in-process call — critical business processes (e.g., real-time MRP netting during high-frequency order capture) must be architected with this in mind.
- **Skill requirements**: Effective composable architecture requires enterprise architecture and API design discipline that not all organizations already possess; low-code tooling reduces the coding skill barrier but does not reduce the architectural governance skill requirement.
- **Vendor ecosystem maturity**: [Inference] The degree to which "best-of-breed" composable capabilities from different vendors interoperate smoothly in practice varies significantly by domain and vendor pairing — true plug-and-play composability across arbitrary vendors remains more aspirational than uniformly achieved in current enterprise software markets.

### Related Topics

- API design and API gateway patterns for enterprise integration
- Event-driven architecture and the saga pattern for distributed transactions
- Enterprise architecture governance for packaged business capabilities
- iPaaS (Integration Platform as a Service) tools and connector ecosystems
- Citizen development governance frameworks
- Microservices architecture principles as applied to ERP decomposition