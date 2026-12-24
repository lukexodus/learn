## Presentation, Application, and Database Layers


### Overview

This topic examines the canonical three-tier decomposition introduced in Mainframe, Client Server, and Multi Tier Architectures in structural depth — what each layer is responsible for, what belongs (and does not belong) in it, and how the boundaries between layers are enforced in practice. Getting these boundaries right is what determines whether a multi-tier system actually delivers the maintainability and scalability benefits the architecture promises, rather than merely relocating a monolithic design across physical machines.

```mermaid
flowchart TD
    subgraph P [Presentation Layer (svg_diagram)]
        UI[User Interface Rendering]
        Input[Input Validation - format only]
    end
    subgraph A [Application Layer]
        BL[Business Logic / Rules Engine]
        WF[Workflow Orchestration]
        Calc[Calculations - e.g. MRP netting, cost rollups]
    end
    subgraph D [Database Layer]
        Schema[Schema / Data Model]
        Integrity[Referential Integrity Constraints]
        Storage[Persistent Storage]
    end
    P -->|Requests / User Actions| A
    A -->|Queries / Transactions| D
    D -->|Data| A
    A -->|Formatted Results| P
```

### Presentation Layer

**Definition**: The layer responsible for rendering information to the user and capturing user input, with no independent business logic or direct data access of its own.

**Key Points**

- **Responsibilities**: Screen rendering, form layout, navigation, basic input format validation (e.g., ensuring a date field contains a valid date format), and translating user actions into requests sent to the application layer.
- **What does NOT belong here**: Business rule enforcement (e.g., "this order cannot exceed the customer's credit limit"), calculation logic (e.g., MRP netting math), and direct database queries. Placing such logic in the presentation layer recreates the fat-client problem discussed in the client-server topic — business rules would then need to be duplicated or updated across every client instance.
- **Modern implementation**: Typically a web browser rendering HTML/CSS/JavaScript (or a native mobile app), communicating with the application layer via HTTP/HTTPS API calls — enabling the thin-client deployment model.
- **Multiple presentation surfaces, one application layer**: A well-architected ERP can expose the same underlying business logic through multiple presentation surfaces — a web UI, a mobile app, and a third-party integration — without duplicating business rules, provided the application layer is the sole owner of that logic.

### Application Layer (Business Logic Layer)

**Definition**: The layer where business rules, calculations, workflow orchestration, and process logic are executed — the layer that actually encodes what makes an ERP system an ERP system, as distinct from a generic database front-end.

**Key Points**

- **Business rule enforcement**: Validation that requires knowledge of business context — e.g., checking whether a sales order exceeds a customer's credit limit, or whether a requested ship date is feasible given current capacity.
- **Core planning calculations**: The MRP netting logic ($\text{Net Requirements} = \text{Gross Requirements} - \text{On-Hand} - \text{Scheduled Receipts}$), capacity requirements planning checks, and cost roll-up calculations all execute here — this is the layer where the domain logic discussed in Evolution from MRP and MRP II to ERP actually lives in the software architecture.
- **Workflow orchestration**: Multi-step approval processes (e.g., a purchase requisition routing through multiple approval levels based on dollar thresholds) are coordinated at this layer.
- **Transaction management**: Ensures that multi-step operations either complete fully or roll back entirely (atomicity) — e.g., a goods receipt transaction that updates inventory, triggers a financial posting, and closes a purchase order line must either fully succeed or fully fail, never partially apply.
- **Integration logic**: API endpoints, message queue producers/consumers, and integration middleware connections to other systems (CRM, WMS, PLM, as discussed in Enterprise Systems Landscape) are typically implemented at this layer, since integration decisions almost always involve business logic (e.g., what to do if a downstream system rejects a transaction).

```mermaid
sequenceDiagram
    participant P as Presentation Layer
    participant A as Application Layer
    participant D as Database Layer
    P->>A: Submit sales order request
    A->>D: Query customer credit limit
    D-->>A: Return credit limit and current exposure
    A->>A: Evaluate business rule - credit check
    alt Credit check passes
        A->>D: Query available-to-promise inventory
        D-->>A: Return inventory data
        A->>A: Execute allocation logic
        A->>D: Write sales order transaction
        D-->>A: Confirm write
        A-->>P: Order confirmed
    else Credit check fails
        A-->>P: Order rejected - credit hold
    end
```

### Database Layer

**Definition**: The layer responsible for persistent data storage, retrieval, and enforcement of structural data integrity — the physical realization of the integrated database and single source of truth discussed in that dedicated topic.

**Key Points**

- **Responsibilities**: Schema definition (tables, relationships), referential integrity enforcement (foreign key constraints preventing orphaned records), transaction durability (ACID properties — Atomicity, Consistency, Isolation, Durability), indexing for query performance, and backup/recovery.
- **What does NOT belong here**: Business logic that requires interpreting *why* a rule exists, not just enforcing structural constraints. A database can enforce that a foreign key must reference an existing customer record (structural integrity); it should not be where the business decision "should this customer's order be approved given their payment history" is made — that decision requires business context best encoded in the application layer, even though the underlying data the decision depends on is queried from the database layer.
- **Stored procedures — a genuine gray area**: [Inference] Some architectures do place performance-critical or tightly coupled logic in database stored procedures rather than the application layer, trading architectural purity for query performance; this is a legitimate and common engineering trade-off in high-volume ERP transaction processing, though it can blur the clean separation of concerns the layered model otherwise provides, and reduces portability if the organization ever needs to change database vendors.
- **Master data vs. transactional data structure**: As discussed in Integrated Database and Single Source of Truth, the database layer's schema design — master data referenced by foreign key from transactional records rather than duplicated — is what technically enables the single-source-of-truth property; the layering discussed here is the architectural context in which that database property operates.

### Layer Boundary Violations: Common Anti-Patterns

**Key Points**

- **Business logic leaking into presentation**: Client-side JavaScript performing calculations (e.g., computing order totals with tax logic) that should be authoritative server-side application logic — this creates risk of inconsistent results if the client-side and server-side logic ever diverge, and reintroduces the update-distribution problem the presentation/application separation is meant to solve.
- **Direct database access from presentation layer**: Bypassing the application layer entirely to query the database directly from a UI component — this breaks encapsulation of business rules and referential integrity logic, and is a common technical debt pattern in poorly maintained systems.
- **Over-centralization in the database layer**: Excessive reliance on database triggers and stored procedures for genuinely business-contextual logic (not just structural integrity) makes the system harder to test, version-control, and reason about compared to logic expressed in application-layer code.

### Layer Responsibility Summary Table

| Layer | Owns | Does NOT Own | Failure Mode if Violated |
| --- | --- | --- | --- |
| Presentation | UI rendering, input capture, format validation | Business rules, calculations, direct DB access | Fat-client problem; inconsistent business logic across UI surfaces |
| Application | Business rules, calculations, workflow, transactions, integration | UI rendering, raw data persistence | Business logic duplicated in UI or pushed into DB triggers |
| Database | Schema, referential integrity, ACID transactions, storage | Business-contextual decision logic | Fragile, hard-to-test business rules hidden in stored procedures/triggers |

**Example**

A purchase requisition exceeding $10,000 requires manager approval before becoming a purchase order.

- **Presentation layer**: Renders the requisition form, captures the amount and requester, and displays an "Pending Approval" status once submitted — but does not itself decide whether approval is required.
- **Application layer**: Evaluates the business rule ("amount > $10,000 → requires approval"), determines the correct approver based on organizational hierarchy, and orchestrates the approval workflow state transitions.
- **Database layer**: Stores the requisition record, the approval status field, and enforces that the requisition cannot be deleted while in a "Pending Approval" state referenced by an active workflow record (a referential integrity constraint) — but does not itself decide the $10,000 threshold; that threshold is a business rule value evaluated in the application layer (often stored as configurable master data, but the *decision logic* using that value lives in the application tier).

**Conclusion**

The three-layer decomposition is not merely a physical deployment pattern but a discipline about *where decisions are made*: presentation decides how to display, application decides what should happen, and the database decides how data is structurally stored and protected. Systems that blur these boundaries — pushing business decisions into the UI or the database — lose the maintainability benefits multi-tier architecture is meant to provide, even if they are technically deployed across three physically separate tiers.

**Related Topics**

- ACID Transaction Properties and Isolation Levels in ERP Databases
- API Design Patterns for Presentation-to-Application Communication
- Stored Procedures vs. Application-Layer Logic: Trade-off Analysis
- Workflow Engines and Business Process Management (BPM) in the Application Layer
- Testing Strategies Across Layered Architectures (Unit vs. Integration Testing)