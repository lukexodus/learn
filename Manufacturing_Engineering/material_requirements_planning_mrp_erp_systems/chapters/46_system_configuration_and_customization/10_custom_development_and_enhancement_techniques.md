## Custom Development and Enhancement Techniques


### Definition and Purpose

Custom Development and Enhancement Techniques encompass the specific technical mechanisms and design patterns used to build the Extension category of Gap Resolution once standard configuration has been exhausted. Where prior configuration topics addressed parameter-driven setup within vendor-delivered tables and screens, this topic addresses genuinely custom-coded logic — how it is technically inserted into the system, which insertion mechanisms preserve upgrade safety under Clean Core governance, and which established design patterns reduce long-term maintenance risk.

This topic operationalizes the technical design decisions referenced at a governance level in Clean Core Principle and Extensibility Strategy and documented at a specification level in Functional and Technical Specifications, focusing specifically on the developer-facing techniques used during actual build.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Technical Specification Approved] --> B[Enhancement Technique Selection]
    B --> C[Clean Core Compliance Verification]
    C --> D[Development]
    D --> E[Code Review]
    E --> F[Unit Testing]
```

### Core Enhancement Technique Categories

```mermaid
flowchart TD
    Techniques[Custom Development Techniques] --> EP[Released Extension Points / BAdIs]
    Techniques --> API[API-Based Side-by-Side Extension]
    Techniques --> UE[User Exits - Legacy Pattern]
    Techniques --> Custom[Standalone Custom Objects]
    Techniques --> Mod[Core Modification - Exception Only]
```

### Released Extension Points and Business Add-Ins

Released extension points (often implemented as Business Add-Ins, or BAdIs, or equivalent named mechanisms across ERP vendors) are pre-defined insertion points within standard program logic where the vendor explicitly permits custom code to be attached, without altering the standard object itself.

**Key Points**

- The vendor commits to preserving the interface contract of a released extension point across upgrades, meaning custom code attached to it should continue functioning correctly after a vendor update without requiring rework — this is the technical foundation of Tier 1 (In-App Extensibility) under the Clean Core model
- Extension points are typically implemented using a defined interface or contract (a set of expected inputs, outputs, and method signatures) that the custom implementation must conform to, rather than allowing arbitrary insertion into program flow
- Not every point in standard program logic has a released extension point available; the absence of one at a required location is precisely the scenario that triggers the Clean Core governance escalation path toward a core modification exception

**Design Pattern Example (illustrative, generic):**

```mermaid
flowchart LR
    A[Standard Program: Sales Order Pricing] --> B[Released Extension Point: Custom Pricing Logic]
    B --> C[Custom Implementation: Apply Region-Specific Discount Rule]
    C --> D[Return Modified Price to Standard Program]
    D --> E[Standard Program Continues Processing]
```

### API-Based Side-by-Side Extension

Side-by-side extension builds custom applications entirely outside the core system, consuming the core's released APIs (commonly REST or OData-style interfaces) to read and write data without embedding any custom code within the core application itself.

**Key Points**

- This technique directly implements Tier 2 (Side-by-Side Extensibility) under the Clean Core model, and is generally favored for extensions that are computationally intensive, require a distinct user interface not achievable through core system screens, or integrate multiple external systems alongside the ERP core
- API-based extension shifts the primary upgrade risk away from the core system entirely: as long as the released API contract remains stable (which the vendor commits to maintaining), the side-by-side application requires no rework at core update time, even though the side-by-side application itself may require independent maintenance on its own release cycle
- This pattern is architecturally similar to, and often implemented using, the same extension platform referenced in the Solution Architecture Design's integration architecture, meaning side-by-side custom development and third-party integration frequently share common technical infrastructure

**Design Pattern Example (illustrative, generic):**

```mermaid
flowchart LR
    A[Custom Application on Extension Platform] -->|Released API Call: Read Order Data| B[ERP Core]
    A -->|Custom Business Logic Execution| C[Extension Platform Runtime]
    C -->|Released API Call: Write Result Back| B
```

### User Exits (Legacy Pattern)

User exits are an older-generation extension mechanism, predating the more structured BAdI/extension-point pattern in many platforms, typically implemented as pre-defined subroutine calls at fixed points in standard code.

**Key Points**

- User exits generally carry less rigorous interface stability guarantees than modern released extension points, and their long-term upgrade safety varies by the specific vendor's support classification for that exit — [Inference] some legacy user exits remain fully supported and stable across upgrades, while others may be deprecated in favor of newer extension mechanisms, making case-by-case verification against current vendor documentation important before relying on this pattern for new development
- Where both a legacy user exit and a modern released extension point exist for the same functional area, current Clean Core guidance generally favors the modern mechanism for new development, reserving legacy user exits primarily for compatibility with pre-existing custom code rather than new build

### Standalone Custom Objects

Some custom development does not modify or extend an existing standard process at all, but creates an entirely new, purpose-built object — most commonly custom Reports and custom Forms as classified under the RICEFW framework.

**Key Points**

- Standalone custom objects carry inherently lower Clean Core risk than Enhancements, since they do not insert logic into standard program flow at all; their primary compliance consideration is whether they read data via released APIs/extraction tools rather than direct, unreleased table access
- Despite lower core-modification risk, standalone custom objects still require the same disciplined specification and testing rigor as any RICEFW object, since a poorly designed custom report querying core tables inefficiently can create performance risk for the broader system even without touching core code

### Core Modification (Exception Pattern Only)

Direct modification of vendor-delivered standard code objects or data structures — altering the object itself rather than attaching to a released extension point.

**Key Points**

- Under Clean Core governance, this pattern is prohibited by default and permitted only through the formal Architecture Review Board exception process described in Clean Core Principle and Extensibility Strategy
- Even when exceptionally approved, core modification should be scoped as narrowly as possible and accompanied by a documented remediation plan describing the path back to a clean pattern (e.g., migrating to a newly released extension point in a future vendor release), to prevent the exception from becoming permanent, unmanaged technical debt

### Design Principles Across All Techniques

**Key Points**

- **Interface Segregation**: Custom logic should depend only on the specific data and functions it genuinely needs, rather than broad, tightly-coupled access to unrelated standard objects — reducing the surface area affected by future vendor changes
- **Namespace/Naming Convention Discipline**: Custom objects should follow a clearly defined naming convention (e.g., a dedicated prefix or namespace) that unambiguously distinguishes them from standard vendor objects, simplifying future upgrade impact analysis and audit
- **Defensive Error Handling**: Custom code should anticipate and gracefully handle unexpected data conditions or upstream failures, rather than assuming the standard data it reads will always conform to expected shape — particularly important for extensions consuming data across system or module boundaries
- **Performance Isolation**: Custom logic embedded in high-frequency standard transaction flow (e.g., an Enhancement in the sales order pricing routine) should be designed to add minimal processing overhead, since performance degradation introduced by a poorly designed enhancement affects the perceived performance of the entire standard transaction

### Technique Selection Decision Framework

```mermaid
flowchart TD
    A[Extension Requirement from Approved TS] --> B{Does a Released Extension Point Exist at the Required Location?}
    B -->|Yes| C[Use Released Extension Point / BAdI - In-App Tier]
    B -->|No| D{Is a Distinct UI or External System Integration Needed?}
    D -->|Yes| E[Build Side-by-Side via Released APIs]
    D -->|No| F{Is This a New Standalone Object - Report/Form?}
    F -->|Yes| G[Build Standalone Custom Object via Released Data APIs]
    F -->|No| H[Escalate for Core Modification Exception Review]
```

### Enhancement Technique Register Example

| RICEFW ID | Requirement ID | Technique Selected | Extension Point/API Used | Clean Core Tier |
| --- | --- | --- | --- | --- |
| RICEFW-E-009 | SD-0018 | Released BAdI | Credit Check Extension Point | In-App (Tier 1) |
| RICEFW-R-014 | FIN-0033 | Standalone Custom Report | Released Financial Data Extraction API | In-App (Tier 1) |
| RICEFW-I-007 | PROC-0019 | Side-by-Side Integration | Released Procurement OData API | Side-by-Side (Tier 2) |
| RICEFW-E-021 | MFG-0007 | Core Modification (Approved Exception) | Direct code change, no extension point available | Exception (Tier 3), remediation planned for next release cycle |

### Common Pitfalls

- Defaulting to a familiar legacy user exit pattern without checking whether a more current, better-supported released extension point now exists for the same functional area
- Building side-by-side extensions against undocumented or internal APIs rather than genuinely released, versioned interfaces, undermining the upgrade-safety benefit the pattern is intended to provide
- Embedding heavy or inefficient custom logic within high-frequency transaction extension points, degrading standard transaction performance
- Inconsistent naming convention discipline across custom objects, complicating future upgrade impact analysis and audit
- Treating an approved core modification exception as a permanent solution rather than tracking it toward the documented remediation plan required under Clean Core governance

**Next Steps**

- Clean Core Principle and Extensibility Strategy
- RICEFW Objects: Reports, Interfaces, Conversions, Enhancements, Forms, and Workflows
- Functional and Technical Specifications
- Integration Platform Selection and Middleware Patterns
- Unit Testing and Test Case Design
- Upgrade Impact Assessment and Regression Testing Strategy